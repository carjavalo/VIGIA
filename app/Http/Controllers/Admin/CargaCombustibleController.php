<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\EncabezadoFactura;
use App\Models\DetalleFactura;
use App\Models\Vehiculo;
use App\Models\Insumo;
use App\Models\ActivityLog;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Storage;
use PhpOffice\PhpSpreadsheet\IOFactory;
use Carbon\Carbon;
use Exception;

class CargaCombustibleController extends Controller
{
    /**
     * Verificar que el usuario tenga permisos apropiados
     */
    private function checkValidRole()
    {
        $user = auth()->user();
        if (!$user || !$user->role || $user->role->nombre === 'Proveedor') {
            abort(403, 'No tienes permisos para acceder a esta funcionalidad.');
        }
    }

    /**
     * Mostrar la vista principal de carga de combustible
     */
    public function index()
    {
        $this->checkValidRole();
        
        return view('admin.carga-combustible.index');
    }

    /**
     * Procesar la carga del archivo Excel
     */
    public function upload(Request $request)
    {
        $this->checkValidRole();

        try {
            $request->validate([
                'archivo_excel' => 'required|file|mimes:xlsx,xls,csv|max:10240', // 10MB máximo
            ], [
                'archivo_excel.required' => 'Debe seleccionar un archivo Excel o CSV.',
                'archivo_excel.mimes' => 'El archivo debe ser de tipo Excel (.xlsx, .xls) o CSV (.csv).',
                'archivo_excel.max' => 'El archivo no puede ser mayor a 10MB.',
            ]);

            $archivo = $request->file('archivo_excel');

            // Validaciones adicionales del archivo
            if (!$archivo->isValid()) {
                throw new Exception('El archivo cargado no es válido o está corrupto.');
            }

            if (!$archivo->getPath() || !is_readable($archivo->getPath())) {
                throw new Exception('No se puede acceder al archivo temporal. Verifique los permisos del sistema.');
            }
            $nombreArchivo = time() . '_' . $archivo->getClientOriginalName();

            // Obtener información del archivo antes de moverlo
            $tamañoArchivo = $archivo->getSize();
            $nombreOriginal = $archivo->getClientOriginalName();

            // Asegurar que el directorio existe y tiene permisos correctos
            $directorioDestino = storage_path('app' . DIRECTORY_SEPARATOR . 'temp' . DIRECTORY_SEPARATOR . 'combustible');
            $this->verificarDirectorioTemporal($directorioDestino);

            // Guardar archivo usando método directo más confiable
            $rutaCompleta = $directorioDestino . DIRECTORY_SEPARATOR . $nombreArchivo;
            $guardadoExitoso = $this->guardarArchivoSeguro($archivo, $directorioDestino, $nombreArchivo);

            if (!$guardadoExitoso || !file_exists($rutaCompleta)) {
                throw new Exception("Error: No se pudo guardar el archivo. Directorio: {$directorioDestino}, Archivo: {$nombreArchivo}");
            }

            // Crear ruta relativa para compatibilidad con el resto del código
            $rutaArchivo = 'temp' . DIRECTORY_SEPARATOR . 'combustible' . DIRECTORY_SEPARATOR . $nombreArchivo;

            // Obtener el tamaño del archivo guardado como verificación adicional
            $tamañoArchivoGuardado = file_exists($rutaCompleta) ? filesize($rutaCompleta) : 0;

            Log::info('Archivo cargado exitosamente', [
                'nombre_original' => $nombreOriginal,
                'nombre_guardado' => $nombreArchivo,
                'ruta_relativa' => $rutaArchivo,
                'ruta_completa' => $rutaCompleta,
                'directorio_destino' => $directorioDestino,
                'tamaño_original' => $tamañoArchivo,
                'tamaño_guardado' => $tamañoArchivoGuardado,
                'archivo_existe' => file_exists($rutaCompleta)
            ]);

            // Procesar el archivo (Excel o CSV) y extraer datos
            $extension = strtolower($archivo->getClientOriginalExtension());
            if ($extension === 'csv') {
                $datosExtraidos = $this->procesarArchivoCSV($rutaArchivo);
            } else {
                // Intentar procesar como Excel, si falla usar CSV como fallback
                try {
                    $datosExtraidos = $this->procesarArchivoExcel($rutaArchivo);
                } catch (Exception $e) {
                    Log::warning('Error al procesar Excel, intentando conversión a CSV', [
                        'error' => $e->getMessage(),
                        'archivo' => $nombreArchivo
                    ]);
                    
                    // Si el archivo es Excel pero no se puede procesar, mostrar error informativo
                    throw new Exception('No se pudo procesar el archivo Excel debido a limitaciones del servidor (extensión ZIP no disponible). Por favor, exporte su archivo Excel como CSV y vuelva a intentar. Error técnico: ' . $e->getMessage());
                }
            }

            if (empty($datosExtraidos['datos'])) {
                Storage::delete($rutaArchivo);
                return redirect()->back()
                    ->with('error', 'No se encontraron datos válidos en el archivo a partir de la fila 10.');
            }

            // Normalizar datos numéricos para la vista previa
            $datosNormalizados = $this->normalizarDatosNumericos($datosExtraidos);

            // Guardar información en sesión para la vista previa
            session([
                'archivo_combustible' => $rutaArchivo,
                'datos_combustible' => $datosNormalizados,
                'nombre_archivo_original' => $archivo->getClientOriginalName()
            ]);

            return redirect()->route('admin.carga-combustible.preview');

        } catch (Exception $e) {
            Log::error('Error en carga de archivo de combustible', [
                'error' => $e->getMessage(),
                'usuario' => auth()->user()->name ?? 'Desconocido'
            ]);

            return redirect()->back()
                ->with('error', 'Error al procesar el archivo: ' . $e->getMessage());
        }
    }

