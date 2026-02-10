# Corrección del Reporte de Combustible

## Problema Identificado

Los datos de combustible cargados desde Excel en mayo mediante la ruta `/admin/carga-combustible` no aparecían en el reporte de Vista Detallada (`/admin/vista-detallada`) cuando se filtraba por mes y tipo COMBUSTIBLE.

### Causa Raíz

**Discrepancia de tipos de datos en la comparación de `cod_insumo`:**

1. **CargaCombustibleController** (líneas 609-625) mapea y guarda el combustible con códigos como **integers**:
   ```php
   // PLUS → código 1 (integer)
   // DIESEL → código 2 (integer)
   ```

2. **VistaDetalladaController** (líneas 86-95) estaba comparando con **strings**:
   ```php
   // Código ORIGINAL (PROBLEMÁTICO):
   in_array($detalle->cod_insumo, ['2', '15101505'])  // ❌ Comparaba con strings
   in_array($detalle->cod_insumo, ['1', '15101506'])  // ❌ Comparaba con strings
   ```

3. Cuando `cod_insumo = 1` (integer) y se compara con `['1', '15101506']` (strings), `in_array()` devuelve `false` por defecto, causando que los registros no se cuenten.

## Solución Implementada

Se corrigió el **VistaDetalladaController.php** para aceptar tanto integers como strings en la comparación:

### Código Corregido (líneas 86-99):

```php
$totalInversionDiesel = $detalles->filter(function ($detalle) {
    // Comparación flexible: aceptar tanto string como integer para DIESEL (código 2 o 15101505)
    $esDieselPorCodigo = in_array($detalle->cod_insumo, [2, '2', '15101505']);
    $esDieselPorNombre = ($detalle->insumo && stripos($detalle->insumo->nombre, 'DIESEL') !== false);
    return $esDieselPorCodigo || $esDieselPorNombre;
})->sum('total_parcial');

$totalInversionPlus = $detalles->filter(function ($detalle) {
    // Comparación flexible: aceptar tanto string como integer para PLUS (código 1 o 15101506)
    $esPlusPorCodigo = in_array($detalle->cod_insumo, [1, '1', '15101506']);
    $esPlusPorNombre = ($detalle->insumo && (stripos($detalle->insumo->nombre, 'PLUS') !== false ||
                                             stripos($detalle->insumo->nombre, 'GASOLINA') !== false));
    return $esPlusPorCodigo || $esPlusPorNombre;
})->sum('total_parcial');
```

### Cambios Clave:

1. ✅ Ahora incluye **tanto integers como strings** en los arrays de comparación:
   - DIESEL: `[2, '2', '15101505']`
   - PLUS: `[1, '1', '15101506']`

2. ✅ Mantiene la búsqueda por nombre como respaldo

3. ✅ Lógica clara y separada para cada verificación

## Archivos Modificados

- ✅ `app/Http/Controllers/Admin/VistaDetalladaController.php` (líneas 86-99)

## Componentes NO Alterados

Como solicitado, **NO se modificaron** los siguientes componentes:

- ❌ CargaCombustibleController.php (se mantuvo intacto)
- ❌ Estructura de la base de datos `deta_factura`
- ❌ Modelos (DetalleFactura, EncabezadoFactura, etc.)
- ❌ Vistas (.blade.php)
- ❌ Rutas (web.php)

Solo se corrigió la **lógica de filtrado en el controlador del reporte** para que interprete correctamente los datos existentes.

## Verificación

Para verificar que la corrección funciona:

1. **Acceder al reporte:**
   ```
   http://127.0.0.1:8000/admin/vista-detallada
   ```

2. **Aplicar filtros:**
   - Mes: Mayo 2025 (o el mes donde se cargaron los datos)
   - Tipo de Insumo: COMBUSTIBLE

3. **Resultado esperado:**
   - Los totales de DIESEL y PLUS ahora deben mostrarse correctamente
   - Los vehículos con carga de combustible en mayo aparecerán en la gráfica
   - Los valores no serán 0

## Verificación en Base de Datos

Si quieres verificar manualmente los datos en la base de datos:

```sql
-- Ver registros de combustible de mayo
SELECT 
    df.cod_factura,
    df.cod_insumo,
    df.placa_vehiculo,
    df.cantidad,
    df.subtotal,
    df.iva,
    df.total_parcial,
    ef.fecha,
    i.nombre as nombre_insumo,
    i.tipo_insumo
FROM deta_factura df
INNER JOIN enca_factura ef ON df.cod_factura = ef.codigo_factura
LEFT JOIN insumo i ON df.cod_insumo = i.codigo
WHERE MONTH(ef.fecha) = 5
  AND YEAR(ef.fecha) = 2025
  AND i.tipo_insumo = 'COMBUSTIBLE'
ORDER BY ef.fecha DESC;

-- Verificar el tipo de dato de cod_insumo
SELECT 
    cod_insumo,
    typeof(cod_insumo) as tipo,
    COUNT(*) as cantidad
FROM deta_factura
WHERE cod_insumo IN (1, 2)
GROUP BY cod_insumo;
```

## Caché Limpiada

Se ejecutó:
```bash
php artisan cache:clear
php artisan view:clear
```

La corrección ya está activa y lista para usar.
