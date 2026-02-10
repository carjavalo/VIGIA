<?php

namespace App\Http\Controllers;

use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use App\Models\User;
use App\Models\Insumo;
use App\Models\Vehiculo;
use App\Models\EncabezadoFactura;
use App\Models\UserLogin;
use App\Models\ActivityLog;
use App\Models\CentroCosto;

class DashboardController extends Controller
{
    /**
     * Muestra el panel de control con estadísticas y datos relevantes.
     */
    public function index()
    {
        $user = Auth::user();
        $roleName = $user->role->nombre ?? null;

        // Redirigir usuarios Proveedor directamente a la gestión de documentos
        if ($roleName === 'Proveedor') {
            return redirect()->route('admin.documentos.index')
                ->with('info', 'Bienvenido al módulo de gestión de documentos.');
        }

        // --- Datos Comunes o para Admin/Operador ---
        $totalVehiculos = 0;
        $totalInsumos = 0;
        $totalFacturasMes = 0;
        $montoTotalMes = 0;
        $totalCentrosCostos = 0;
        $ultimasFacturas = collect(); // Inicializar como colección vacía
        $ultimasActividades = collect();
        $mesesLabel = [];
        $montosFacturacion = [];

        // Solo calcular datos generales si es Admin u Operador
        if (in_array($roleName, ['Administrador', 'Operador'])) {
            $fechaInicioMes = Carbon::now()->startOfMonth();

            // Contadores básicos usando InfoBox
            $totalVehiculos = Vehiculo::count();
            $totalInsumos = Insumo::where('estado', 'Activo')->count();
            $totalFacturasMes = EncabezadoFactura::whereDate('fecha', '>=', $fechaInicioMes)->count();
            $totalCentrosCostos = CentroCosto::count();
            
            // Últimas 5 facturas generales
            $ultimasFacturas = EncabezadoFactura::orderBy('fecha', 'desc')
                                ->take(5)
                                ->get();
            
            // Últimas 10 actividades del sistema
            $ultimasActividades = ActivityLog::orderBy('action_time', 'desc')
                                    ->take(10)
                                    ->with('user') // Cargar relación de usuario
                                    ->get();
            
            // Datos para el gráfico de facturación mensual (último año)
            $fechaInicioGrafico = Carbon::now()->subMonths(11)->startOfMonth();
            for ($i = 0; $i < 12; $i++) {
                $fecha = $fechaInicioGrafico->copy()->addMonths($i);
                $mesesLabel[] = ucfirst($fecha->locale('es')->monthName) . ' ' . $fecha->year; // Mes y Año
                $montoMes = EncabezadoFactura::whereYear('fecha', $fecha->year)
                            ->whereMonth('fecha', $fecha->month)
                            ->sum('total_pagar');
                $montosFacturacion[] = $montoMes;
            }
        }

        // --- Datos Específicos para Proveedor ---
        if ($roleName === 'Proveedor') {
             $fechaInicioMes = Carbon::now()->startOfMonth();
             
             // Facturas del proveedor este mes
            $totalFacturasMes = EncabezadoFactura::where('proveedor_name', $user->name)
                                ->whereDate('fecha', '>=', $fechaInicioMes)
                                ->count();
            // Monto total facturado por el proveedor este mes
            $montoTotalMes = EncabezadoFactura::where('proveedor_name', $user->name)
                                ->whereDate('fecha', '>=', $fechaInicioMes)
                                ->sum('total_pagar');
                                
            // Últimas 5 facturas del proveedor
            $ultimasFacturas = EncabezadoFactura::where('proveedor_name', $user->name)
                                ->orderBy('fecha', 'desc')
                                ->take(5)
                                ->get();
        }

        // Pasar todos los datos a la vista (algunos estarán vacíos o 0 si no es el rol adecuado)
        return view('dashboard', compact(
            'roleName', // Pasar el nombre del rol a la vista
            'totalVehiculos',
            'totalInsumos',
            'totalFacturasMes',
            'montoTotalMes',
            'totalCentrosCostos',
            'ultimasFacturas',
            'ultimasActividades',
            'mesesLabel',
            'montosFacturacion'
        ));
    }
} 