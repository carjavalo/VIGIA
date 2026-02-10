<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\EncabezadoFactura;
use App\Models\DetalleFactura;
use App\Models\Vehiculo;
use App\Helpers\ColombianDateHelper;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Storage;

class ConsultaFacturaController extends Controller
{
    /**
     * Verificar que el usuario tenga rol válido para gestionar facturas
     */
    private function checkValidRole()
    {
        if (!Auth::check() || !Auth::user()->role || 
            !in_array(Auth::user()->role->nombre, ['Administrador', 'Operador'])) {
            abort(403, 'No tiene permisos para acceder a esta sección.');
        }
    }
    
    /**
     * Mostrar la vista de consultas de facturas
     */
    public function index(Request $request)
    {
        // Verificar permiso
        $this->checkValidRole();
        
        $query = DetalleFactura::with(['encabezado', 'insumo', 'vehiculo']);
        
        // Filtrar por insumos
        if ($request->filled('insumo')) {
            $query->whereHas('insumo', function ($q) use ($request) {
                $q->where('nombre', 'LIKE', '%' . $request->insumo . '%');
            });
        }
        
        // Filtrar por placa de vehículo
        if ($request->filled('placa_vehiculo')) {
            $query->whereHas('vehiculo', function ($q) use ($request) {
                $q->where('placa', 'LIKE', '%' . $request->placa_vehiculo . '%');
            });
        }
        
        // Filtrar por proveedor
        if ($request->filled('proveedor')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->where('proveedor_name', 'LIKE', '%' . $request->proveedor . '%');
            });
        }
        
        // Filtrar por código de factura
        if ($request->filled('codigo_factura')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->where('codigo_factura', 'LIKE', '%' . $request->codigo_factura . '%');
            });
        }
        
        // Filtrar por recibido por
        if ($request->filled('recibido_por')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->where('recibio_cliente', 'LIKE', '%' . $request->recibido_por . '%');
            });
        }
        
        // Filtrar por fecha desde
        if ($request->filled('fecha_desde')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->whereDate('fecha', '>=', $request->fecha_desde);
            });
        }
        
        // Filtrar por fecha hasta
        if ($request->filled('fecha_hasta')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->whereDate('fecha', '<=', $request->fecha_hasta);
            });
        }
        
        // Ordenar por fecha descendente por defecto
        $detallesFacturas = $query->orderBy('created_at', 'desc')->get();
        
        // Calcular total general de los detalles filtrados
        $totalGeneral = $detallesFacturas->sum(function ($detalle) {
            return $detalle->subtotal; // Usamos el accesor que hemos creado
        });
        
        return view('admin.consultas.index', compact('detallesFacturas', 'totalGeneral'));
    }
    
    /**
     * Mostrar la vista del dashboard de insumos por vehículo
     */
    public function dashboard(Request $request)
    {
        // Verificar permiso
        $this->checkValidRole();
        
        // Base query
        $query = DetalleFactura::with(['encabezado', 'insumo', 'vehiculo']);
        
        // Filtrar por fecha inicio
        if ($request->filled('fecha_inicio')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->whereDate('fecha', '>=', $request->fecha_inicio);
            });
        }
        
        // Filtrar por fecha fin
        if ($request->filled('fecha_fin')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->whereDate('fecha', '<=', $request->fecha_fin);
            });
        }
        
        // Filtrar por placa de vehículo
        if ($request->filled('placa_vehiculo')) {
            $query->where('placa_vehiculo', $request->placa_vehiculo);
        }
        
        // Obtener los datos
        $detalles = $query->get();
        
        // Obtener lista de placas de vehículos para el filtro
        $placasVehiculos = Vehiculo::orderBy('placa')->pluck('placa');
        
        // Calcular inversión por tipo de insumo
        $inversionPorTipo = $detalles
            ->groupBy(function ($detalle) {
                return $detalle->insumo ? $detalle->insumo->tipo_insumo : 'OTRO';
            })
            ->map(function ($grupo) {
                return $grupo->sum('total_parcial');
            })
            ->sortDesc();
        
        // Colores para cada tipo de insumo
        $coloresTipoInsumo = [
            'CONSUMO' => 'primary',
            'MANO DE OBRA' => 'success',
            'REPUESTO' => 'warning',
            'LUBRICANTE' => 'info',
            'COMBUSTIBLE' => 'danger',
            'OTRO' => 'secondary'
        ];
        
        // Obtener detalles agrupados por vehículo e insumo
        $detallesPorVehiculo = DB::table('deta_factura')
            ->join('insumos', 'deta_factura.cod_insumo', '=', 'insumos.codigo')
            ->join('encabezado_factura', 'deta_factura.cod_factura', '=', 'encabezado_factura.codigo_factura')
            ->select(
                'deta_factura.placa_vehiculo',
                'insumos.tipo_insumo',
                'insumos.nombre as insumo_nombre',
                DB::raw('GROUP_CONCAT(DISTINCT deta_factura.cod_factura SEPARATOR ", ") as facturas'),
                DB::raw('SUM(deta_factura.cantidad) as cantidad_total'),
                DB::raw('AVG(deta_factura.valor_unit) as precio_promedio'),
                DB::raw('SUM(deta_factura.total_parcial) as total'),
                DB::raw('SUM(deta_factura.iva) as iva_total'),
                DB::raw('MAX(encabezado_factura.fecha) as ultima_compra')
            )
            ->groupBy('deta_factura.placa_vehiculo', 'insumos.tipo_insumo', 'insumos.nombre');
        
        // Aplicar filtros a la consulta agrupada
        if ($request->filled('fecha_inicio')) {
            $detallesPorVehiculo->whereDate('encabezado_factura.fecha', '>=', $request->fecha_inicio);
        }
        
        if ($request->filled('fecha_fin')) {
            $detallesPorVehiculo->whereDate('encabezado_factura.fecha', '<=', $request->fecha_fin);
        }
        
        if ($request->filled('placa_vehiculo')) {
            $detallesPorVehiculo->where('deta_factura.placa_vehiculo', $request->placa_vehiculo);
        }
        
        // Obtener los resultados
        $detallesPorVehiculo = $detallesPorVehiculo->orderBy('deta_factura.placa_vehiculo')->get();
        
        // Calcular totales
        $totalVehiculos = $detallesPorVehiculo->pluck('placa_vehiculo')->unique()->count();
        $totalInsumos = $detallesPorVehiculo->count();
        $inversionTotal = $inversionPorTipo->sum();
        
        // Registrar actividad
        if (Auth::check()) {
            \App\Models\ActivityLog::log(
                Auth::id(),
                'view',
                'dashboard-consultas',
                null,
                "Usuario " . Auth::user()->name . " consultó el dashboard de insumos por vehículo"
            );
        }
        
        return view('admin.consultas.dashboard', compact(
            'placasVehiculos',
            'inversionPorTipo',
            'coloresTipoInsumo',
            'detallesPorVehiculo',
            'totalVehiculos',
            'totalInsumos',
            'inversionTotal'
        ));
    }
    
    /**
     * Exportar resultados del dashboard a Excel/CSV
     */
    public function exportarDashboard(Request $request)
    {
        // Verificar permiso
        $this->checkValidRole();
        
        // Base query
        $query = DetalleFactura::with(['encabezado', 'insumo', 'vehiculo']);
        
        // Filtrar por fecha inicio
        if ($request->filled('fecha_inicio')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->whereDate('fecha', '>=', $request->fecha_inicio);
            });
        }
        
        // Filtrar por fecha fin
        if ($request->filled('fecha_fin')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->whereDate('fecha', '<=', $request->fecha_fin);
            });
        }
        
        // Filtrar por placa de vehículo
        if ($request->filled('placa_vehiculo')) {
            $query->where('placa_vehiculo', $request->placa_vehiculo);
        }
        
        // Obtener detalles agrupados por vehículo e insumo
        $detallesPorVehiculo = DB::table('deta_factura')
            ->join('insumos', 'deta_factura.cod_insumo', '=', 'insumos.codigo')
            ->join('encabezado_factura', 'deta_factura.cod_factura', '=', 'encabezado_factura.codigo_factura')
            ->select(
                'deta_factura.placa_vehiculo',
                'insumos.tipo_insumo',
                'insumos.nombre as insumo_nombre',
                DB::raw('GROUP_CONCAT(DISTINCT deta_factura.cod_factura SEPARATOR ", ") as facturas'),
                DB::raw('SUM(deta_factura.cantidad) as cantidad_total'),
                DB::raw('AVG(deta_factura.valor_unit) as precio_promedio'),
                DB::raw('SUM(deta_factura.total_parcial) as total'),
                DB::raw('SUM(deta_factura.iva) as iva_total'),
                DB::raw('MAX(encabezado_factura.fecha) as ultima_compra')
            )
            ->groupBy('deta_factura.placa_vehiculo', 'insumos.tipo_insumo', 'insumos.nombre');
        
        // Aplicar filtros a la consulta agrupada
        if ($request->filled('fecha_inicio')) {
            $detallesPorVehiculo->whereDate('encabezado_factura.fecha', '>=', $request->fecha_inicio);
        }
        
        if ($request->filled('fecha_fin')) {
            $detallesPorVehiculo->whereDate('encabezado_factura.fecha', '<=', $request->fecha_fin);
        }
        
        if ($request->filled('placa_vehiculo')) {
            $detallesPorVehiculo->where('deta_factura.placa_vehiculo', $request->placa_vehiculo);
        }
        
        // Obtener los resultados
        $detallesPorVehiculo = $detallesPorVehiculo->orderBy('deta_factura.placa_vehiculo')->get();
        
        // Calcular inversión por tipo de insumo
        $detalles = $query->get();
        $inversionPorTipo = $detalles
            ->groupBy(function ($detalle) {
                return $detalle->insumo ? $detalle->insumo->tipo_insumo : 'OTRO';
            })
            ->map(function ($grupo) {
                return $grupo->sum('total_parcial');
            })
            ->sortDesc();
        
        $inversionTotal = $inversionPorTipo->sum();
        
        // Crear archivo CSV
        $filename = 'dashboard_insumos_vehiculos_' . date('Ymd_His') . '.csv';
        $filePath = storage_path('app/public/' . $filename);
        
        $handle = fopen($filePath, 'w');
        
        // Agregar BOM UTF-8 para Excel
        fprintf($handle, chr(0xEF).chr(0xBB).chr(0xBF));
        
        // Sección de resumen
        fputcsv($handle, ['DASHBOARD DE INSUMOS POR VEHÍCULO']);
        fputcsv($handle, []);
        
        // Filtros aplicados
        $fechaInicio = $request->fecha_inicio ? $request->fecha_inicio : 'Todos';
        $fechaFin = $request->fecha_fin ? $request->fecha_fin : 'Todos';
        $placaVehiculo = $request->placa_vehiculo ? $request->placa_vehiculo : 'Todos';
        
        fputcsv($handle, ['Filtros aplicados:']);
        fputcsv($handle, ['Fecha Inicio:', $fechaInicio, 'Fecha Fin:', $fechaFin, 'Placa Vehículo:', $placaVehiculo]);
        fputcsv($handle, []);
        
        // Resumen por tipo de insumo
        fputcsv($handle, ['RESUMEN POR TIPO DE INSUMO']);
        fputcsv($handle, ['Tipo de Insumo', 'Total ($)', 'Porcentaje']);
        
        foreach ($inversionPorTipo as $tipo => $monto) {
            fputcsv($handle, [
                $tipo,
                ColombianDateHelper::formatNumber($monto, 2),
                ColombianDateHelper::formatPercentage(($monto / $inversionTotal) * 100, 2)
            ]);
        }

        fputcsv($handle, ['TOTAL', ColombianDateHelper::formatNumber($inversionTotal, 2), '100%']);
        fputcsv($handle, []);
        
        // Detalles por vehículo e insumo
        fputcsv($handle, ['DETALLES POR VEHÍCULO E INSUMO']);
        fputcsv($handle, [
            'Placa Vehículo',
            'Tipo Insumo',
            'Insumo',
            'Facturas',
            'Cantidad Total',
            'Precio Promedio',
            'Total',
            'IVA',
            'Última Compra'
        ]);
        
        foreach ($detallesPorVehiculo as $detalle) {
            fputcsv($handle, [
                $detalle->placa_vehiculo,
                $detalle->tipo_insumo,
                $detalle->insumo_nombre,
                $detalle->facturas,
                ColombianDateHelper::formatNumber($detalle->cantidad_total, 2),
                ColombianDateHelper::formatNumber($detalle->precio_promedio, 2),
                ColombianDateHelper::formatNumber($detalle->total, 2),
                ColombianDateHelper::formatNumber($detalle->iva_total, 2),
                $detalle->ultima_compra
            ]);
        }
        
        fclose($handle);
        
        // Registrar actividad
        if (Auth::check()) {
            \App\Models\ActivityLog::log(
                Auth::id(),
                'export',
                'dashboard-consultas',
                null,
                "Usuario " . Auth::user()->name . " exportó a CSV los datos del dashboard de insumos por vehículo"
            );
        }
        
        return response()->download($filePath, $filename, [
            'Content-Type' => 'text/csv',
        ])->deleteFileAfterSend(true);
    }
    
    /**
     * Exportar resultados a CSV
     */
    public function exportCSV(Request $request)
    {
        // Verificar permiso
        $this->checkValidRole();
        
        $query = DetalleFactura::with(['encabezado', 'insumo', 'vehiculo']);
        
        // Filtrar por insumos
        if ($request->filled('insumo')) {
            $query->whereHas('insumo', function ($q) use ($request) {
                $q->where('nombre', 'LIKE', '%' . $request->insumo . '%');
            });
        }
        
        // Filtrar por placa de vehículo
        if ($request->filled('placa_vehiculo')) {
            $query->whereHas('vehiculo', function ($q) use ($request) {
                $q->where('placa', 'LIKE', '%' . $request->placa_vehiculo . '%');
            });
        }
        
        // Filtrar por proveedor
        if ($request->filled('proveedor')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->where('proveedor_name', 'LIKE', '%' . $request->proveedor . '%');
            });
        }
        
        // Filtrar por código de factura
        if ($request->filled('codigo_factura')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->where('codigo_factura', 'LIKE', '%' . $request->codigo_factura . '%');
            });
        }
        
        // Filtrar por recibido por
        if ($request->filled('recibido_por')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->where('recibio_cliente', 'LIKE', '%' . $request->recibido_por . '%');
            });
        }
        
        // Filtrar por fecha desde
        if ($request->filled('fecha_desde')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->whereDate('fecha', '>=', $request->fecha_desde);
            });
        }
        
        // Filtrar por fecha hasta
        if ($request->filled('fecha_hasta')) {
            $query->whereHas('encabezado', function ($q) use ($request) {
                $q->whereDate('fecha', '<=', $request->fecha_hasta);
            });
        }
        
        $detallesFacturas = $query->orderBy('created_at', 'desc')->get();
        
        // Calcular total general
        $totalGeneral = $detallesFacturas->sum(function ($detalle) {
            return $detalle->subtotal;
        });
        
        // Crear archivo CSV
        $filename = 'consulta_detalles_facturas_' . date('Ymd_His') . '.csv';
        $filePath = storage_path('app/public/' . $filename);
        
        $handle = fopen($filePath, 'w');
        
        // Escribir encabezados
        fputcsv($handle, [
            'Código Factura',
            'Proveedor',
            'Fecha',
            'Insumo',
            'Placa Vehículo',
            'Cantidad',
            'Precio',
            'Subtotal'
        ]);
        
        // Escribir datos
        foreach ($detallesFacturas as $detalle) {
            fputcsv($handle, [
                $detalle->encabezado->codigo_factura ?? 'N/A',
                $detalle->encabezado->proveedor_name ?? 'N/A',
                $detalle->encabezado->fecha ? $detalle->encabezado->fecha->format('d/m/Y') : 'N/A',
                $detalle->insumo->nombre ?? 'N/A',
                $detalle->vehiculo->placa ?? 'N/A',
                $detalle->cantidad,
                ColombianDateHelper::formatNumber($detalle->precio, 2),
                ColombianDateHelper::formatNumber($detalle->subtotal, 2)
            ]);
        }
        
        // Escribir fila de totales
        fputcsv($handle, [
            '',
            '',
            '',
            '',
            '',
            '',
            'TOTAL GENERAL:',
            ColombianDateHelper::formatNumber($totalGeneral, 2)
        ]);
        
        fclose($handle);
        
        // Registrar explícitamente la actividad en caso de que el middleware no lo haga
        if (Auth::check()) {
            \App\Models\ActivityLog::log(
                Auth::id(),
                'export',
                'consultas',
                null,
                "Usuario " . Auth::user()->name . " exportó a CSV los resultados de la consulta de facturas"
            );
        }
        
        return response()->download($filePath, $filename, [
            'Content-Type' => 'text/csv',
        ])->deleteFileAfterSend(true);
    }
}
