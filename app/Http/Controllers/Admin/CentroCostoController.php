<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\CentroCosto;
use App\Models\ActivityLog;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Illuminate\Support\Facades\Auth;

class CentroCostoController extends Controller
{
    /**
     * Verificar que el usuario tenga rol válido
     */
    private function checkValidRole()
    {
        if (!Auth::check() || !Auth::user()->role || 
            !in_array(Auth::user()->role->nombre, ['Administrador'])) {
            abort(403, 'No tiene permisos para acceder a esta sección.');
        }
    }
    
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $this->checkValidRole();
        
        // Obtener TODOS los centros de costos sin paginación
        $centrosCostos = CentroCosto::all();
        
        return view('admin.centros-costos.index', compact('centrosCostos'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        $this->checkValidRole();
        
        return view('admin.centros-costos.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $this->checkValidRole();
        
        $request->validate([
            'codigo_cent_costo' => 'required|string|max:50|unique:centros_costos',
            'nom_cent_costo' => 'required|string|max:100',
            'estado' => 'required|in:Activo,Inactivo',
        ]);

        $centroCosto = CentroCosto::create($request->all());

        // Registrar la actividad
        ActivityLog::log(
            Auth::id(),
            'create',
            'centros_costos',
            $centroCosto->id,
            'Creación de centro de costo: ' . $centroCosto->nom_cent_costo . ' (Código: ' . $centroCosto->codigo_cent_costo . ')'
        );

        return redirect()->route('admin.centros-costos.index')
            ->with('success', 'Centro de costo creado exitosamente');
    }

    /**
     * Display the specified resource.
     */
    public function show(CentroCosto $centrosCosto)
    {
        $this->checkValidRole();
        
        return view('admin.centros-costos.show', compact('centrosCosto'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(CentroCosto $centrosCosto)
    {
        $this->checkValidRole();
        
        return view('admin.centros-costos.edit', compact('centrosCosto'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, CentroCosto $centrosCosto)
    {
        $this->checkValidRole();
        
        $request->validate([
            'codigo_cent_costo' => ['required', 'string', 'max:50', Rule::unique('centros_costos')->ignore($centrosCosto)],
            'nom_cent_costo' => 'required|string|max:100',
            'estado' => 'required|in:Activo,Inactivo',
        ]);

        $oldData = [
            'codigo' => $centrosCosto->codigo_cent_costo,
            'nombre' => $centrosCosto->nom_cent_costo
        ];
        
        $centrosCosto->update($request->all());

        // Registrar la actividad
        ActivityLog::log(
            Auth::id(),
            'update',
            'centros_costos',
            $centrosCosto->id,
            'Actualización de centro de costo: ' . $oldData['nombre'] . ' → ' . $centrosCosto->nom_cent_costo . 
            ' (Código: ' . $oldData['codigo'] . ' → ' . $centrosCosto->codigo_cent_costo . ')'
        );

        return redirect()->route('admin.centros-costos.index')
            ->with('success', 'Centro de costo actualizado exitosamente');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(CentroCosto $centrosCosto)
    {
        $this->checkValidRole();
        
        try {
            // Guardar información antes de eliminar para el registro
            $centroInfo = $centrosCosto->nom_cent_costo . ' (Código: ' . $centrosCosto->codigo_cent_costo . ')';
            $centroId = $centrosCosto->id;
            
            $centrosCosto->delete();

            // Registrar la actividad
            ActivityLog::log(
                Auth::id(),
                'delete',
                'centros_costos',
                $centroId,
                'Eliminación de centro de costo: ' . $centroInfo
            );

            return redirect()->route('admin.centros-costos.index')
                ->with('success', "¡El centro de costo '{$centroInfo}' ha sido eliminado exitosamente!");
                
        } catch (\Exception $e) {
            // Capturar cualquier error que pueda ocurrir
            return redirect()->route('admin.centros-costos.index')
                ->with('error', "No se pudo eliminar el centro de costo. " . 
                          'Verifique que no esté siendo utilizado por otras entidades del sistema.');
        }
    }
}
