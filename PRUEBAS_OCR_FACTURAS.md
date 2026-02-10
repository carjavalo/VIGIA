# 📋 GUÍA DE PRUEBAS - OCR DE FACTURAS PDF

## ✅ Verificación de Implementación Completa

### **1. Archivos Modificados/Creados**

- ✅ `app/Http/Controllers/Admin/OcrController.php` - Controlador con lógica de extracción mejorada
- ✅ `resources/views/admin/facturas/create.blade.php` - Vista con modal de verificación y JavaScript
- ✅ `routes/web.php` - Ruta `admin.ocr.procesar-factura` configurada
- ✅ `.env` - API Key de OCR.space configurada: `OCR_SPACE_API_KEY=K85474904788957`

---

## 🧪 PASOS PARA REALIZAR PRUEBAS

### **Prerrequisitos**

1. **Servidor en ejecución**
   ```bash
   php artisan serve
   ```

2. **Base de datos activa** con datos de:
   - Proveedores
   - Vehículos
   - Insumos

3. **Archivo PDF de prueba** con una factura electrónica que contenga:
   - Nombre del proveedor (parte superior izquierda)
   - Código de factura (debajo de "FACTURA ELECTRÓNICA DE VENTA")
   - Total (después del símbolo $)
   - Tabla de productos con: CÓDIGO, DESCRIPCIÓN, CANTIDAD, VALOR UNIT., VALOR TOTAL

---

### **PRUEBA 1: Verificar Acceso a la Vista**

1. Acceder a: `http://127.0.0.1:8000/admin/facturas/create`
2. **Verificar que se muestre:**
   - Formulario de creación de factura
   - Botón "Cargar Factura en PDF" (color azul/info)

**✅ Resultado esperado:** Página carga correctamente sin errores.

---

### **PRUEBA 2: Abrir Modal de Carga**

1. Hacer clic en **"Cargar Factura en PDF"**
2. **Verificar que se muestre:**
   - Modal con título "Cargar Documentos Adicionales"
   - Campo "Fecha del Documento"
   - Campo "Archivo PDF" (deshabilitado inicialmente)
   - Área de Drag & Drop
   - Botón "Guardar Documento" (deshabilitado)

**✅ Resultado esperado:** Modal se abre correctamente.

---

### **PRUEBA 3: Validación de Fecha**

1. En el modal, **NO** seleccionar fecha
2. Intentar arrastrar un archivo PDF

**✅ Resultado esperado:** 
- El área de carga muestra mensaje "Primero selecciona una fecha"
- El campo de archivo permanece deshabilitado

3. Ahora **seleccionar una fecha**
4. Verificar que el área de carga se habilite

**✅ Resultado esperado:** 
- Área de carga habilitada
- Mensaje cambia a "Arrastra y suelta tu archivo PDF aquí"

---

### **PRUEBA 4: Selección de Archivo PDF**

1. Con fecha seleccionada, hacer clic en "Seleccionar archivo PDF"
2. Elegir un archivo PDF de factura (máx. 5MB)

**✅ Resultado esperado:**
- Nombre del archivo aparece en el campo
- Se muestra información del archivo (nombre, tamaño, fecha)
- Botón "Guardar Documento" se habilita

**Prueba adicional:** Intentar cargar un archivo que NO sea PDF

**✅ Resultado esperado:** 
- Mensaje de error: "Por favor seleccione solo archivos PDF"

---

### **PRUEBA 5: Procesamiento OCR**

1. Con archivo PDF seleccionado, hacer clic en **"Guardar Documento"**

**✅ Resultado esperado:**
- Botón cambia a "Procesando con OCR..." con spinner
- Después de unos segundos (depende del tamaño del PDF):
  - Modal de carga se cierra
  - Se abre **Modal de Verificación de Datos**

---

### **PRUEBA 6: Verificar Modal de Verificación**

El modal de verificación debe mostrar:

**Sección 1: Información de la Factura**
- ✅ **Proveedor:** Nombre extraído del PDF
- ✅ **Código de Factura:** Código extraído
- ✅ **Total:** Valor total con formato ($1.234,56)

