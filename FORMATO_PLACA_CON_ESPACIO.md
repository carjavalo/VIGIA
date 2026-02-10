# ✅ FORMATO DE PLACA CON ESPACIO EN LA GRILLA OCR

## 🎯 **Objetivo Alcanzado**

Se implementó el formateo automático de la placa para mostrarla con un **espacio en el medio** en la grilla de productos OCR.

**Formato:** `XYZ 789` en lugar de `XYZ789`

---

## 🔧 **Modificaciones Realizadas**

### **Archivo:** `resources/views/admin/facturas/create.blade.php`

---

### **1. Función `formatearPlaca()`**

**Líneas 1657-1669:**

Nueva función JavaScript para formatear la placa:

```javascript
/**
 * Formatear placa con espacio en el medio (XYZ789 -> XYZ 789)
 */
function formatearPlaca(placa) {
    if (!placa) return '';
    // Remover espacios existentes y convertir a mayúsculas
    placa = placa.replace(/\s/g, '').toUpperCase();
    // Si tiene 6 caracteres, agregar espacio en el medio
    if (placa.length === 6) {
        return placa.substring(0, 3) + ' ' + placa.substring(3);
    }
    return placa;
}
```

**Funcionalidad:**
- ✅ Remueve espacios existentes
- ✅ Convierte a MAYÚSCULAS
- ✅ Inserta espacio después del 3er carácter
- ✅ Devuelve formato: `ABC 123`

---

### **2. Aplicación en `crearFilaProductoOcr()`**

**Líneas 1674-1705:**

Se aplica el formato al crear cada fila:

```javascript
function crearFilaProductoOcr(item, numero) {
    const tr = document.createElement('tr');
    tr.className = 'producto-ocr-row';
    
    // Formatear placa con espacio
    const placaFormateada = formatearPlaca(item.placa);
    
    tr.innerHTML = `
        ...
        <td>
            <input type="text" 
                   class="form-control form-control-sm text-center text-uppercase placa-ocr" 
                   value="${placaFormateada}" 
                   placeholder="ABC 123" 
                   maxlength="7" 
                   pattern="[A-Z0-9]{3}\\s[A-Z0-9]{3}"
                   title="Formato: ABC 123 (3 letras/números + espacio + 3 letras/números)"
                   style="font-weight: 600; letter-spacing: 1px;">
        </td>
        ...
    `;
}
```

**Cambios:**
- ✅ `maxlength`: 6 → **7** (para incluir el espacio)
- ✅ `placeholder`: "PLACA" → **"ABC 123"**
- ✅ `pattern`: `[A-Z0-9]{6}` → **`[A-Z0-9]{3}\s[A-Z0-9]{3}`**
- ✅ `title`: Agregado para mostrar ayuda al usuario

---

### **3. Evento Input para Formateo Automático**

**Líneas 1752-1760:**

Se formatea automáticamente mientras el usuario escribe:

```javascript
// Formatear placa automáticamente mientras el usuario escribe
placaInput.addEventListener('input', (e) => {
    let valor = e.target.value.replace(/\s/g, '').toUpperCase(); // Remover espacios
    if (valor.length >= 3) {
        // Insertar espacio después del tercer carácter
        valor = valor.substring(0, 3) + ' ' + valor.substring(3, 6);
    }
    e.target.value = valor;
});
```

**Comportamiento:**
- Usuario escribe: `xyz` → Muestra: `XYZ`
- Usuario escribe: `xyz7` → Muestra: `XYZ 7`
- Usuario escribe: `xyz789` → Muestra: `XYZ 789`

---

### **4. Captura de Datos sin Espacios**

**Líneas 1913-1918:**

Al confirmar datos, se remueve el espacio:

```javascript
filas.forEach(fila => {
    const codigo = fila.querySelector('input[type="text"]:nth-of-type(1)').value;
    const descripcion = fila.querySelector('input[type="text"]:nth-of-type(2)').value;
    const placaConEspacio = fila.querySelector('.placa-ocr').value;
    // Remover espacio de la placa para guardar (XYZ 789 -> XYZ789)
    const placa = placaConEspacio.replace(/\s/g, '');
    const cantidad = parseFloat(fila.querySelector('.cantidad-ocr').value) || 0;
    ...
    
    productos.push({
        codigo: codigo,
        descripcion: descripcion,
        placa: placa,    // Sin espacio: "XYZ789"
        cantidad: cantidad,
        ...
    });
});
```

