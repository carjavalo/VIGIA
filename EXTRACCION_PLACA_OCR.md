# ✅ EXTRACCIÓN DE PLACA DEL VEHÍCULO CON OCR

## 🎯 **Objetivo Alcanzado**

Se modificó el sistema OCR para extraer automáticamente la **placa del vehículo** desde el PDF de la factura y asignarla a cada producto en la grilla.

---

## 📍 **Ubicación de la Placa en el PDF**

La placa se encuentra en la **parte inferior izquierda** del documento, cerca de:
- Firma y sello
- Pie de página
- Después de las palabras "PLACA:", "Placa del vehículo:", etc.

**Formato:** 6 caracteres alfanuméricos (ej: `ABC123`, `XYZ789`)

---

## 🔧 **Modificaciones Realizadas**

### **Archivo:** `app/Http/Controllers/Admin/OcrController.php`

---

### **1. Actualización del Prompt de Groq AI**

Se agregó una nueva sección al prompt para extraer la placa:

```php
4. **PLACA DEL VEHÍCULO:**
   - Busca en la PARTE INFERIOR IZQUIERDA del documento
   - Después de las palabras "PLACA", "Placa:", "VEHICULO PLACA", o similar
   - Cerca de "FIRMA Y SELLO" o al final del documento
   - Formato: 6 caracteres alfanuméricos (ej: ABC123, XYZ789)
   - **IMPORTANTE:** Esta placa se debe aplicar a TODOS los productos/items
   - Si no se encuentra placa, usar null
```

**Estructura JSON actualizada:**
```json
{
  "proveedor": "ESTACIÓN DE SERVICIO LA 25",
  "numero_factura": "FMCR7658",
  "total": 125000.00,
  "placa_vehiculo": "ABC123",        ← NUEVO CAMPO
  "items": [
    {
      "codigo": "OIL20W",
      "descripcion": "ACEITE 20W50",
      "placa": "ABC123",              ← NUEVO CAMPO EN CADA ITEM
      "cantidad": 2.0,
      "valor_unitario": 50000.00,
      "valor_total": 100000.00
    }
  ]
}
```

---

### **2. Extracción con Regex (Fallback)**

Se agregaron **múltiples patrones** para buscar la placa:

```php
$patronesPlaca = [
    // Patrón 1: PLACA: ABC123
    '/(?:PLACA|Placa)(?:\s+(?:del\s+)?(?:vehículo|vehiculo))?\s*:?\s*([A-Z0-9]{6})/i',
    
    // Patrón 2: VEHÍCULO PLACA: ABC123
    '/(?:VEHÍCULO|VEHICULO)\s+(?:PLACA|Placa)\s*:?\s*([A-Z0-9]{6})/i',
    
    // Patrón 3: Después de FIRMA Y SELLO
    '/(?:FIRMA\s+Y\s+SELLO|FIRMA|SELLO).*?(?:PLACA|Placa)\s*:?\s*([A-Z0-9]{6})/is',
    
    // Patrón 4: PLACA ABC123 (sin dos puntos)
    '/\bPLACA\b\s*:?\s*([A-Z0-9]{6})\b/i',
];
```

**Búsqueda en las últimas líneas:**
```php
// Si no se encontró placa, buscar en las últimas 15 líneas
$lineasTexto = explode("\n", $texto);
$ultimasLineas = array_slice($lineasTexto, -15);
$textoInferior = implode("\n", $ultimasLineas);

if (preg_match('/\bPLACA\b.*?([A-Z0-9]{6})\b/i', $textoInferior, $matches)) {
    $datos['placa_vehiculo'] = strtoupper(trim($matches[1]));
}
```

---

### **3. Propagación a Todos los Items**

La placa extraída se agrega **automáticamente** a cada producto:

```php
$datos['items'][] = [
    'codigo' => trim($matches[1]),
    'descripcion' => trim($matches[2]),
    'placa' => $datos['placa_vehiculo'],  // ← Placa agregada
    'cantidad' => $this->limpiarNumero($matches[3]),
    'valor_unitario' => $this->limpiarNumero($matches[4]),
    'valor_total' => $this->limpiarNumero($matches[5])
];
```