**Sección 2: Productos Detectados**
- ✅ Tabla con columnas: #, Código, Descripción, Cantidad, Valor Unit., Valor Total
- ✅ Una fila por cada producto detectado
- ✅ Badge mostrando cantidad de items (ej: "3 items")

**Sección 3: Texto Original** (colapsable)
- ✅ Texto completo extraído por OCR

**Botones:**
- ✅ "Cancelar" (gris)
- ✅ "Confirmar Datos y Cargar en Formulario" (verde)

---

### **PRUEBA 7: Verificar Datos Extraídos**

Comparar los datos mostrados en el modal con el PDF original:

| Campo | Verificar |
|-------|-----------|
| Proveedor | ¿Coincide con el nombre en parte superior izquierda del PDF? |
| Código Factura | ¿Coincide con el código debajo de "FACTURA ELECTRÓNICA DE VENTA"? |
| Total | ¿Coincide con el valor después del $ en sección TOTAL? |
| Productos | ¿Se extrajeron todos los códigos, descripciones, cantidades y valores? |

**✅ Resultado esperado:** 
- Al menos 70-80% de precisión en la extracción
- Si hay errores menores (espacios, caracteres), es normal en OCR

---

### **PRUEBA 8: Confirmar y Cargar Datos**

1. Revisar que los datos sean correctos
2. Hacer clic en **"Confirmar Datos y Cargar en Formulario"**

**✅ Resultado esperado:**
- Modal de verificación se cierra
- Aparece notificación SweetAlert2 con resumen de datos cargados
- El formulario principal se llena automáticamente:
  - **Código de Factura:** Rellenado
  - **Proveedor:** Seleccionado (si existe en el sistema)
  - **Detalles de la Factura:** Se agregan filas automáticamente
  - **Total a Pagar:** Calculado automáticamente

---

### **PRUEBA 9: Verificar Carga de Detalles**

En la tabla "Detalles de la Factura", verificar:

1. **Cantidad de filas:** ¿Coincide con productos detectados?
2. **Insumos seleccionados:** ¿El sistema encontró insumos similares?
3. **Cantidades:** ¿Están correctas?
4. **Valores unitarios:** ¿Están correctos?
5. **Totales calculados:** ¿Se calcularon IVA y totales?

**✅ Resultado esperado:**
- Cada producto del PDF tiene una fila en detalles
- Si existe un insumo similar, se selecciona automáticamente
- Valores se calculan correctamente

---

### **PRUEBA 10: Escenario de Error - OCR No Configurado**

1. En `.env`, cambiar:
   ```
   OCR_SPACE_API_KEY=your_api_key_here
   ```

2. Reiniciar servidor:
   ```bash
   php artisan serve
   ```

3. Intentar procesar un PDF

**✅ Resultado esperado:**
- Mensaje de error indicando que OCR no está configurado
- Instrucciones para configurar la API Key

---

### **PRUEBA 11: Escenario de Error - PDF Inválido**

1. Intentar cargar un archivo muy grande (>5MB)

**✅ Resultado esperado:**
- Mensaje: "El archivo es demasiado grande. El tamaño máximo permitido es 5MB"

2. Intentar cargar un archivo corrupto o imagen en lugar de PDF

**✅ Resultado esperado:**
- Error de validación o mensaje de OCR fallido

---

## 🎯 CASOS DE USO REALES

### **Caso 1: Factura Simple (3 productos)**

**PDF de entrada:**
```
FERRETERÍA COLOMBIA S.A.S
NIT: 900.123.456-7

FACTURA ELECTRÓNICA DE VENTA
FE-2024-001234

CÓDIGO    DESCRIPCIÓN           CANTIDAD  VALOR UNIT.  VALOR TOTAL
ACC-001   ACEITE MOTOR 20W50    2         $45.000      $90.000
FIL-002   FILTRO DE AIRE        1         $25.000      $25.000
BUJ-003   BUJÍAS NGK            4         $8.000       $32.000

                                 TOTAL: $147.000
```

**Datos esperados en modal:**
- Proveedor: FERRETERÍA COLOMBIA S.A.S
- Código: FE-2024-001234
- Total: 147.000
- 3 productos con sus respectivos códigos, descripciones, cantidades y valores