    /**
     * Mostrar vista previa de los datos extraídos
     */
    public function preview()
    {
        $this->checkValidRole();

        $datosArchivo = session('datos_combustible');
        $nombreArchivo = session('nombre_archivo_original');

        if (!$datosArchivo || !$nombreArchivo) {
            return redirect()->route('admin.carga-combustible.index')
                ->with('error', 'No hay datos para mostrar. Por favor, cargue un archivo primero.');
        }

        return view('admin.carga-combustible.preview', [
            'datos' => $datosArchivo['datos'],
            'errores' => $datosArchivo['errores'] ?? [],
            'duplicados' => $datosArchivo['duplicados'] ?? [],
            'total_filas' => $datosArchivo['total_filas'],
            'nombre_archivo' => $nombreArchivo
        ]);
    }

    /**
     * Procesar y guardar los datos en la base de datos
     */
    public function process(Request $request)
    {
        $this->checkValidRole();

        $datosArchivo = session('datos_combustible');
        $rutaArchivo = session('archivo_combustible');

        if (!$datosArchivo || !$rutaArchivo) {
            return redirect()->route('admin.carga-combustible.index')
                ->with('error', 'No hay datos para procesar. Por favor, cargue un archivo primero.');
        }

        // Verificar si hay duplicados críticos que impidan el procesamiento
        if (isset($datosArchivo['duplicados'])) {
            $duplicados = $datosArchivo['duplicados'];
            $duplicadosCriticos = count($duplicados['por_codigo_factura']) + count($duplicados['filas_exactas']);

            if ($duplicadosCriticos > 0) {
                $mensajeError = "No se puede procesar el archivo debido a duplicados críticos: ";
                $mensajeError .= count($duplicados['por_codigo_factura']) . " código(s) de factura duplicado(s), ";
                $mensajeError .= count($duplicados['filas_exactas']) . " fila(s) exactamente duplicada(s). ";
                $mensajeError .= "Por favor, corrija estos duplicados en el archivo Excel y vuelva a cargar.";

                return redirect()->back()
                    ->with('error', $mensajeError)
                    ->with('duplicados_criticos', true);
            }
        }

        try {
            DB::beginTransaction();

            $registrosProcesados = 0;
            $errores = [];

            foreach ($datosArchivo['datos'] as $fila) {
                try {
                    // Validar datos antes de insertar
                    $erroresFila = $this->validarDatosFila($fila);
                    
                    if (!empty($erroresFila)) {
                        $errores[] = "Fila {$fila['fila']}: " . implode(', ', $erroresFila);
                        continue;
                    }

                    // Procesar la fila
                    $this->procesarFilaCombustible($fila);
                    $registrosProcesados++;

                } catch (Exception $e) {
                    $errores[] = "Fila {$fila['fila']}: Error al procesar - " . $e->getMessage();
                    Log::error('Error procesando fila de combustible', [
                        'fila' => $fila,
                        'error' => $e->getMessage()
                    ]);
                }
            }

            if (!empty($errores)) {
                DB::rollBack();
                
                // Limpiar archivo temporal
                if (Storage::exists($rutaArchivo)) {
                    Storage::delete($rutaArchivo);
                }
                
                return redirect()->back()
                    ->with('error', 'Se encontraron errores en el procesamiento:')
                    ->with('errores_detalle', $errores);
            }

            DB::commit();

            // Registrar actividad
            ActivityLog::log(
                auth()->id(),
                'create',
                'carga_combustible',
                null,
                "Carga masiva de combustible: {$registrosProcesados} registros procesados exitosamente"
            );

            // Limpiar sesión y archivo temporal
            session()->forget(['archivo_combustible', 'datos_combustible', 'nombre_archivo_original']);
            if (Storage::exists($rutaArchivo)) {
                Storage::delete($rutaArchivo);
            }

            return redirect()->route('admin.carga-combustible.index')
                ->with('success', "Procesamiento completado exitosamente. {$registrosProcesados} registros de combustible fueron cargados.");

        } catch (Exception $e) {
            DB::rollBack();

            Log::error('Error en procesamiento masivo de combustible', [
                'error' => $e->getMessage(),
                'usuario' => auth()->user()->name
            ]);

            return redirect()->back()
                ->with('error', 'Error en el procesamiento: ' . $e->getMessage());
        }
    }