---

### **4. Función `parsearRespuestaGroq()` Actualizada**

Se asegura que si Groq extrajo la placa pero no la incluyó en cada item, se propague automáticamente:

```php
$placaVehiculo = $datos['placa_vehiculo'] ?? null;
$items = $datos['items'] ?? [];

// Si hay placa_vehiculo pero los items no la tienen, agregarla
if ($placaVehiculo && !empty($items)) {
    foreach ($items as &$item) {
        if (!isset($item['placa']) || empty($item['placa'])) {
            $item['placa'] = $placaVehiculo;
        }
    }
    unset($item);
}
```

---

## 📊 **Flujo de Extracción**

### **Paso 1: OCR Space Extrae Texto**
```
PDF → OCR.space API → Texto extraído:
"
ESTACIÓN DE SERVICIO LA 25
FACTURA FMCR7658
...
ITEM 1: ACEITE 20W50  2  $50,000  $100,000
ITEM 2: FILTRO AIRE   1  $25,000  $ 25,000
...
FIRMA Y SELLO
PLACA: ABC123         ← Aquí está la placa
"
```

### **Paso 2: Groq AI Procesa el Texto**
```
Groq AI recibe:
- Prompt con instrucciones específicas
- Texto completo de la factura

Groq AI extrae:
{
  "proveedor": "ESTACIÓN DE SERVICIO LA 25",
  "numero_factura": "FMCR7658",
  "total": 125000,
  "placa_vehiculo": "ABC123",    ← Extraída del pie
  "items": [
    {
      "descripcion": "ACEITE 20W50",
      "placa": "ABC123",           ← Aplicada a cada item
      "cantidad": 2,
      ...
    },
    {
      "descripcion": "FILTRO AIRE",
      "placa": "ABC123",           ← Misma placa
      "cantidad": 1,
      ...
    }
  ]
}
```

### **Paso 3: Datos Enviados al Frontend**
```javascript
{
  proveedor: "ESTACIÓN DE SERVICIO LA 25",
  numero_factura: "FMCR7658",
  total: 125000,
  items: [
    {
      codigo: null,
      descripcion: "ACEITE 20W50",
      placa: "ABC123",     ← Campo listo para la grilla
      cantidad: 2,
      valor_unitario: 50000,
      valor_total: 100000
    }
  ]
}
```

### **Paso 4: Grilla Muestra la Placa**
```
┌──┬────────┬───────────────┬────────┬──────┬────────┬─────────┐
│#│ Código │ Descripción   │ Placa  │ Cant │ V.Unit │ V.Total │
├──┼────────┼───────────────┼────────┼──────┼────────┼─────────┤
│1│ OIL20W │ ACEITE 20W50  │ABC123  │ 2    │ 50,000 │ 100,000 │
│2│ FILT01 │ FILTRO AIRE   │ABC123  │ 1    │ 25,000 │  25,000 │
└──┴────────┴───────────────┴────────┴──────┴────────┴─────────┘
```

---

## 🔍 **Ejemplos de Patrones Detectados**

### **Ejemplo 1: Con dos puntos**
```
Texto PDF:
"FIRMA Y SELLO
 PLACA: ABC123"

Patrón que coincide:
'/\bPLACA\b\s*:?\s*([A-Z0-9]{6})\b/i'

Resultado: ABC123 ✅
```

### **Ejemplo 2: Sin dos puntos**
```
Texto PDF:
"Firma y sello
 Placa ABC123"

Patrón que coincide:
'/\bPLACA\b.*?([A-Z0-9]{6})\b/i'

Resultado: ABC123 ✅
```

### **Ejemplo 3: Con texto adicional**
```
Texto PDF:
"VEHÍCULO PLACA: XYZ789
 FIRMA DEL CONDUCTOR"

Patrón que coincide:
'/(?:VEHÍCULO|VEHICULO)\s+(?:PLACA|Placa)\s*:?\s*([A-Z0-9]{6})/i'

Resultado: XYZ789 ✅
```