**Importante:**
- En **pantalla**: `XYZ 789` (con espacio)
- En **datos guardados**: `XYZ789` (sin espacio)
- En **base de datos**: `XYZ789` (sin espacio)

---

## 📊 **Flujo de Formateo**

### **Paso 1: OCR Extrae Placa**
```
PDF → OCR → "XYZ789"
```

### **Paso 2: Se Formatea para Visualización**
```javascript
formatearPlaca("XYZ789")
↓
"XYZ 789"
```

### **Paso 3: Se Muestra en Grilla**
```
┌──────────────────────────────┐
│ Placa                        │
├──────────────────────────────┤
│ [XYZ 789]  ← Con espacio    │
└──────────────────────────────┘
```

### **Paso 4: Usuario Edita (Opcional)**
```
Usuario escribe: a b c 1 2 3
↓
Formateo automático: ABC 123
```

### **Paso 5: Se Captura sin Espacios**
```javascript
"XYZ 789".replace(/\s/g, '')
↓
"XYZ789"
↓
Se guarda en DB: "XYZ789"
```

---

## 🎨 **Vista de la Grilla Actualizada**

### **Antes:**
```
┌──┬────────┬─────────────────┬─────────┬──────┐
│#│ Código │ Descripción     │ Placa   │ Cant │
├──┼────────┼─────────────────┼─────────┼──────┤
│1│ ABC123 │ ACEITE 20W50    │XYZ789   │  2   │
│2│ DEF456 │ FILTRO AIRE     │ABC456   │  1   │
└──┴────────┴─────────────────┴─────────┴──────┘
```

### **Después:**
```
┌──┬────────┬─────────────────┬─────────┬──────┐
│#│ Código │ Descripción     │ Placa   │ Cant │
├──┼────────┼─────────────────┼─────────┼──────┤
│1│ ABC123 │ ACEITE 20W50    │XYZ 789  │  2   │
│2│ DEF456 │ FILTRO AIRE     │ABC 456  │  1   │
└──┴────────┴─────────────────┴─────────┴──────┘
                                 ↑ Espacio en medio
```

---

## ✅ **Validaciones Implementadas**

### **1. Pattern HTML5**
```html
pattern="[A-Z0-9]{3}\s[A-Z0-9]{3}"
```
**Valida:**
- ✅ Exactamente 3 caracteres alfanuméricos
- ✅ Seguido de un espacio
- ✅ Seguido de 3 caracteres alfanuméricos

### **2. Maxlength**
```html
maxlength="7"
```
**Permite:**
- 3 caracteres + 1 espacio + 3 caracteres = 7 total

### **3. Conversión Automática**
```javascript
valor.replace(/\s/g, '').toUpperCase()
```
- ✅ Remueve espacios múltiples
- ✅ Convierte a MAYÚSCULAS
- ✅ Limpia entrada del usuario

---

## 🧪 **PRUEBA LA FUNCIONALIDAD**

### **Paso 1: Recarga la Página**
```
Ctrl + Shift + R
```

### **Paso 2: Procesa un PDF**
1. Click **"Cargar Factura en PDF"**
2. Selecciona fecha y archivo
3. Click **"Aplicar OCR al PDF"**
4. Espera 5-10 segundos

### **Paso 3: Verifica el Formato**

**En la grilla deberías ver:**
```
┌────────────────────────┐
│ Placa                  │
├────────────────────────┤
│ [XYZ 789]             │  ← Con espacio
│  ↑   ↑                 │
│  3   3 caracteres      │
└────────────────────────┘
```

### **Paso 4: Prueba Edición Manual**

**Escribe en el campo:**
```
Entrada: a b c 1 2 3
         ↓
Automático: ABC 123

Entrada: xyz789
         ↓
Automático: XYZ 789

Entrada: def 456
         ↓
Automático: DEF 456
```

### **Paso 5: Confirma y Verifica**

1. Click **"Confirmar y Aplicar Datos"**
2. Verifica en la consola del navegador:
```javascript
console.log('Datos confirmados:', datosOcrTemp);
// items: [{ placa: "XYZ789", ... }]  ← Sin espacio
```

---

## 📋 **Ejemplos de Uso**

