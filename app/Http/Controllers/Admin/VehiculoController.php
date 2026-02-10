<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Vehiculo;
use App\Models\CentroCosto;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\ActivityLog;
use Illuminate\Validation\Rule;

class VehiculoController extends Controller
{
    // Agregar método para verificar permisos generales
    private function checkPermission()
    {
        if (Auth::check() && Auth::user()->role && Auth::user()->role->nombre === 'Proveedor') {
            abort(403, 'No tiene permisos para realizar esta acción.');
        }
    }

    // Método específico para verificar permisos de eliminación
    private function checkDeletePermission()
    {
        $user = Auth::user();

        if (!$user || !$user->role) {
            abort(403, 'No tiene permisos para realizar esta acción.');
        }

        // Los usuarios Proveedor no pueden acceder a vehículos (ya validado en checkPermission)
        if ($user->role->nombre === 'Proveedor') {
            abort(403, 'No tiene permisos para realizar esta acción.');
        }

        // Los usuarios Operador no pueden eliminar vehículos
        if ($user->role->nombre === 'Operador') {
            abort(403, 'Los usuarios Operador no tienen permisos para eliminar vehículos.');
        }
    }
    
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $vehiculos = Vehiculo::with('centroCosto')->latest()->get();
        return view('admin.vehiculos.index', compact('vehiculos'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        $this->checkPermission();
        $centrosCostos = CentroCosto::where('estado', 'Activo')->orderBy('nom_cent_costo')->get();
        return view('admin.vehiculos.create', compact('centrosCostos'));
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $this->checkPermission();
        
        $request->validate([
            'placa' => ['required', 'string', 'max:20', 'unique:vehiculoshuv,placa'],
            'marca' => ['required', 'string', 'max:50'],
            'modelo' => ['required', 'integer', 'min:1900', 'max:' . (date('Y') + 1)],
            'estado' => ['required', 'string', 'max:30'],
            'combustible' => ['required', 'string', 'in:Gasolina,Diesel,UREA - Diesel'],
            'tipo_vehiculo' => ['nullable', 'string', 'max:50'],
            'RTM_Vence' => ['nullable', 'date'],
            'SOAT_Vence' => ['nullable', 'date'],
            'serv_centro_costo' => ['nullable', 'string', 'exists:centros_costos,codigo_cent_costo'],
        ]);

        $vehiculo = Vehiculo::create($request->all());

        // Registrar la actividad
        ActivityLog::log(
            Auth::id(),
            'create',
            'vehiculoshuv',
            $vehiculo->id,
            "Vehículo creado: {$vehiculo->placa} {$vehiculo->marca} {$vehiculo->modelo}"
        );

        return redirect()->route('admin.vehiculos.index')
            ->with('status', 'Vehículo creado exitosamente');
    }

    /**
     * Display the specified resource.
     */
    public function show(Vehiculo $vehiculo)
    {
        $this->checkPermission();
        $vehiculo->load('centroCosto');
        return view('admin.vehiculos.show', compact('vehiculo'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Vehiculo $vehiculo)
    {
        $this->checkPermission();
        $centrosCostos = CentroCosto::where('estado', 'Activo')->orderBy('nom_cent_costo')->get();
        return view('admin.vehiculos.edit', compact('vehiculo', 'centrosCostos'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Vehiculo $vehiculo)
    {
        $this->checkPermission();

        $request->validate([
            'placa' => ['required', 'string', 'max:10', Rule::unique('vehiculoshuv')->ignore($vehiculo)],
            'marca' => 'required|string|max:50',
            'modelo' => 'required|integer|min:1900|max:' . (date('Y') + 1),
            'estado' => 'required|in:Activo,Inactivo,En Mantenimiento',
            'combustible' => 'required|string|in:Gasolina,Diesel,UREA - Diesel',
            'tipo_vehiculo' => 'nullable|string|max:50',
            'RTM_Vence' => 'nullable|date',
            'SOAT_Vence' => 'nullable|date',
            'serv_centro_costo' => 'nullable|string|exists:centros_costos,codigo_cent_costo',
        ]);

        $vehiculo->update($request->all());

        // Registrar la actividad
        ActivityLog::log(
            Auth::id(),
            'update',
            'vehiculoshuv',
            $vehiculo->id,
            'Actualización de vehículo: ' . $vehiculo->marca . ' ' . $vehiculo->modelo . ' (Placa: ' . $vehiculo->placa . ')'
        );

        return redirect()->route('admin.vehiculos.index')
            ->with('status', 'Vehículo actualizado exitosamente');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Vehiculo $vehiculo)
    {
        $this->checkPermission();
        $this->checkDeletePermission(); // Validación específica para eliminación

        try {
            // Guardar información del vehículo antes de eliminarlo para el registro
            $vehiculoInfo = $vehiculo->marca . ' ' . $vehiculo->modelo . ' (Placa: ' . $vehiculo->placa . ')';
            $vehiculoId = $vehiculo->id;

            $vehiculo->delete();

            // Registrar la actividad
            ActivityLog::log(
                Auth::id(),
                'delete',
                'vehiculoshuv',
                $vehiculoId,
                'Eliminación de vehículo: ' . $vehiculoInfo
            );

            return redirect()->route('admin.vehiculos.index')
                ->with('status', 'Vehículo eliminado exitosamente');
        } catch (\Illuminate\Database\QueryException $e) {
            // Capturar error de restricción de clave externa (código 23000)
            if ($e->getCode() == 23000) {
                return redirect()->route('admin.vehiculos.index')
                    ->with('error', true)
                    ->with('error_title', 'El vehículo no puede ser eliminado')
                    ->with('error_message', 'Este vehículo tiene facturas asociadas en el sistema y no puede ser eliminado. Para mantener la integridad de la información, cambie su estado a "Inactivo" en lugar de eliminarlo.');
            }

            // Si es otro tipo de error, re-lanzarlo
            throw $e;
        }
    }

    /**
     * Buscar centros de costos para Select2 AJAX
     *
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function buscarCentrosCostos(Request $request)
    {
        $this->checkPermission();

        $termino = $request->get('q', '');

        // Buscar centros de costos activos que coincidan con el término de búsqueda
        $centrosCostos = CentroCosto::where('estado', 'Activo')
            ->where(function($query) use ($termino) {
                $query->where('codigo_cent_costo', 'LIKE', "%{$termino}%")
                      ->orWhere('nom_cent_costo', 'LIKE', "%{$termino}%");
            })
            ->orderBy('nom_cent_costo')
            ->limit(50) // Limitar resultados para mejor rendimiento
            ->get();

        // Formatear resultados para Select2
        $resultados = $centrosCostos->map(function($centroCosto) {
            return [
                'id' => $centroCosto->codigo_cent_costo,
                'text' => $centroCosto->codigo_cent_costo . ' - ' . $centroCosto->nom_cent_costo
            ];
        });

        return response()->json([
            'results' => $resultados
        ]);
    }
}
