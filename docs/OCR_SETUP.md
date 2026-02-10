# Configuración y Uso de OCR para Facturas PDF

## 📋 Descripción General

La funcionalidad OCR (Reconocimiento Óptico de Caracteres) permite procesar automáticamente facturas en formato PDF para extraer información clave como:

- Número de factura
- Nombre del proveedor
- Total de la factura
- Fecha del documento
- Items/productos (descripción, cantidad, precio)

## 🔧 Configuración Inicial

### 1. Obtener API Key de OCR Space

1. **Visita OCR.space**: Ve a [https://ocr.space/ocrapi](https://ocr.space/ocrapi)
2. **Crear cuenta**: Haz clic en "Register for free API key"
3. **Llenar formulario**: Completa el formulario de registro con:
   - Nombre completo
   - Email válido
   - Nombre de la empresa/proyecto
   - Descripción del uso previsto
4. **Verificar email**: Revisa tu correo y confirma la cuenta
5. **Obtener API Key**: Una vez confirmado, recibirás tu API Key por email
6. **Guardar API Key**: Copia la clave, se ve así: `K87654321.example123456`

### 1.1. Pasos Detallados con Capturas

**Paso 1**: En la página principal, busca el botón "Get free API key"
**Paso 2**: Completa el formulario con información real (verifican las solicitudes)
**Paso 3**: Espera el email de confirmación (puede tardar unos minutos)
**Paso 4**: La API Key llegará en un email separado

### 2. Configurar Variables de Entorno

**IMPORTANTE**: Reemplaza `your_api_key_here` con tu API Key real.

Edita el archivo `.env` en la raíz del proyecto y modifica la línea:

```env
# Cambiar esta línea:
OCR_SPACE_API_KEY=your_api_key_here

# Por tu API Key real (ejemplo):
OCR_SPACE_API_KEY=K87654321.example123456
```

**Configuración completa**:
```env
# OCR Space API Configuration
OCR_SPACE_API_KEY=K87654321.example123456
OCR_SPACE_API_URL=https://api.ocr.space/parse/image
OCR_SPACE_TIMEOUT=60
```

**⚠️ Nota de Seguridad**:
- Nunca compartas tu API Key públicamente
- No la subas a repositorios de código
- El archivo `.env` debe estar en `.gitignore`

### 3. Límites del Plan Gratuito

- **500 solicitudes por mes**
- **Archivos hasta 1MB**
- **Máximo 3 páginas por PDF**
- **Sin SLA de tiempo de actividad**

Para mayor capacidad, considera actualizar a un plan de pago.

### 4. Verificar Configuración

Una vez configurada la API Key, puedes verificar que todo funcione correctamente:

#### 4.1. Comando de Prueba
```bash
php artisan ocr:test
```

**Resultado esperado**:
```
🔍 Probando configuración de OCR...
API Key configurada: Sí
API URL: https://api.ocr.space/parse/image
Timeout: 60 segundos
✅ Configuración básica correcta.
🧪 Probando OCR con imagen de prueba...
✅ OCR funcionando correctamente!
🎉 Prueba de OCR completada.
```

#### 4.2. Ruta de Prueba Web
Visita: `http://127.0.0.1:8000/admin/ocr/test`

**Respuesta esperada**:
```json
{
  "status": "OK",
  "message": "OCR Controller está funcionando",
  "config": {
    "api_key_configured": "Sí",
    "api_url": "https://api.ocr.space/parse/image",
    "timeout": 60
  }
}
```

#### 4.3. Errores Comunes

**Error**: "API Key no configurada correctamente"
- **Solución**: Verifica que hayas reemplazado `your_api_key_here` con tu API Key real
- **Comando**: `php artisan config:clear` para limpiar caché

**Error**: "Invalid API Key"
- **Solución**: Verifica que la API Key sea correcta y esté activa
- **Verificar**: Inicia sesión en OCR.space para confirmar el estado de tu cuenta

## 🚀 Uso de la Funcionalidad

### 1. Acceder al Modal OCR

1. Ve a la página de creación de facturas: `/admin/facturas/create`
2. Busca el botón "Cargar Factura en PDF" después del campo "Placa Vehículo"
3. Haz clic para abrir el modal

### 2. Procesar una Factura PDF

1. **Seleccionar fecha**: Ingresa la fecha asociada al documento
2. **Cargar archivo**: 
   - Haz clic en "Seleccionar archivo PDF" o
   - Arrastra y suelta el archivo PDF en la zona designada
3. **Validaciones automáticas**:
   - Solo acepta archivos PDF
   - Tamaño máximo: 5MB
   - El campo de archivo se habilita solo con fecha válida
4. **Procesar**: Haz clic en "Guardar Documento"

### 3. Resultado del Procesamiento

El sistema:
1. Envía el PDF a la API de OCR Space
2. Extrae el texto usando reconocimiento óptico
3. Analiza el texto para identificar datos clave
4. Llena automáticamente los campos del formulario cuando es posible
5. Muestra un resumen de los datos extraídos

## 📊 Datos Extraídos Automáticamente

### Campos del Formulario que se Llenan:
- **Código de Factura**: Si se detecta el número
- **Fecha**: Usa la fecha proporcionada por el usuario
- **Total a Pagar**: Si se detecta el monto total
- **Proveedor**: Busca y selecciona automáticamente si coincide

### Información Adicional Detectada:
- **Items/Productos**: Lista de productos con cantidad y precio
- **Texto completo**: Todo el texto extraído del PDF
- **Datos estructurados**: JSON con toda la información procesada

## 🔍 Patrones de Reconocimiento

### Número de Factura
- `Factura: 12345`
- `Invoice No: ABC-123`
- `Fact. 98765`
- `# 456789`

### Total de Factura
- `Total: $1,234.56`
- `Amount: 1234567`
- `$1,234.56 Total`

### Proveedor/Empresa
- `Empresa: ACME S.A.S.`
- `Company: Tech Solutions LTDA`
- Nombres de empresa al inicio del documento

## ⚠️ Consideraciones Importantes

### Calidad del PDF
- **PDFs escaneados**: Mejor calidad de imagen = mejor reconocimiento
- **PDFs nativos**: Generalmente mejor precisión
- **Resolución**: Mínimo 300 DPI recomendado
- **Contraste**: Texto negro sobre fondo blanco es ideal

### Limitaciones
- La precisión depende de la calidad del documento
- Facturas con formatos muy complejos pueden requerir revisión manual
- El reconocimiento de texto en español puede variar según el documento

### Seguridad
- Los archivos se procesan temporalmente y se eliminan después del OCR
- La API de OCR Space procesa los documentos en sus servidores
- No almacenes información sensible en los PDFs si es posible

## 🛠️ Solución de Problemas

### Error: "API Key no válida"
- Verifica que `OCR_SPACE_API_KEY` esté configurada correctamente
- Confirma que la API Key sea válida en OCR.space

### Error: "Archivo demasiado grande"
- El archivo excede 5MB (límite del sistema)
- Reduce el tamaño del PDF o usa un plan de pago de OCR Space

### Error: "No se pudo procesar el PDF"
- El PDF puede estar corrupto o protegido con contraseña
- Intenta con un PDF diferente o convierte el archivo

### Datos no detectados correctamente
- Revisa la calidad del PDF
- Verifica que el texto sea legible
- Algunos formatos de factura pueden requerir ajustes en los patrones de reconocimiento

## 📈 Mejoras Futuras

- Entrenamiento de patrones específicos para facturas colombianas
- Integración con múltiples proveedores de OCR
- Procesamiento offline para mayor privacidad
- Validación automática de datos extraídos contra bases de datos

## 🔗 Enlaces Útiles

- [Documentación OCR.space](https://ocr.space/ocrapi)
- [Laravel OCR Space Package](https://github.com/cdsmths/laravel-ocr-space)
- [Mejores prácticas para OCR](https://ocr.space/blog)