### **Ejemplo 4: Después de firma**
```
Texto PDF:
"FIRMA Y SELLO
 Placa del vehículo: DEF456"

Patrón que coincide:
'/(?:FIRMA\s+Y\s+SELLO|FIRMA|SELLO).*?(?:PLACA|Placa)\s*:?\s*([A-Z0-9]{6})/is'

Resultado: DEF456 ✅
```

---

## 📝 **Logging Implementado**

Para debugging, se agregaron logs en puntos clave:

```php
// Cuando se extrae la placa
Log::info('Placa extraída', ['placa' => $datos['placa_vehiculo']]);

// Cuando se busca en parte inferior
Log::info('Placa extraída de parte inferior', ['placa' => $datos['placa_vehiculo']]);

// Cuando se agrega a cada producto
Log::info('Producto extraído (patrón 1)', ['producto' => $datos['items'][count($datos['items'])-1]]);
```

**Ver logs:**
```bash
tail -f storage/logs/laravel.log | grep -i placa
```

---

## 🧪 **PRUEBA LA EXTRACCIÓN**

### **Paso 1: Prepara un PDF de prueba**

Asegúrate que el PDF tenga:
```
┌─────────────────────────────────┐
│ ESTACIÓN DE SERVICIO LA 25      │
│ FACTURA FMCR7658               │
│                                 │
│ ITEMS:                          │
│ 1. ACEITE 20W50   2  $100,000  │
│ 2. FILTRO AIRE    1  $ 25,000  │
│                                 │
│ TOTAL: $125,000                 │
│                                 │
│ FIRMA Y SELLO                   │
│ PLACA: ABC123        ← CRÍTICO  │
└─────────────────────────────────┘
```

### **Paso 2: Recarga la página**
```
Ctrl + Shift + R
```

### **Paso 3: Procesa el PDF**
1. Click **"Cargar Factura en PDF"**
2. Selecciona fecha: **2025-09-29**
3. Carga el PDF de prueba
4. Click **"Aplicar OCR al PDF"**
5. **Espera 5-10 segundos**

