<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\DetalleFactura;
use App\Models\Insumo;
use App\Models\Vehiculo;
use App\Helpers\ColombianDateHelper;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class VistaDetalladaController extends Controller
{
    /**
     * Verificar que el usuario tenga rol válido para acceder a esta vista
     */
    private function checkValidRole()
    {
        if (!Auth::check() || !Auth::user()->role || 
            !Auth::user()->role->nombre === 'Administrador') {
            abort(403, 'No tiene permisos para acceder a esta sección.');
        }
    }
    
    /**
     * Procesar los datos de la consulta
     */
    private function procesarDatos(Request $request)
    {
        $query = DetalleFactura::with(['encabezado', 'insumo', 'vehiculo']);
        
        // Filtrar por fecha desde
        if ($request->filled('fecha_inicio')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->whereDate('fecha', '>=', $request->fecha_inicio);
            });
        }
        
        // Filtrar por fecha hasta
        if ($request->filled('fecha_fin')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->whereDate('fecha', '<=', $request->fecha_fin);
            });
        }
        
        // Filtrar por tipo de insumo
        if ($request->filled('tipo_insumo')) {
            $query->whereHas('insumo', function ($q) use ($request) {
                $q->where('tipo_insumo', $request->tipo_insumo);
            });
        }
        
        $detalles = $query->get();
        
        // Datos para la gráfica de inversión por vehículo
        $inversionPorVehiculo = $detalles
            ->groupBy('placa_vehiculo')
            ->map(function ($grupo) {
                return [
                    'total' => $grupo->sum('total_parcial'),
                    'placaVehiculo' => $grupo->first()->placa_vehiculo,
                    'vehiculoInfo' => $grupo->first()->vehiculo
                ];
            })
            ->sortByDesc('total')
            ->values();
        
        // Transformar datos para la gráfica
        $vehiculos = $inversionPorVehiculo->pluck('placaVehiculo')->toArray();
        $inversiones = $inversionPorVehiculo->pluck('total')->toArray();
        
        // Total general de inversión
        $totalInversion = $detalles->sum('total_parcial');

        // Calcular totales por tipo de combustible solo si el filtro está en COMBUSTIBLE
        $totalInversionDiesel = 0;
        $totalInversionPlus = 0;
        $mostrarDesgloseCombutible = ($request->tipo_insumo === 'COMBUSTIBLE');

        if ($mostrarDesgloseCombutible) {
            // Calcular totales por tipo de combustible
            // Nota: Los detalles ya están filtrados por tipo_insumo = 'COMBUSTIBLE' en la consulta principal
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
        }

        // Lista de tipos de insumos para el filtro
        $tiposInsumo = ['CONSUMO', 'MANO DE OBRA', 'REPUESTO', 'LUBRICANTE', 'COMBUSTIBLE'];
        
        return [
            'vehiculos' => $vehiculos,
            'inversiones' => $inversiones,
            'totalInversion' => $totalInversion,
            'totalInversionDiesel' => $totalInversionDiesel,
            'totalInversionPlus' => $totalInversionPlus,
            'mostrarDesgloseCombutible' => $mostrarDesgloseCombutible,
            'inversionPorVehiculo' => $inversionPorVehiculo,
            'tiposInsumo' => $tiposInsumo,
            'filtros' => [
                'fecha_inicio' => $request->fecha_inicio,
                'fecha_fin' => $request->fecha_fin,
                'tipo_insumo' => $request->tipo_insumo
            ]
        ];
    }
    
    /**
     * Mostrar la vista detallada con gráficos
     */
    public function index(Request $request)
    {
        // Verificar permiso
        $this->checkValidRole();



        $datos = $this->procesarDatos($request);

        return view('admin.vista-detallada.index', $datos);
    }

    
    /**
     * Vista para imprimir el informe
     */
    public function vistaImprimir(Request $request)
    {
        // Verificar permiso
        $this->checkValidRole();
        
        $datos = $this->procesarDatos($request);
        
        // Registrar explícitamente la actividad en caso de que el middleware no lo haga
        if (Auth::check()) {
            \App\Models\ActivityLog::log(
                Auth::id(),
                'print',
                'vista-detallada',
                null,
                "Usuario " . Auth::user()->name . " generó un informe imprimible de la vista detallada"
            );
        }
        
        return view('admin.vista-detallada.imprimir', $datos);
    }

    /**
     * Obtener los detalles de inversión para un vehículo específico
     */
    public function detallesInversion(Request $request)
    {
        // Verificar permiso
        $this->checkValidRole();
        
        $placa = $request->placa;
        
        // Log para depuración
        \Illuminate\Support\Facades\Log::debug('Detalles de inversión solicitados', [
            'placa' => $placa,
            'fecha_inicio' => $request->fecha_inicio,
            'fecha_fin' => $request->fecha_fin,
            'tipo_insumo' => $request->tipo_insumo
        ]);
        
        // Verificar que se ha proporcionado una placa
        if (!$placa) {
            return response()->json([
                'error' => 'No se ha proporcionado una placa de vehículo válida',
                'detalles' => [],
                'totalItems' => 0,
                'totalInversion' => 0
            ], 400);
        }
        
        $query = DetalleFactura::with(['encabezado', 'insumo'])
            ->where('placa_vehiculo', $placa);
        
        // Filtrar por fecha desde
        if ($request->filled('fecha_inicio')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->whereDate('fecha', '>=', $request->fecha_inicio);
            });
        }
        
        // Filtrar por fecha hasta
        if ($request->filled('fecha_fin')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->whereDate('fecha', '<=', $request->fecha_fin);
            });
        }
        
        // Filtrar por tipo de insumo
        if ($request->filled('tipo_insumo')) {
            $query->whereHas('insumo', function ($q) use ($request) {
                $q->where('tipo_insumo', $request->tipo_insumo);
            });
        }
        
        $detalles = $query->get();
        
        // Preparar los detalles para la respuesta JSON
        $detallesProcesados = $detalles->map(function ($detalle) {
            $encabezado = $detalle->encabezado;
            $insumo = $detalle->insumo;
            
            return [
                'cod_factura' => $detalle->cod_factura,
                'fecha' => $encabezado ? $encabezado->fecha : null,
                'insumo' => [
                    'nombre' => $insumo ? $insumo->nombre : 'No disponible',
                    'tipo_insumo' => $insumo ? $insumo->tipo_insumo : 'No definido',
                ],
                'cantidad' => $detalle->cantidad,
                'valor_unit' => $detalle->valor_unit,
                'iva' => $detalle->iva,
                'total_parcial' => $detalle->total_parcial
            ];
        });
        
        $totalInversion = $detalles->sum('total_parcial');
        
        return response()->json([
            'detalles' => $detallesProcesados,
            'totalItems' => $detalles->count(),
            'totalInversion' => $totalInversion
        ]);
    }

    /**
     * Exportar los detalles de inversión por vehículo a un archivo Excel/CSV
     */
    public function exportarExcel(Request $request)
    {
        // Verificar permiso
        $this->checkValidRole();
        
        // Registrar la actividad
        if (Auth::check()) {
            \App\Models\ActivityLog::log(
                Auth::id(),
                'export',
                'vista-detallada',
                null,
                "Usuario " . Auth::user()->name . " exportó a CSV los detalles de inversión por vehículo"
            );
        }
        
        // Obtener los datos de la consulta
        $query = DetalleFactura::with(['encabezado', 'insumo', 'vehiculo']);
        
        // Filtrar por fecha desde
        if ($request->filled('fecha_inicio')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->whereDate('fecha', '>=', $request->fecha_inicio);
            });
        }
        
        // Filtrar por fecha hasta
        if ($request->filled('fecha_fin')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->whereDate('fecha', '<=', $request->fecha_fin);
            });
        }
        
        // Filtrar por tipo de insumo
        if ($request->filled('tipo_insumo')) {
            $query->whereHas('insumo', function ($q) use ($request) {
                $q->where('tipo_insumo', $request->tipo_insumo);
            });
        }
        
        $detalles = $query->get();
        
        // Agrupar por vehículo
        $inversionPorVehiculo = $detalles
            ->groupBy('placa_vehiculo')
            ->map(function ($grupo) {
                return [
                    'total' => $grupo->sum('total_parcial'),
                    'placaVehiculo' => $grupo->first()->placa_vehiculo,
                    'vehiculoInfo' => $grupo->first()->vehiculo,
                    'detalles' => $grupo->map(function ($detalle) {
                        $encabezado = $detalle->encabezado;
                        $insumo = $detalle->insumo;
                        
                        return [
                            'cod_factura' => $detalle->cod_factura,
                            'fecha' => $encabezado ? $encabezado->fecha : null,
                            'insumo_nombre' => $insumo ? $insumo->nombre : 'No disponible',
                            'insumo_tipo' => $insumo ? $insumo->tipo_insumo : 'No definido',
                            'cantidad' => $detalle->cantidad,
                            'valor_unit' => $detalle->valor_unit,
                            'iva' => $detalle->iva,
                            'total_parcial' => $detalle->total_parcial
                        ];
                    })->all()
                ];
            })
            ->sortByDesc('total')
            ->values()
            ->all();
        
        // Configurar la respuesta HTTP para forzar la descarga como archivo CSV
        $filename = 'Detalles_Inversion_Vehiculos_' . date('Y-m-d') . '.csv';
        $headers = [
            'Content-Type' => 'text/csv; charset=UTF-8',
            'Content-Disposition' => 'attachment; filename="' . $filename . '"',
        ];
        
        // Crear el archivo CSV
        $callback = function() use ($inversionPorVehiculo, $request) {
            $file = fopen('php://output', 'w');
            // Encabezado UTF-8 BOM para Excel
            fprintf($file, chr(0xEF).chr(0xBB).chr(0xBF));
            
            // === Sección de Resumen ===
            // Título
            fputcsv($file, ['RESUMEN DE INVERSIÓN POR VEHÍCULO']);
            fputcsv($file, []);
            
            // Filtros aplicados
            $fechaInicio = $request->fecha_inicio ? $request->fecha_inicio : 'N/A';
            $fechaFin = $request->fecha_fin ? $request->fecha_fin : 'N/A';
            $tipoInsumo = $request->tipo_insumo ? $request->tipo_insumo : 'Todos';
            
            fputcsv($file, ['Filtros aplicados:']);
            fputcsv($file, ['Fecha Inicio:', $fechaInicio, 'Fecha Fin:', $fechaFin, 'Tipo de Insumo:', $tipoInsumo]);
            fputcsv($file, []);
            
            // Encabezados de la tabla de resumen
            fputcsv($file, ['Placa', 'Vehículo', 'Total Inversión', '% del Total']);
            
            // Calcular el total de inversión
            $totalInversion = array_reduce($inversionPorVehiculo, function($carry, $item) {
                return $carry + $item['total'];
            }, 0);
            
            // Datos de los vehículos
            foreach ($inversionPorVehiculo as $inversion) {
                $vehiculoInfo = $inversion['vehiculoInfo'] ? 
                    $inversion['vehiculoInfo']->modelo . ' ' . $inversion['vehiculoInfo']->marca : 
                    'No disponible';
                
                $porcentaje = $totalInversion > 0 ?
                    ColombianDateHelper::formatPercentage(($inversion['total'] / $totalInversion) * 100, 2) :
                    '0,00%';

                fputcsv($file, [
                    $inversion['placaVehiculo'],
                    $vehiculoInfo,
                    ColombianDateHelper::formatNumber($inversion['total'], 2),
                    $porcentaje
                ]);
            }
            
            // Total general
            fputcsv($file, ['', 'TOTAL', ColombianDateHelper::formatNumber($totalInversion, 2), '100,00%']);
            
            // Separador entre secciones
            fputcsv($file, []);
            fputcsv($file, []);
            
            // === Sección de Detalles por Vehículo ===
            foreach ($inversionPorVehiculo as $inversion) {
                $placaVehiculo = $inversion['placaVehiculo'];
                $vehiculoInfo = $inversion['vehiculoInfo'] ? 
                    $inversion['vehiculoInfo']->modelo . ' ' . $inversion['vehiculoInfo']->marca : 
                    'No disponible';
                
                // Título del vehículo
                fputcsv($file, ["DETALLES DE INVERSIÓN - $placaVehiculo - $vehiculoInfo"]);
                fputcsv($file, []);
                
                // Encabezados de la tabla de detalles
                fputcsv($file, [
                    'Factura', 'Fecha', 'Insumo', 'Tipo', 'Cantidad', 'Valor Unitario', 'IVA', 'Total'
                ]);
                
                // Datos de los detalles
                $totalInversionVehiculo = 0;
                $totalIvaVehiculo = 0;
                
                foreach ($inversion['detalles'] as $detalle) {
                    fputcsv($file, [
                        $detalle['cod_factura'],
                        $detalle['fecha'],
                        $detalle['insumo_nombre'],
                        $detalle['insumo_tipo'],
                        ColombianDateHelper::formatNumber($detalle['cantidad'], 2),
                        ColombianDateHelper::formatNumber($detalle['valor_unit'], 2),
                        ColombianDateHelper::formatNumber($detalle['iva'], 2),
                        ColombianDateHelper::formatNumber($detalle['total_parcial'], 2)
                    ]);
                    
                    $totalInversionVehiculo += $detalle['total_parcial'];
                    $totalIvaVehiculo += $detalle['iva'];
                }
                
                // Totales por vehículo
                fputcsv($file, ['', '', '', '', '', 'Total IVA:', ColombianDateHelper::formatNumber($totalIvaVehiculo, 2), '']);
                fputcsv($file, ['', '', '', '', '', '', 'TOTAL:', ColombianDateHelper::formatNumber($totalInversionVehiculo, 2)]);
                
                // Separador entre vehículos
                fputcsv($file, []);
                fputcsv($file, []);
            }
            
            fclose($file);
        };
        
        return response()->stream($callback, 200, $headers);
    }
} 