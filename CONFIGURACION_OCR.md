# Configuración para Procesamiento OCR

Este documento explica cómo configurar el servidor para evitar problemas al procesar múltiples facturas con OCR.

## Problema Actual

El servidor Laravel se está cayendo (`ERR_CONNECTION_REFUSED`) cuando procesa múltiples facturas con OCR porque:

1. El procesamiento OCR consume mucho tiempo y memoria
2. Los límites de PHP por defecto son muy bajos
3. Procesar varias facturas simultáneamente sobrecarga el servidor

## Solución

### 1. Verificar Configuración Actual de PHP

Abre el archivo `php.ini` de XAMPP. En Windows generalmente está en:
```
C:\xampp\php\php.ini
```

### 2. Ajustar Límites Recomendados

Busca y modifica las siguientes directivas en `php.ini`:

```ini
; Tiempo máximo de ejecución (5 minutos)
max_execution_time = 300

; Límite de memoria (512 MB o más)
memory_limit = 512M

; Tamaño máximo de archivo para subir (20 MB)
upload_max_filesize = 20M

; Tamaño máximo de POST (25 MB)
post_max_size = 25M

; Tiempo máximo de entrada
max_input_time = 300
```

### 3. Reiniciar Servidor

Después de modificar `php.ini`, **DEBES REINICIAR** el servidor:

**Opción A: Desde el Panel de Control de XAMPP**
1. Detén Apache haciendo clic en "Stop"
2. Espera unos segundos
3. Inicia Apache haciendo clic en "Start"

**Opción B: Desde línea de comandos**
```bash
# Detener el servidor si está corriendo con artisan
taskkill /F /IM php.exe

# Volver a iniciar
php artisan serve
```

### 4. Verificar que los Cambios Funcionaron

Puedes verificar la configuración actual de PHP creando un archivo temporal:

**Crear:** `c:\xampp\htdocs\veihuv\public\phpinfo.php`
```php
<?php
phpinfo();
```

Luego visita: `http://localhost:8000/phpinfo.php`

Busca las siguientes configuraciones y verifica que tengan los valores correctos:
- `max_execution_time`
- `memory_limit`
- `upload_max_filesize`
- `post_max_size`

**⚠️ IMPORTANTE:** Elimina el archivo `phpinfo.php` después de verificar por seguridad.

### 5. Mejoras Adicionales Implementadas

Ya se implementaron las siguientes mejoras en el código:

✅ **OcrController.php:**
- Aumento de `set_time_limit()` de 180 a 300 segundos
- Aumento de `memory_limit` a 512M mediante código
- Logging detallado del inicio y fin del procesamiento
- Mejor manejo de errores con información completa

✅ **create.blade.php:**
- Mensaje de error mejorado cuando el servidor no responde
- Detecta específicamente `ERR_CONNECTION_REFUSED`
- Muestra instrucciones claras de solución

### 6. Recomendaciones de Uso

Para evitar sobrecargar el servidor:

1. **No procesar más de 3-4 facturas simultáneamente**
2. **Esperar** a que termine una antes de iniciar otra
3. **Revisar los logs** en `storage/logs/laravel.log` si hay problemas
4. **Monitorear el uso de memoria** del servidor

### 7. Verificar Logs

Si el servidor se cae, revisa los logs:

```bash
# Ver últimas 50 líneas del log
tail -n 50 storage/logs/laravel.log

# O en Windows PowerShell
Get-Content storage\logs\laravel.log -Tail 50
```

Busca líneas que contengan:
- `=== INICIO PROCESAMIENTO OCR ===`
- `=== FIN PROCESAMIENTO OCR (EXITOSO) ===`
- `=== ERROR EN PROCESAMIENTO OCR ===`

Esto te dirá exactamente qué factura causó el problema.

### 8. Comandos Útiles

```bash
# Ver procesos PHP corriendo
tasklist | findstr php

# Matar todos los procesos PHP si el servidor está colgado
taskkill /F /IM php.exe

# Reiniciar el servidor Laravel
php artisan serve

# Limpiar caché de Laravel
php artisan cache:clear
php artisan config:clear
php artisan view:clear
```

## Soporte

Si después de seguir estos pasos el problema persiste:

1. Revisa el archivo `storage/logs/laravel.log`
2. Verifica que las APIs (OCR.space y Groq) estén respondiendo
3. Prueba con archivos PDF más pequeños primero
4. Considera procesar las facturas de una en una en lugar de varias simultáneamente