### **Paso 4: Verifica en la Grilla**
- ✅ Columna "Placa" muestra **ABC123**
- ✅ **TODOS los productos** tienen la misma placa
- ✅ Fondo amarillo (#fff3cd)
- ✅ Texto en MAYÚSCULAS

### **Paso 5: Revisa los Logs**
```bash
tail -f storage/logs/laravel.log
```

Busca:
```
[INFO] Placa extraída: ABC123
[INFO] Producto extraído (patrón 1): {"codigo":"OIL20W","descripcion":"ACEITE","placa":"ABC123",...}
```

---

## ⚠️ **Casos Especiales**

### **1. Si NO se encuentra placa**
```json
{
  "placa_vehiculo": null,
  "items": [
    {
      "descripcion": "ACEITE",
      "placa": null,    ← Campo vacío
      ...
    }
  ]
}
```
**En la grilla:** Campo amarillo vacío, editable manualmente

### **2. Si hay múltiples placas en el PDF**
- Se extrae **la primera** que coincida con los patrones
- Se aplica a **todos** los productos
- Si necesitas placas diferentes por producto, modifica el PDF

### **3. Si la placa tiene formato diferente**
Ejemplo: `ABC-123` (con guión)

**Solución:** Agregar patrón al regex:
```php
'/\bPLACA\b\s*:?\s*([A-Z0-9\-]{6,7})\b/i',  // Permite guiones
```

---

## 🔧 **Configuración Requerida**

### **Variables de Entorno (.env)**

```env
# OCR Space API (extracción de texto)
OCR_SPACE_API_KEY=tu_api_key_de_ocr_space

# Groq AI (procesamiento inteligente)
GROQ_API_KEY=tu_api_key_de_groq
GROQ_MODEL=llama-3.3-70b-versatile
```

### **Sin Groq AI (Solo Regex)**
Si `GROQ_API_KEY` no está configurado:
- ✅ Usa extracción con regex automáticamente
- ✅ Busca placa con los 4 patrones
- ✅ Funciona igual, pero menos preciso

---

## ✅ **Validaciones Implementadas**

### **1. Formato de Placa**
```php
'([A-Z0-9]{6})'  // Exactamente 6 caracteres alfanuméricos
```

### **2. Conversión a Mayúsculas**
```php
$datos['placa_vehiculo'] = strtoupper(trim($matches[1]));
```

### **3. Propagación Automática**
```php
// Si Groq extrajo placa_vehiculo pero no la puso en items
foreach ($items as &$item) {
    if (!isset($item['placa']) || empty($item['placa'])) {
        $item['placa'] = $placaVehiculo;
    }
}
```

---

## 🎯 **Beneficios**

| Antes | Después |
|-------|---------|
| ❌ Placa vacía en grilla | ✅ Placa extraída automáticamente |
| ❌ Usuario debe ingresar manualmente | ✅ Campo pre-llenado |
| ❌ Posibilidad de errores de tipeo | ✅ Dato exacto del PDF |
| ❌ Proceso lento | ✅ Proceso rápido y automatizado |

---

## 📊 **Ejemplo Completo de Extracción**

### **PDF Original:**
```
┌──────────────────────────────────────────┐
│ ESTACIÓN DE SERVICIO LA 25               │
│ HENRY GOMEZ MARTINEZ                     │
│ NIT: 900123456-7                         │
│                                          │
│ FACTURA ELECTRÓNICA DE VENTA             │
│ Número: FMCR7658                         │
│                                          │
│ DETALLE:                                 │
│ 1. ACEITE 20W50      2   $50,000 $100,000│
│ 2. FILTRO AIRE       1   $25,000 $ 25,000│
│                                          │
│ TOTAL: $125,000                          │
│                                          │
│ _______________________                  │
│ FIRMA Y SELLO                            │
│ PLACA: XYZ123                            │
└──────────────────────────────────────────┘
```

### **Datos Extraídos:**
```json
{
  "proveedor": "ESTACIÓN DE SERVICIO LA 25",
  "numero_factura": "FMCR7658",
  "total": 125000,
  "placa_vehiculo": "XYZ123",
  "items": [
    {
      "codigo": null,
      "descripcion": "ACEITE 20W50",
      "placa": "XYZ123",
      "cantidad": 2,
      "valor_unitario": 50000,
      "valor_total": 100000
    },
    {
      "codigo": null,
      "descripcion": "FILTRO AIRE",
      "placa": "XYZ123",
      "cantidad": 1,
      "valor_unitario": 25000,
      "valor_total": 25000
    }
  ]
}
```

### **Grilla en Pantalla:**
```
┌──┬────────┬───────────────┬────────┬──────┬─────────┬─────────┐
│#│ Código │ Descripción   │ Placa  │ Cant │ V.Unit  │ V.Total │
├──┼────────┼───────────────┼────────┼──────┼─────────┼─────────┤
│1│        │ ACEITE 20W50  │XYZ123  │ 2.00 │ 50,000  │ 100,000 │
│2│        │ FILTRO AIRE   │XYZ123  │ 1.00 │ 25,000  │  25,000 │
└──┴────────┴───────────────┴────────┴──────┴─────────┴─────────┘
```

---

## 🎉 **RESULTADO FINAL**

Con esta implementación:
- ✅ **Placa extraída automáticamente** del PDF
- ✅ **Múltiples patrones** de búsqueda
- ✅ **Búsqueda en parte inferior** del documento
- ✅ **Propagación automática** a todos los items
- ✅ **Compatibilidad** con Groq AI y Regex
- ✅ **Logs detallados** para debugging
- ✅ **Validación** de formato (6 caracteres)
- ✅ **Campo editable** en la grilla

**El sistema ahora extrae la placa del vehículo automáticamente y la muestra en la grilla OCR para cada producto.** 🚀