    /**
     * Procesar archivo Excel y extraer datos desde la fila 10
     */
    private function procesarArchivoExcel($rutaArchivo)
    {
        $datos = [];
        $errores = [];

        try {
            // Construir ruta completa directamente (ya normalizada desde upload)
            $rutaCompleta = storage_path('app' . DIRECTORY_SEPARATOR . $rutaArchivo);

            // Log para debugging
            Log::info('Intentando procesar archivo Excel', [
                'ruta_original' => $rutaArchivo,
                'ruta_completa' => $rutaCompleta,
                'archivo_existe' => file_exists($rutaCompleta)
            ]);

            if (!file_exists($rutaCompleta)) {
                throw new Exception("El archivo no existe en la ruta: {$rutaCompleta}");
            }

            // Cargar el archivo Excel usando PhpSpreadsheet
            $spreadsheet = IOFactory::load($rutaCompleta);
            $worksheet = $spreadsheet->getActiveSheet();
            $highestRow = $worksheet->getHighestRow();

            // Primero, recopilar todos los valores de las celdas M y N para contexto
            $valoresCeldaM = [];
            $valoresCeldaN = [];
            for ($fila = 10; $fila <= $highestRow; $fila++) {
                $codigoFactura = $worksheet->getCell('A' . $fila)->getCalculatedValue();
                if (!empty($codigoFactura)) {
                    $valorM = $worksheet->getCell('M' . $fila)->getCalculatedValue();
                    $valorN = $worksheet->getCell('N' . $fila)->getCalculatedValue();
                    $valoresCeldaM[] = $this->convertirAFloat($valorM);
                    $valoresCeldaN[] = $this->convertirAFloat($valorN);
                }
            }

            // Procesar desde la fila 10 en adelante con contexto
            for ($fila = 10; $fila <= $highestRow; $fila++) {
                $codigoFactura = $worksheet->getCell('A' . $fila)->getCalculatedValue();

                // Si no hay código de factura, saltar esta fila
                if (empty($codigoFactura)) {
                    continue;
                }

                // Extraer valores de celdas M y N para debugging
                $valorCeldaM = $worksheet->getCell('M' . $fila)->getCalculatedValue();
                $valorCeldaN = $worksheet->getCell('N' . $fila)->getCalculatedValue();

                // Aplicar transformaciones inteligentes con contexto
                $valorCeldaMTransformado = $this->aplicarTransformacionCeldaM($valorCeldaM, $valoresCeldaM);
                $valorCeldaNTransformado = $this->aplicarTransformacionCeldaN($valorCeldaN, $valoresCeldaN);

                // Log detallado para debugging
                Log::info("Extrayendo datos de fila {$fila}", [
                    'codigo_factura' => $codigoFactura,
                    'celda_M_raw' => $worksheet->getCell('M' . $fila)->getValue(),
                    'celda_M_calculated' => $valorCeldaM,
                    'celda_M_formatted' => $worksheet->getCell('M' . $fila)->getFormattedValue(),
                    'celda_M_transformado' => $valorCeldaMTransformado,
                    'celda_M_type' => gettype($valorCeldaM),
                    'celda_M_empty' => empty($valorCeldaM),
                    'celda_N_raw' => $worksheet->getCell('N' . $fila)->getValue(),
                    'celda_N_calculated' => $valorCeldaN,
                    'celda_N_formatted' => $worksheet->getCell('N' . $fila)->getFormattedValue(),
                    'celda_N_transformado' => $valorCeldaNTransformado,
                    'celda_N_type' => gettype($valorCeldaN),
                    'celda_N_empty' => empty($valorCeldaN),
                ]);

                // Extraer y formatear placa de vehículo
                $placaOriginal = trim($worksheet->getCell('F' . $fila)->getCalculatedValue());
                $placaFormateada = $this->formatearPlacaVehiculo($placaOriginal);

                $datos[] = [
                    'fila' => $fila,
                    'codigo_factura' => $codigoFactura,
                    'fecha' => $worksheet->getCell('B' . $fila)->getCalculatedValue(),
                    'placa_vehiculo' => $placaFormateada,
                    'tipo_combustible' => $worksheet->getCell('I' . $fila)->getCalculatedValue(),
                    'cantidad' => $worksheet->getCell('J' . $fila)->getCalculatedValue(),
                    'iva' => $worksheet->getCell('L' . $fila)->getCalculatedValue(),
                    'subtotal' => $valorCeldaMTransformado,
                    'total_pagar' => $valorCeldaNTransformado, // Valor de celda N10 transformado
                ];
            }

        } catch (Exception $e) {
            Log::error('Error al procesar archivo Excel', [
                'ruta_archivo' => $rutaArchivo,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);
            throw new Exception('Error al leer el archivo Excel: ' . $e->getMessage());
        }

        // Validar duplicados antes de retornar
        $validacionDuplicados = $this->validarDuplicados($datos);

        return [
            'datos' => $datos,
            'errores' => array_merge($errores, $validacionDuplicados['errores']),
            'duplicados' => $validacionDuplicados['duplicados'],
            'total_filas' => count($datos)
        ];
    }

    /**
     * Procesar archivo CSV y extraer datos desde la fila 10 (fallback para cuando Excel no esté disponible)
     */
    private function procesarArchivoCSV($rutaArchivo)
    {
        $datos = [];
        $errores = [];

        try {
            // Construir ruta completa directamente (ya normalizada desde upload)
            $rutaCompleta = storage_path('app' . DIRECTORY_SEPARATOR . $rutaArchivo);

            if (!file_exists($rutaCompleta)) {
                throw new Exception("El archivo CSV no existe en la ruta: {$rutaCompleta}");
            }

            $handle = fopen($rutaCompleta, 'r');
            if (!$handle) {
                throw new Exception('No se pudo abrir el archivo CSV');
            }

            // Primero, recopilar todos los valores de las celdas M y N para contexto
            $valoresCeldaM = [];
            $valoresCeldaN = [];
            $numeroFila = 0;
            while (($fila = fgetcsv($handle, 1000, ',')) !== FALSE) {
                $numeroFila++;
                if ($numeroFila >= 10 && count($fila) >= 14) { // Ahora necesitamos al menos 14 columnas para incluir N
                    $codigoFactura = trim($fila[0]);
                    if (!empty($codigoFactura)) {
                        $valorM = isset($fila[12]) ? trim($fila[12]) : '';
                        $valorN = isset($fila[13]) ? trim($fila[13]) : '';
                        $valoresCeldaM[] = $this->convertirAFloat($valorM);
                        $valoresCeldaN[] = $this->convertirAFloat($valorN);
                    }
                }
            }

            // Reiniciar el archivo para procesamiento
            rewind($handle);
            $numeroFila = 0;

            while (($fila = fgetcsv($handle, 1000, ',')) !== FALSE) {
                $numeroFila++;

                // Procesar solo desde la fila 10 en adelante
                if ($numeroFila < 10) {
                    continue;
                }

                // Verificar que la fila tenga suficientes columnas (al menos hasta la N = índice 13)
                if (count($fila) < 14) {
                    continue;
                }

                $codigoFactura = trim($fila[0]); // Columna A

                // Si no hay código de factura, saltar esta fila
                if (empty($codigoFactura)) {
                    continue;
                }

                // Extraer valores de celdas M y N para debugging
                $valorCeldaM = isset($fila[12]) ? trim($fila[12]) : '';
                $valorCeldaN = isset($fila[13]) ? trim($fila[13]) : '';

                // Aplicar transformaciones inteligentes con contexto
                $valorCeldaMTransformado = $this->aplicarTransformacionCeldaM($valorCeldaM, $valoresCeldaM);
                $valorCeldaNTransformado = $this->aplicarTransformacionCeldaN($valorCeldaN, $valoresCeldaN);

                // Log detallado para debugging
                Log::info("Extrayendo datos CSV de fila {$numeroFila}", [
                    'codigo_factura' => $codigoFactura,
                    'total_columnas' => count($fila),
                    'celda_M_index_12' => isset($fila[12]) ? $fila[12] : 'NO_EXISTE',
                    'celda_M_trimmed' => $valorCeldaM,
                    'celda_M_transformado' => $valorCeldaMTransformado,
                    'celda_M_type' => gettype($valorCeldaM),
                    'celda_M_empty' => empty($valorCeldaM),
                    'celda_N_index_13' => isset($fila[13]) ? $fila[13] : 'NO_EXISTE',
                    'celda_N_trimmed' => $valorCeldaN,
                    'celda_N_transformado' => $valorCeldaNTransformado,
                    'celda_N_type' => gettype($valorCeldaN),
                    'celda_N_empty' => empty($valorCeldaN),
                    'fila_completa' => $fila,
                ]);

                // Extraer y formatear placa de vehículo
                $placaOriginal = trim($fila[5]); // Columna F
                $placaFormateada = $this->formatearPlacaVehiculo($placaOriginal);

                $datos[] = [
                    'fila' => $numeroFila,
                    'codigo_factura' => $codigoFactura,
                    'fecha' => trim($fila[1]), // Columna B
                    'placa_vehiculo' => $placaFormateada,
                    'tipo_combustible' => trim($fila[8]), // Columna I
                    'cantidad' => trim($fila[9]), // Columna J
                    'iva' => trim($fila[11]), // Columna L
                    'subtotal' => $valorCeldaMTransformado, // Columna M
                    'total_pagar' => $valorCeldaNTransformado, // Columna N transformada
                ];
            }

            fclose($handle);

        } catch (Exception $e) {
            throw new Exception('Error al leer el archivo CSV: ' . $e->getMessage());
        }

        // Validar duplicados antes de retornar
        $validacionDuplicados = $this->validarDuplicados($datos);

        return [
            'datos' => $datos,
            'errores' => array_merge($errores, $validacionDuplicados['errores']),
            'duplicados' => $validacionDuplicados['duplicados'],
            'total_filas' => count($datos)
        ];
    }

    /**
     * Validar los datos de una fila antes de procesarla
     */
    private function validarDatosFila($fila)
    {
        $errores = [];

        // Validar código de factura único
        if (EncabezadoFactura::where('codigo_factura', $fila['codigo_factura'])->exists()) {
            $errores[] = "El código de factura '{$fila['codigo_factura']}' ya existe";
        }

        // Validar que la placa del vehículo exista
        if (!Vehiculo::where('placa', $fila['placa_vehiculo'])->exists()) {
            $errores[] = "La placa '{$fila['placa_vehiculo']}' no existe en el sistema";
        }

        // Validar tipo de combustible y mapeo a código de insumo
        $codigoInsumo = $this->mapearTipoCombustible($fila['tipo_combustible']);
        if (!$codigoInsumo) {
            $errores[] = "Tipo de combustible inválido: '{$fila['tipo_combustible']}'. Debe contener PLUS o DIESEL";
        } else {
            // Verificar que el código de insumo exista
            if (!Insumo::where('codigo', $codigoInsumo)->exists()) {
                $errores[] = "El código de insumo {$codigoInsumo} no existe en el sistema";
            }
        }

        // Validar formato de fecha
        try {
            $this->parsearFecha($fila['fecha']);
        } catch (Exception $e) {
            $errores[] = "Fecha inválida: '{$fila['fecha']}'";
        }

        // Validar campos numéricos
        if (!is_numeric($fila['cantidad']) || $fila['cantidad'] <= 0) {
            $errores[] = "Cantidad inválida: '{$fila['cantidad']}'";
        }

        if (!is_numeric($fila['iva']) || $fila['iva'] < 0) {
            $errores[] = "IVA inválido: '{$fila['iva']}'";
        }

        if (!is_numeric($fila['subtotal']) || $fila['subtotal'] <= 0) {
            $errores[] = "Subtotal inválido: '{$fila['subtotal']}'";
        }

        return $errores;
    }

    /**
     * Procesar una fila de combustible y guardar en base de datos
     */
    private function procesarFilaCombustible($fila)
    {
        // Convertir y validar datos
        $fecha = $this->parsearFecha($fila['fecha']);
        $cantidad = $this->convertirDecimal($fila['cantidad'], 3);
        $iva = $this->convertirDecimal($fila['iva'], 2);
        $subtotal = $this->convertirDecimal($fila['subtotal'], 3);
        $totalPagar = $this->convertirDecimal($fila['total_pagar'], 2);

        // Calcular campos derivados
        $valorUnit = round($subtotal / $cantidad, 2);
        $totalParcial = $subtotal + $iva;

        // Crear encabezado de factura
        $encabezado = EncabezadoFactura::create([
            'codigo_factura' => $fila['codigo_factura'],
            'proveedor_name' => 'ESTACION DE SERVICIO LA 25',
            'fecha' => $fecha,
            'proveedor_tel' => '3147965989',
            'recibio_cliente' => auth()->user()->name,
            'total_pagar' => $totalPagar,
        ]);

        // Crear detalle de factura
        DetalleFactura::create([
            'cod_factura' => $fila['codigo_factura'],
            'cod_insumo' => $this->mapearTipoCombustible($fila['tipo_combustible']),
            'placa_vehiculo' => $fila['placa_vehiculo'],
            'cantidad' => $cantidad,
            'valor_unit' => $valorUnit,
            'total_parcial' => $totalParcial,
            'iva' => $iva,
            'subtotal' => $subtotal,
        ]);
    }

    /**
     * Mapear tipo de combustible a código de insumo
     * Detecta las palabras clave "PLUS" o "DIESEL" dentro del contenido de la celda
     */
    private function mapearTipoCombustible($tipoCombustible)
    {
        // Convertir a mayúsculas y limpiar espacios
        $tipoCombustibleLimpio = strtoupper(trim($tipoCombustible));

        // Buscar las palabras clave dentro del texto
        if (strpos($tipoCombustibleLimpio, 'PLUS') !== false) {
            return 1; // Código para PLUS
        }

        if (strpos($tipoCombustibleLimpio, 'DIESEL') !== false) {
            return 2; // Código para DIESEL
        }

        // Si no se encuentra ninguna palabra clave, retornar null
        return null;
    }

    /**
     * Parsear fecha desde diferentes formatos incluyendo DD-MM-YYYY HH:MM AM/PM
     */
    private function parsearFecha($fecha)
    {
        try {
            // Si es un número (fecha de Excel serializada)
            if (is_numeric($fecha)) {
                $fechaCarbon = \PhpOffice\PhpSpreadsheet\Shared\Date::excelToDateTimeObject($fecha);
                return $fechaCarbon->format('Y-m-d H:i:s');
            }

            // Si es una cadena, limpiar y procesar
            if (is_string($fecha)) {
                $fecha = trim($fecha);

                // Formato específico: DD-MM-YYYY HH:MM AM/PM
                if (preg_match('/^(\d{1,2})-(\d{1,2})-(\d{4})\s+(\d{1,2}):(\d{2})\s+(AM|PM)$/i', $fecha, $matches)) {
                    $dia = str_pad($matches[1], 2, '0', STR_PAD_LEFT);
                    $mes = str_pad($matches[2], 2, '0', STR_PAD_LEFT);
                    $anio = $matches[3];
                    $hora = intval($matches[4]);
                    $minuto = $matches[5];
                    $ampm = strtoupper($matches[6]);

                    // Convertir formato 12 horas a 24 horas
                    if ($ampm === 'PM' && $hora !== 12) {
                        $hora += 12;
                    } elseif ($ampm === 'AM' && $hora === 12) {
                        $hora = 0;
                    }

                    $horaFormateada = str_pad($hora, 2, '0', STR_PAD_LEFT);
                    $fechaFormateada = "{$anio}-{$mes}-{$dia} {$horaFormateada}:{$minuto}:00";

                    // Validar que la fecha sea válida
                    $fechaCarbon = Carbon::createFromFormat('Y-m-d H:i:s', $fechaFormateada);
                    if ($fechaCarbon !== false) {
                        return $fechaCarbon->format('Y-m-d H:i:s');
                    }
                }

                // Formato: DD/MM/YYYY HH:MM AM/PM
                if (preg_match('/^(\d{1,2})\/(\d{1,2})\/(\d{4})\s+(\d{1,2}):(\d{2})\s+(AM|PM)$/i', $fecha, $matches)) {
                    $dia = str_pad($matches[1], 2, '0', STR_PAD_LEFT);
                    $mes = str_pad($matches[2], 2, '0', STR_PAD_LEFT);
                    $anio = $matches[3];
                    $hora = intval($matches[4]);
                    $minuto = $matches[5];
                    $ampm = strtoupper($matches[6]);

                    // Convertir formato 12 horas a 24 horas
                    if ($ampm === 'PM' && $hora !== 12) {
                        $hora += 12;
                    } elseif ($ampm === 'AM' && $hora === 12) {
                        $hora = 0;
                    }

                    $horaFormateada = str_pad($hora, 2, '0', STR_PAD_LEFT);
                    $fechaFormateada = "{$anio}-{$mes}-{$dia} {$horaFormateada}:{$minuto}:00";

                    // Validar que la fecha sea válida
                    $fechaCarbon = Carbon::createFromFormat('Y-m-d H:i:s', $fechaFormateada);
                    if ($fechaCarbon !== false) {
                        return $fechaCarbon->format('Y-m-d H:i:s');
                    }
                }

                // Intentar formatos estándar con Carbon::createFromFormat
                $formatos = [
                    'Y-m-d H:i:s',
                    'Y-m-d',
                    'd/m/Y H:i:s',
                    'd/m/Y',
                    'd-m-Y H:i:s',
                    'd-m-Y',
                    'm/d/Y H:i:s',
                    'm/d/Y',
                    'm-d-Y H:i:s',
                    'm-d-Y',
                ];

                foreach ($formatos as $formato) {
                    $fechaCarbon = Carbon::createFromFormat($formato, $fecha);
                    if ($fechaCarbon !== false) {
                        return $fechaCarbon->format('Y-m-d H:i:s');
                    }
                }

                // Como último recurso, intentar con Carbon::parse
                $fechaCarbon = Carbon::parse($fecha);
                return $fechaCarbon->format('Y-m-d H:i:s');
            }

            // Si no es string ni número, intentar conversión directa
            $fechaCarbon = Carbon::parse($fecha);
            return $fechaCarbon->format('Y-m-d H:i:s');

        } catch (Exception $e) {
            throw new Exception("Formato de fecha inválido: '{$fecha}'. Formatos soportados: DD-MM-YYYY HH:MM AM/PM, DD/MM/YYYY HH:MM AM/PM, DD-MM-YYYY, DD/MM/YYYY, YYYY-MM-DD");
        }
    }

    /**
     * Convertir valor a decimal con precisión específica
     */
    private function convertirDecimal($valor, $decimales)
    {
        // Limpiar el valor (remover símbolos de moneda, espacios, comas como separadores de miles)
        $valor = str_replace(['$', ' ', ',', '€', '£', '¥'], ['', '', '', '', '', ''], trim($valor));

        // Convertir a float y redondear
        $valor = (float) $valor;

        return round($valor, $decimales);
    }

    /**
     * Formatear placa de vehículo: remover espacios y convertir a mayúsculas
     * Convierte formato ONI 970 → ONI970
     */
    private function formatearPlacaVehiculo($placa)
    {
        // Limpiar la placa: remover TODOS los espacios y convertir a mayúsculas
        $placa = strtoupper(str_replace(' ', '', trim($placa)));

        Log::info("Formateo de placa de vehículo", [
            'placa_formateada' => $placa,
            'longitud' => strlen($placa)
        ]);

        return $placa;
    }

    /**
     * Verificar y crear directorio temporal con permisos apropiados
     */
    private function verificarDirectorioTemporal($directorio)
    {
        try {
            // Crear directorio si no existe
            if (!is_dir($directorio)) {
                if (!mkdir($directorio, 0755, true)) {
                    throw new Exception("No se pudo crear el directorio temporal: {$directorio}");
                }
                Log::info("Directorio temporal creado: {$directorio}");
            }

            // Verificar permisos de escritura
            if (!is_writable($directorio)) {
                // Intentar cambiar permisos
                if (!chmod($directorio, 0755)) {
                    throw new Exception("El directorio temporal no tiene permisos de escritura: {$directorio}");
                }
                Log::info("Permisos del directorio temporal actualizados: {$directorio}");
            }

            // Verificar permisos de lectura
            if (!is_readable($directorio)) {
                throw new Exception("El directorio temporal no tiene permisos de lectura: {$directorio}");
            }

            Log::info("Directorio temporal verificado exitosamente: {$directorio}");

        } catch (Exception $e) {
            Log::error("Error al verificar directorio temporal", [
                'directorio' => $directorio,
                'error' => $e->getMessage()
            ]);
            throw new Exception("Error al preparar directorio temporal: " . $e->getMessage());
        }
    }

    /**
     * Guardar archivo de forma segura con validaciones adicionales
     */
    private function guardarArchivoSeguro($archivo, $directorioDestino, $nombreArchivo)
    {
        try {
            // Verificar que el archivo temporal aún existe y es accesible
            $rutaTemporal = $archivo->getPath();
            if (!file_exists($rutaTemporal) || !is_readable($rutaTemporal)) {
                throw new Exception("El archivo temporal no es accesible: {$rutaTemporal}");
            }

            // Verificar que el directorio de destino es escribible
            if (!is_writable($directorioDestino)) {
                throw new Exception("El directorio de destino no es escribible: {$directorioDestino}");
            }

            // Intentar mover el archivo
            $resultado = $archivo->move($directorioDestino, $nombreArchivo);

            if (!$resultado) {
                throw new Exception("El método move() falló sin excepción");
            }

            // Verificar que el archivo se movió correctamente
            $rutaCompleta = $directorioDestino . DIRECTORY_SEPARATOR . $nombreArchivo;
            if (!file_exists($rutaCompleta)) {
                throw new Exception("El archivo no existe después del movimiento: {$rutaCompleta}");
            }

            // Verificar que el archivo es legible
            if (!is_readable($rutaCompleta)) {
                throw new Exception("El archivo guardado no es legible: {$rutaCompleta}");
            }

            Log::info("Archivo guardado exitosamente", [
                'ruta_temporal' => $rutaTemporal,
                'ruta_final' => $rutaCompleta,
                'tamaño' => filesize($rutaCompleta)
            ]);

            return true;

        } catch (Exception $e) {
            Log::error("Error al guardar archivo", [
                'directorio' => $directorioDestino,
                'nombre_archivo' => $nombreArchivo,
                'error' => $e->getMessage()
            ]);
            throw new Exception("Error al guardar archivo: " . $e->getMessage());
        }
    }

    /**
     * Normalizar datos numéricos para la vista previa
     */
    private function normalizarDatosNumericos($datosExtraidos)
    {
        $datosNormalizados = $datosExtraidos;

        if (isset($datosNormalizados['datos']) && is_array($datosNormalizados['datos'])) {
            foreach ($datosNormalizados['datos'] as &$fila) {
                // Convertir campos numéricos a float para evitar errores en number_format()
                $fila['cantidad'] = $this->convertirAFloat($fila['cantidad']);
                $fila['iva'] = $this->convertirAFloat($fila['iva']);
                $fila['subtotal'] = $this->convertirAFloat($fila['subtotal']);
                $fila['total_pagar'] = $this->convertirAFloat($fila['total_pagar']);
            }
        }

        return $datosNormalizados;
    }

    /**
     * Convertir valor a float de forma segura
     */
    private function convertirAFloat($valor)
    {
        // Si ya es numérico, convertir directamente
        if (is_numeric($valor)) {
            return (float) $valor;
        }

        // Si es string, limpiar y convertir
        if (is_string($valor)) {
            // Remover símbolos de moneda, espacios, comas como separadores de miles
            $valorLimpio = str_replace(['$', ' ', ',', '€', '£', '¥'], ['', '', '', '', '', ''], trim($valor));

            // Si después de limpiar es numérico, convertir
            if (is_numeric($valorLimpio)) {
                return (float) $valorLimpio;
            }
        }

        // Si no se puede convertir, retornar 0
        return 0.0;
    }

    /**
     * Desplazar punto decimal 3 posiciones hacia la derecha
     * Método directo de formateo decimal sin multiplicación matemática
     */
    private function desplazarPuntoDecimal($valor, $posiciones = 3)
    {
        // Convertir a float usando la función existente
        $valorFloat = $this->convertirAFloat($valor);

        // Si el valor es 0, retornar 0
        if ($valorFloat == 0) {
            return 0.0;
        }

        // Convertir a string para manipulación precisa
        $valorString = (string) $valorFloat;

        // Buscar la posición del punto decimal
        $posicionPunto = strpos($valorString, '.');

        if ($posicionPunto === false) {
            // No hay punto decimal, agregar ceros
            $valorString .= str_repeat('0', $posiciones);
        } else {
            // Hay punto decimal, moverlo
            $parteEntera = substr($valorString, 0, $posicionPunto);
            $parteDecimal = substr($valorString, $posicionPunto + 1);

            // Agregar ceros si la parte decimal es más corta que las posiciones a mover
            $parteDecimal = str_pad($parteDecimal, $posiciones, '0', STR_PAD_RIGHT);

            // Mover las cifras decimales a la parte entera
            $nuevaParteEntera = $parteEntera . substr($parteDecimal, 0, $posiciones);
            $nuevaParteDecimal = substr($parteDecimal, $posiciones);

            // Construir el nuevo número
            if (empty($nuevaParteDecimal) || $nuevaParteDecimal === '0' || $nuevaParteDecimal === str_repeat('0', strlen($nuevaParteDecimal))) {
                $valorString = $nuevaParteEntera;
            } else {
                $valorString = $nuevaParteEntera . '.' . rtrim($nuevaParteDecimal, '0');
            }
        }

        return (float) $valorString;
    }

    /**
     * Aplicar transformación inteligente a la celda M10
     * Desplaza el punto decimal 3 posiciones hacia la derecha si los valores necesitan corrección
     */
    private function aplicarTransformacionCeldaM($valor, $valoresContexto = [])
    {
        // Convertir a float usando la función existente
        $valorFloat = $this->convertirAFloat($valor);

        // Detectar si necesita transformación basado en el contexto
        $necesitaTransformacion = $this->detectarNecesidadTransformacion($valorFloat, $valoresContexto);

        // Aplicar transformación usando desplazamiento decimal en lugar de multiplicación
        $valorTransformado = $necesitaTransformacion ? $this->desplazarPuntoDecimal($valorFloat, 3) : $valorFloat;

        // Log de la transformación para debugging
        Log::info("Transformación inteligente celda M", [
            'valor_original' => $valor,
            'valor_float' => $valorFloat,
            'necesita_transformacion' => $necesitaTransformacion,
            'valor_transformado' => $valorTransformado,
            'metodo_aplicado' => $necesitaTransformacion ? 'desplazamiento_decimal_3_posiciones' : 'sin_transformacion'
        ]);

        return $valorTransformado;
    }

    /**
     * Aplicar transformación inteligente a la celda N10
     * Desplaza el punto decimal 3 posiciones hacia la derecha si los valores necesitan corrección
     */
    private function aplicarTransformacionCeldaN($valor, $valoresContexto = [])
    {
        // Convertir a float usando la función existente
        $valorFloat = $this->convertirAFloat($valor);

        // Detectar si necesita transformación basado en el contexto
        $necesitaTransformacion = $this->detectarNecesidadTransformacion($valorFloat, $valoresContexto);

        // Aplicar transformación usando desplazamiento decimal en lugar de multiplicación
        $valorTransformado = $necesitaTransformacion ? $this->desplazarPuntoDecimal($valorFloat, 3) : $valorFloat;

        // Log de la transformación para debugging
        Log::info("Transformación inteligente celda N", [
            'valor_original' => $valor,
            'valor_float' => $valorFloat,
            'necesita_transformacion' => $necesitaTransformacion,
            'valor_transformado' => $valorTransformado,
            'metodo_aplicado' => $necesitaTransformacion ? 'desplazamiento_decimal_3_posiciones' : 'sin_transformacion'
        ]);

        return $valorTransformado;
    }

    /**
     * Detectar si un valor necesita transformación × 1000
     * Basado en heurísticas de rangos de valores típicos
     */
    private function detectarNecesidadTransformacion($valor, $valoresContexto = [])
    {
        // Si el valor es 0, no necesita transformación
        if ($valor == 0) {
            return false;
        }

        // Si el valor ya es mayor a 10,000, probablemente no necesita transformación
        if ($valor >= 10000) {
            return false;
        }

        // Si tenemos contexto de otros valores, usar promedio para decidir
        if (!empty($valoresContexto)) {
            $valoresNumericos = array_filter($valoresContexto, function($v) {
                return is_numeric($v) && $v > 0;
            });

            if (count($valoresNumericos) > 0) {
                $promedio = array_sum($valoresNumericos) / count($valoresNumericos);

                // Si el promedio es menor a 1000, probablemente necesita transformación
                if ($promedio < 1000) {
                    return true;
                }

                // Si el promedio está entre 1000 y 100000, probablemente no necesita
                if ($promedio >= 1000 && $promedio <= 100000) {
                    return false;
                }
            }
        }

        // Heurística por defecto: valores menores a 1000 probablemente necesitan transformación
        // Esto cubre casos como 48.590 → 48,590
        return $valor < 1000;
    }

    /**
     * Validar duplicados en los datos extraídos del archivo
     * Detecta múltiples tipos de duplicación para garantizar integridad de datos
     */
    private function validarDuplicados($datos)
    {
        $errores = [];
        $duplicados = [
            'por_codigo_factura' => [],
            'por_combinacion_campos' => [],
            'filas_exactas' => []
        ];

        // 1. DETECTAR DUPLICADOS POR CÓDIGO DE FACTURA
        $codigosFactura = [];
        foreach ($datos as $index => $fila) {
            $codigo = $fila['codigo_factura'];

            if (isset($codigosFactura[$codigo])) {
                // Duplicado encontrado
                $duplicados['por_codigo_factura'][] = [
                    'codigo_factura' => $codigo,
                    'filas' => [$codigosFactura[$codigo]['fila'], $fila['fila']],
                    'indices' => [$codigosFactura[$codigo]['index'], $index]
                ];

                $errores[] = "DUPLICADO - Código de factura '{$codigo}' aparece en las filas {$codigosFactura[$codigo]['fila']} y {$fila['fila']}";
            } else {
                $codigosFactura[$codigo] = [
                    'fila' => $fila['fila'],
                    'index' => $index
                ];
            }
        }

        // 2. DETECTAR DUPLICADOS POR COMBINACIÓN DE CAMPOS CLAVE
        $combinacionesClave = [];
        foreach ($datos as $index => $fila) {
            $claveCombinacion = $fila['codigo_factura'] . '|' . $fila['fecha'] . '|' . $fila['placa_vehiculo'];

            if (isset($combinacionesClave[$claveCombinacion])) {
                // Duplicado por combinación encontrado
                $duplicados['por_combinacion_campos'][] = [
                    'codigo_factura' => $fila['codigo_factura'],
                    'fecha' => $fila['fecha'],
                    'placa_vehiculo' => $fila['placa_vehiculo'],
                    'filas' => [$combinacionesClave[$claveCombinacion]['fila'], $fila['fila']],
                    'indices' => [$combinacionesClave[$claveCombinacion]['index'], $index]
                ];

                $errores[] = "DUPLICADO - Combinación código '{$fila['codigo_factura']}' + fecha '{$fila['fecha']}' + placa '{$fila['placa_vehiculo']}' aparece en las filas {$combinacionesClave[$claveCombinacion]['fila']} y {$fila['fila']}";
            } else {
                $combinacionesClave[$claveCombinacion] = [
                    'fila' => $fila['fila'],
                    'index' => $index
                ];
            }
        }

        // 3. DETECTAR FILAS EXACTAMENTE IGUALES
        $filasExactas = [];
        foreach ($datos as $index => $fila) {
            // Crear hash de todos los campos relevantes
            $hashFila = md5(
                $fila['codigo_factura'] . '|' .
                $fila['fecha'] . '|' .
                $fila['placa_vehiculo'] . '|' .
                $fila['tipo_combustible'] . '|' .
                $fila['cantidad'] . '|' .
                $fila['iva'] . '|' .
                $fila['subtotal']
            );

            if (isset($filasExactas[$hashFila])) {
                // Fila exactamente igual encontrada
                $duplicados['filas_exactas'][] = [
                    'hash' => $hashFila,
                    'datos' => $fila,
                    'filas' => [$filasExactas[$hashFila]['fila'], $fila['fila']],
                    'indices' => [$filasExactas[$hashFila]['index'], $index]
                ];

                $errores[] = "DUPLICADO EXACTO - Fila {$fila['fila']} es idéntica a la fila {$filasExactas[$hashFila]['fila']} en todos los campos";
            } else {
                $filasExactas[$hashFila] = [
                    'fila' => $fila['fila'],
                    'index' => $index
                ];
            }
        }

        // 4. GENERAR RESUMEN DE DUPLICADOS
        $totalDuplicados = count($duplicados['por_codigo_factura']) +
                          count($duplicados['por_combinacion_campos']) +
                          count($duplicados['filas_exactas']);

        if ($totalDuplicados > 0) {
            $errores[] = "RESUMEN: Se encontraron {$totalDuplicados} tipos de duplicación en el archivo";

            if (count($duplicados['por_codigo_factura']) > 0) {
                $errores[] = "- " . count($duplicados['por_codigo_factura']) . " duplicado(s) por código de factura";
            }

            if (count($duplicados['por_combinacion_campos']) > 0) {
                $errores[] = "- " . count($duplicados['por_combinacion_campos']) . " duplicado(s) por combinación de campos";
            }

            if (count($duplicados['filas_exactas']) > 0) {
                $errores[] = "- " . count($duplicados['filas_exactas']) . " fila(s) exactamente duplicada(s)";
            }
        }

        return [
            'errores' => $errores,
            'duplicados' => $duplicados,
            'total_duplicados' => $totalDuplicados
        ];
    }
}