---

### **Caso 2: Factura con Múltiples Productos (10+ items)**

**Verificar:**
- ✅ Todos los productos se detectan
- ✅ Scroll en la tabla de verificación funciona
- ✅ Todos se cargan como detalles

---

## 📊 MÉTRICAS DE ÉXITO

| Métrica | Objetivo | ¿Cumplido? |
|---------|----------|------------|
| Precisión extracción proveedor | >80% | ☐ |
| Precisión extracción código factura | >90% | ☐ |
| Precisión extracción total | >95% | ☐ |
| Precisión extracción productos | >75% | ☐ |
| Tiempo de procesamiento | <30 seg | ☐ |
| Carga automática en formulario | 100% | ☐ |
| Coincidencia de insumos | >60% | ☐ |

---

## 🔧 SOLUCIÓN DE PROBLEMAS

### **Error: "OCR no configurado"**

**Solución:**
1. Verificar `.env`:
   ```
   OCR_SPACE_API_KEY=K85474904788957
   ```
2. Reiniciar servidor: `php artisan serve`

---

### **Error: "Failed to parse dotenv file"**

**Solución:**
- Verificar que no haya espacios en el nombre de la variable
- Correcto: `OCR_SPACE_API_KEY=K85474904788957`
- Incorrecto: `O C R _ S P A C E _ A P I _ K E Y = ...`

---

### **Modal de verificación no se muestra**

**Verificar:**
1. Consola del navegador (F12) para errores JavaScript
2. Que SweetAlert2 esté cargado
3. Que la respuesta del servidor sea exitosa

---

### **Productos no se cargan automáticamente**

**Posibles causas:**
1. No hay insumos en la base de datos
2. Descripciones del PDF muy diferentes a insumos del sistema
3. Error en función `buscarInsumoSimilar()`

**Solución:**
- Verificar que existan insumos en la base de datos
- Revisar consola del navegador para errores

---

## 📝 REGISTRO DE PRUEBAS

Fecha de prueba: _______________

| # | Prueba | Estado | Observaciones |
|---|--------|--------|---------------|
| 1 | Acceso a vista | ☐ | |
| 2 | Modal de carga | ☐ | |
| 3 | Validación fecha | ☐ | |
| 4 | Selección archivo | ☐ | |
| 5 | Procesamiento OCR | ☐ | |
| 6 | Modal verificación | ☐ | |
| 7 | Precisión datos | ☐ | |
| 8 | Confirmar datos | ☐ | |
| 9 | Carga detalles | ☐ | |
| 10 | Error OCR no config | ☐ | |
| 11 | Validación archivos | ☐ | |

---

## ✨ FUNCIONALIDADES IMPLEMENTADAS

✅ **Modal de carga de PDF**
✅ **Validación de fecha y archivo**
✅ **Drag & Drop de archivos**
✅ **Procesamiento OCR con indicador de progreso**
✅ **Extracción inteligente de datos:**
   - Proveedor (parte superior izquierda)
   - Código de factura (debajo de "FACTURA ELECTRÓNICA DE VENTA")
   - Total (después del $)
   - Productos completos (código, descripción, cantidad, valor unit., valor total)
✅ **Modal de verificación con grilla de datos**
✅ **Carga automática en formulario**
✅ **Búsqueda inteligente de insumos**
✅ **Cálculo automático de totales**
✅ **Notificaciones con SweetAlert2**
✅ **Manejo de errores**

---

## 🎬 VIDEO DE DEMOSTRACIÓN (Guión)

1. Abrir `http://127.0.0.1:8000/admin/facturas/create`
2. Clic en "Cargar Factura en PDF"
3. Seleccionar fecha
4. Arrastrar archivo PDF de factura
5. Clic en "Guardar Documento"
6. Esperar procesamiento OCR
7. Mostrar modal de verificación con datos extraídos
8. Comparar datos con PDF original
9. Clic en "Confirmar Datos"
10. Mostrar formulario con datos cargados automáticamente
11. Scroll en detalles para mostrar productos cargados
12. Guardar factura

---

**¡Sistema de OCR para Facturas PDF implementado y listo para pruebas!** 🚀