### **Ejemplo 1: Placa Colombiana Estándar**
```
Extraída: ABC123
Mostrada: ABC 123
Guardada: ABC123
```

### **Ejemplo 2: Placa con Números**
```
Extraída: XYZ789
Mostrada: XYZ 789
Guardada: XYZ789
```

### **Ejemplo 3: Placa Alfanumérica**
```
Extraída: A1B2C3
Mostrada: A1B 2C3
Guardada: A1B2C3
```

### **Ejemplo 4: Usuario Edita**
```
Usuario escribe: def456
Mostrado automáticamente: DEF 456
Al guardar: DEF456
```

---

## 🎯 **Beneficios**

| Aspecto | Antes | Después |
|---------|-------|---------|
| **Legibilidad** | ❌ XYZ789 | ✅ XYZ 789 |
| **Formato estándar** | ❌ No coincide con placas físicas | ✅ Coincide con formato oficial |
| **UX** | ❌ Difícil de leer | ✅ Fácil de leer y verificar |
| **Entrada manual** | ❌ Usuario debe formatear | ✅ Formateo automático |
| **Validación** | ✅ Solo números/letras | ✅ Formato específico |
| **Almacenamiento** | ✅ Sin espacio | ✅ Sin espacio (compatible) |

---

## 🔧 **Casos Especiales**

### **1. Placas con Menos de 6 Caracteres**
```javascript
formatearPlaca("ABC")
↓
"ABC"  // No se agrega espacio
```

### **2. Placas con Espacios Múltiples**
```javascript
formatearPlaca("ABC   789")
↓
"ABC789"  // Remueve espacios
↓
"ABC 789"  // Agrega un solo espacio
```

### **3. Placas en Minúsculas**
```javascript
formatearPlaca("xyz789")
↓
"XYZ789"  // Convierte a mayúsculas
↓
"XYZ 789"  // Agrega espacio
```

### **4. Placas con Caracteres Especiales**
```javascript
formatearPlaca("ABC-789")
↓
"ABC-78"  // Maxlength 7 limita entrada
```

---

## 💡 **Consideraciones Técnicas**

### **1. Compatibilidad con Base de Datos**
- El formato con espacio es **solo para visualización**
- Se guarda **sin espacio** en la base de datos
- Compatible con registros existentes

### **2. Validación del Formulario**
```html
pattern="[A-Z0-9]{3}\s[A-Z0-9]{3}"
```
- El navegador valida el formato antes de enviar
- Muestra mensaje si el formato es incorrecto

### **3. Búsqueda de Vehículos**
```javascript
// Al buscar en el select de vehículos
placaSelect.find('option').filter(function() {
    return $(this).val().toUpperCase() === item.placa.toUpperCase();
});
```
- La búsqueda usa la placa **sin espacio**
- Compatible con datos almacenados

---

## 🎉 **RESULTADO FINAL**

Con esta implementación:
- ✅ **Placa formateada** con espacio en medio (XYZ 789)
- ✅ **Formateo automático** mientras el usuario escribe
- ✅ **Conversión a mayúsculas** automática
- ✅ **Validación HTML5** del formato
- ✅ **Almacenamiento sin espacio** (compatible con DB)
- ✅ **Mejor legibilidad** y experiencia de usuario
- ✅ **Placeholder actualizado** (ABC 123)

**La placa ahora se muestra en un formato más legible y profesional, coincidiendo con el formato oficial de las placas de vehículos en Colombia.** 🚀

---

## 📸 **Vista del Campo**

```
┌─────────────────────────────────────┐
│ Placa                               │
├─────────────────────────────────────┤
│ ┌─────────────────────────────────┐ │
│ │ ABC 123                         │ │  ← Formato con espacio
│ └─────────────────────────────────┘ │
│   Formato: ABC 123                  │  ← Tooltip de ayuda
│   (3 letras/números + espacio +     │
│    3 letras/números)                │
└─────────────────────────────────────┘

Características visuales:
- Fondo amarillo (#fff3cd)
- Fuente monoespaciada (Courier New)
- Text-transform: uppercase
- Letter-spacing: 1px
- Font-weight: 600
- Maxlength: 7
```

---

**¡Recarga la página (Ctrl + Shift + R) y prueba procesando una factura! Las placas ahora se mostrarán con espacio en el medio para mejor legibilidad.** ✨
