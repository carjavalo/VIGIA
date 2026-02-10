<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Insumo;
use App\Models\ActivityLog;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Illuminate\Support\Facades\Auth;

class InsumoController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $insumos = Insumo::all();
        return view('admin.insumos.index', compact('insumos'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return view('admin.insumos.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'codigo' => 'required|string|max:50|unique:insumos',
            'nombre' => 'required|string|max:100',
            'tipo_insumo' => 'required|string|max:50',
            'descripcion' => 'nullable|string',
            'marca' => 'nullable|string|max:50',
            'costo_unitario' => 'required|numeric|min:0',
            'estado' => 'required|in:Activo,Inactivo',
        ]);

        $insumo = Insumo::create($request->all());

        // Registrar la actividad
        ActivityLog::log(
            Auth::id(),
            'create',
            'insumos',
            $insumo->id,
            'Creación de insumo: ' . $insumo->nombre . ' (Código: ' . $insumo->codigo . ')'
        );

        return redirect()->route('admin.insumos.index')
            ->with('success', 'Insumo creado exitosamente');
    }

    /**
     * Display the specified resource.
     */
    public function show(Insumo $insumo)
    {
        return view('admin.insumos.show', compact('insumo'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Insumo $insumo)
    {
        return view('admin.insumos.edit', compact('insumo'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Insumo $insumo)
    {
        $request->validate([
            'codigo' => ['required', 'string', 'max:50', Rule::unique('insumos')->ignore($insumo)],
            'nombre' => 'required|string|max:100',
            'tipo_insumo' => 'required|string|max:50',
            'descripcion' => 'nullable|string',
            'marca' => 'nullable|string|max:50',
            'costo_unitario' => 'required|numeric|min:0',
            'estado' => 'required|in:Activo,Inactivo',
        ]);

        $insumo->update($request->all());

        // Registrar la actividad
        ActivityLog::log(
            Auth::id(),
            'update',
            'insumos',
            $insumo->id,
            'Actualización de insumo: ' . $insumo->nombre . ' (Código: ' . $insumo->codigo . ')'
        );

        return redirect()->route('admin.insumos.index')
            ->with('success', 'Insumo actualizado exitosamente');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Insumo $insumo)
    {
        // Verificar permisos de eliminación específicos para el rol del usuario
        $this->checkDeletePermission();

        // Verificar si el insumo está siendo utilizado en alguna factura
        $detallesCount = $insumo->detallesFactura()->count();
        
        if ($detallesCount > 0) {
            // Obtener algunos detalles para mostrar información más específica
            $facturas = $insumo->detallesFactura()
                ->with('encabezado')
                ->take(3)
                ->get()
                ->map(function($detalle) {
                    return $detalle->encabezado ? $detalle->encabezado->codigo_factura : 'desconocida';
                })
                ->implode(', ');
                
            if ($detallesCount > 3) {
                $facturas .= ' y otras ' . ($detallesCount - 3) . ' más';
            }
            
            $mensaje = "No se puede eliminar el insumo '{$insumo->nombre}' porque está siendo utilizado en ";
            $mensaje .= $detallesCount == 1 ? 'la factura ' : 'las facturas ';
            $mensaje .= $facturas . ". ";
            $mensaje .= "Por favor, elimine primero los detalles de factura asociados o cambie los insumos por otros alternativos.";
            
            return redirect()->route('admin.insumos.index')
                ->with('error', $mensaje);
        }
        
        try {
            // Guardar información del insumo antes de eliminarlo para el registro
            $insumoInfo = $insumo->nombre . ' (Código: ' . $insumo->codigo . ')';
            $insumoId = $insumo->id;
            
            $insumo->delete();

            // Registrar la actividad
            ActivityLog::log(
                Auth::id(),
                'delete',
                'insumos',
                $insumoId,
                'Eliminación de insumo: ' . $insumoInfo
            );

            return redirect()->route('admin.insumos.index')
                ->with('success', "¡El insumo '{$insumo->nombre}' ha sido eliminado exitosamente!");
                
        } catch (\Exception $e) {
            // Capturar cualquier otro error que pueda ocurrir
            return redirect()->route('admin.insumos.index')
                ->with('error', "No se pudo eliminar el insumo '{$insumo->nombre}'. " . 
                          'Verifique que no esté relacionado con otras entidades del sistema.');
        }
    }

    // Método específico para verificar permisos de eliminación
    private function checkDeletePermission()
    {
        $user = Auth::user();

        if (!$user || !$user->role) {
            abort(403, 'No tiene permisos para realizar esta acción.');
        }

        // Los usuarios Proveedor no pueden acceder a insumos (ya validado por middleware)
        if ($user->role->nombre === 'Proveedor') {
            abort(403, 'No tiene permisos para realizar esta acción.');
        }

        // Los usuarios Operador no pueden eliminar insumos
        if ($user->role->nombre === 'Operador') {
            abort(403, 'Los usuarios Operador no tienen permisos para eliminar insumos.');
        }
    }
}
