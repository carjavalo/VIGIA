<?php

namespace App\Http\Controllers;

use App\Models\EventoVehicular;
use App\Models\Vehiculo;
use App\Models\ActivityLog;
use App\Helpers\ColombianDateHelper;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use Carbon\Carbon;

class EventoVehicularController extends Controller
{
    /**
     * Constructor
     *
     * Nota: El middleware de autorización se aplica a nivel de rutas
     * usando RestrictProveedorAccess que maneja la restricción para usuarios "Proveedor"
     */
    public function __construct()
    {
        // El middleware 'auth' se aplica automáticamente por el grupo de rutas autenticadas
        // El middleware RestrictProveedorAccess se aplica en routes/web.php
    }

    /**
     * Mostrar lista de eventos vehiculares
     */
    public function index(Request $request)
    {
        try {
            // Obtener filtros de la request
            $filtros = [
                'placa' => $request->get('placa'),
                'fecha_inicio' => $request->get('fecha_inicio'),
                'fecha_fin' => $request->get('fecha_fin'),
                'observacion' => $request->get('observacion'),
            ];

            // Obtener eventos paginados
            $eventos = EventoVehicular::obtenerEventosPaginados($filtros, 25);

            // Obtener lista de vehículos para filtros
            $vehiculos = Vehiculo::select('placa', 'marca', 'modelo', 'estado')
                ->orderBy('placa')
                ->get();

            // Registrar actividad
            ActivityLog::log(
                Auth::id(),
                'list',
                'eventos_vehiculares',
                null,
                'Usuario consultó lista de eventos vehiculares',
                [
                    'module' => 'Eventos Vehiculares',
                    'sub_action' => 'index_view',
                    'filters_applied' => array_filter($filtros)
                ]
            );

            return view('eventos-vehiculares.index', compact('eventos', 'vehiculos', 'filtros'));

        } catch (\Exception $e) {
            Log::error('Error al cargar eventos vehiculares', [
                'user_id' => Auth::id(),
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);

            return redirect()->back()
                ->with('error', 'Error al cargar los eventos vehiculares. Intente nuevamente.');
        }
    }

    /**
     * Mostrar formulario de creación
     */
    public function create()
    {
        try {
            // Obtener vehículos activos para el selector
            $vehiculos = Vehiculo::where('estado', 'Activo')
                ->select('placa', 'marca', 'modelo', 'estado')
                ->orderBy('placa')
                ->get();

            return view('eventos-vehiculares.create', compact('vehiculos'));

        } catch (\Exception $e) {
            Log::error('Error al cargar formulario de creación de evento vehicular', [
                'user_id' => Auth::id(),
                'error' => $e->getMessage()
            ]);

            return redirect()->route('eventos-vehiculares.index')
                ->with('error', 'Error al cargar el formulario. Intente nuevamente.');
        }
    }

    /**
     * Almacenar nuevo evento vehicular
     */
    public function store(Request $request)
    {
        // Validaciones
        $validatedData = $request->validate([
            'placa_vehiculo' => 'required|exists:vehiculoshuv,placa',
            'fechahora_procedimiento' => 'required|date',
            'observacion' => 'nullable|string|max:256'
        ], [
            'placa_vehiculo.required' => 'La placa del vehículo es obligatoria.',
            'placa_vehiculo.exists' => 'El vehículo seleccionado no existe.',
            'fechahora_procedimiento.required' => 'La fecha y hora del procedimiento es obligatoria.',
            'fechahora_procedimiento.date' => 'La fecha y hora debe tener un formato válido.',
            'observacion.max' => 'Las observaciones no pueden exceder 256 caracteres.'
        ]);

        // Validación personalizada para zona horaria colombiana
        $fechaProcedimiento = Carbon::parse($validatedData['fechahora_procedimiento']);
        $ahora = ColombianDateHelper::now();

        if ($fechaProcedimiento->lt($ahora)) {
            return redirect()->back()
                ->withInput()
                ->withErrors(['fechahora_procedimiento' => 'La fecha y hora debe ser actual o futura para programar el procedimiento (hora de Colombia).']);
        }

        DB::beginTransaction();
        try {
            // Crear el evento vehicular
            $evento = EventoVehicular::create($validatedData);

            // Registrar actividad
            ActivityLog::log(
                Auth::id(),
                'create',
                'eventos_vehiculares',
                $evento->id,
                'Usuario creó nuevo evento vehicular',
                [
                    'module' => 'Eventos Vehiculares',
                    'sub_action' => 'create_event',
                    'placa_vehiculo' => $evento->placa_vehiculo,
                    'fecha_procedimiento' => $evento->fechahora_procedimiento->format('Y-m-d H:i:s')
                ]
            );

            DB::commit();

            return redirect()->route('eventos-vehiculares.index')
                ->with('success', 'Evento vehicular registrado correctamente.');

        } catch (\Exception $e) {
            DB::rollBack();
            
            Log::error('Error al crear evento vehicular', [
                'user_id' => Auth::id(),
                'data' => $validatedData,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);

            return redirect()->back()
                ->withInput()
                ->with('error', 'Error al registrar el evento vehicular. Intente nuevamente.');
        }
    }

    /**
     * Mostrar evento vehicular específico
     */
    public function show($id)
    {
        try {
            // Buscar el evento vehicular por ID
            $eventoVehicular = EventoVehicular::findOrFail($id);

            // Log para debugging
            Log::info('Mostrando evento vehicular', [
                'evento_id' => $id,
                'evento_encontrado' => $eventoVehicular ? 'Sí' : 'No',
                'placa_vehiculo' => $eventoVehicular->placa_vehiculo ?? 'N/A'
            ]);

            // Cargar relación con vehículo de forma explícita y robusta
            $eventoVehicular->load('vehiculo');

            // Si la relación no se cargó, intentar cargarla manualmente con búsqueda más flexible
            if (!$eventoVehicular->vehiculo) {
                Log::info('Relación vehiculo no encontrada, intentando búsqueda manual', [
                    'placa_vehiculo' => $eventoVehicular->placa_vehiculo
                ]);

                // Intentar búsqueda exacta primero
                $vehiculo = \App\Models\Vehiculo::where('placa', $eventoVehicular->placa_vehiculo)->first();

                // Si no se encuentra, intentar búsqueda sin espacios y case-insensitive
                if (!$vehiculo) {
                    $placaLimpia = trim(str_replace(' ', '', $eventoVehicular->placa_vehiculo));
                    $vehiculo = \App\Models\Vehiculo::whereRaw('REPLACE(REPLACE(UPPER(placa), " ", ""), "-", "") = ?', [
                        str_replace('-', '', strtoupper($placaLimpia))
                    ])->first();
                }

                if ($vehiculo) {
                    $eventoVehicular->setRelation('vehiculo', $vehiculo);
                    Log::info('Vehículo encontrado manualmente', [
                        'vehiculo_id' => $vehiculo->id,
                        'placa' => $vehiculo->placa
                    ]);
                } else {
                    Log::warning('No se pudo encontrar el vehículo', [
                        'placa_vehiculo' => $eventoVehicular->placa_vehiculo
                    ]);
                }
            }

            // Registrar actividad
            ActivityLog::log(
                Auth::id(),
                'view',
                'eventos_vehiculares',
                $eventoVehicular->id,
                'Usuario consultó detalles de evento vehicular',
                [
                    'module' => 'Eventos Vehiculares',
                    'sub_action' => 'view_details',
                    'placa_vehiculo' => $eventoVehicular->placa_vehiculo
                ]
            );

            return view('eventos-vehiculares.show', compact('eventoVehicular'));

        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException $e) {
            Log::error('Evento vehicular no encontrado', [
                'user_id' => Auth::id(),
                'evento_id' => $id,
                'error' => $e->getMessage()
            ]);

            return redirect()->route('eventos-vehiculares.index')
                ->with('error', 'El evento vehicular solicitado no existe.');

        } catch (\Exception $e) {
            Log::error('Error al mostrar evento vehicular', [
                'user_id' => Auth::id(),
                'evento_id' => $id,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);

            return redirect()->route('eventos-vehiculares.index')
                ->with('error', 'Error al cargar los detalles del evento. Por favor, intente nuevamente.');
        }
    }

    /**
     * Mostrar formulario de edición
     */
    public function edit($id)
    {
        try {
            // Buscar el evento vehicular por ID de forma explícita
            $eventoVehicular = EventoVehicular::findOrFail($id);

            // Verificar que el modelo tiene un ID válido
            if (!$eventoVehicular->id) {
                throw new \Exception('El evento vehicular no tiene un ID válido');
            }

            // Log para debugging
            Log::info('Editando evento vehicular', [
                'evento_id' => $eventoVehicular->id,
                'placa_vehiculo' => $eventoVehicular->placa_vehiculo
            ]);

            // Cargar relación con vehículo de forma explícita y robusta
            $eventoVehicular->load('vehiculo');

            // Si la relación no se cargó, intentar cargarla manualmente con búsqueda más flexible
            if (!$eventoVehicular->vehiculo) {
                // Intentar búsqueda exacta primero
                $vehiculo = \App\Models\Vehiculo::where('placa', $eventoVehicular->placa_vehiculo)->first();

                // Si no se encuentra, intentar búsqueda sin espacios y case-insensitive
                if (!$vehiculo) {
                    $placaLimpia = trim(str_replace(' ', '', $eventoVehicular->placa_vehiculo));
                    $vehiculo = \App\Models\Vehiculo::whereRaw('REPLACE(REPLACE(UPPER(placa), " ", ""), "-", "") = ?', [
                        str_replace('-', '', strtoupper($placaLimpia))
                    ])->first();
                }

                if ($vehiculo) {
                    $eventoVehicular->setRelation('vehiculo', $vehiculo);
                }
            }

            // Obtener vehículos activos para el selector
            $vehiculos = Vehiculo::where('estado', 'Activo')
                ->select('placa', 'marca', 'modelo', 'estado')
                ->orderBy('placa')
                ->get();

            return view('eventos-vehiculares.edit', compact('eventoVehicular', 'vehiculos'));

        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException $e) {
            Log::error('Evento vehicular no encontrado para edición', [
                'user_id' => Auth::id(),
                'evento_id' => $id,
                'error' => $e->getMessage()
            ]);

            return redirect()->route('eventos-vehiculares.index')
                ->with('error', 'El evento vehicular solicitado no existe.');

        } catch (\Exception $e) {
            Log::error('Error al cargar formulario de edición de evento vehicular', [
                'user_id' => Auth::id(),
                'evento_id' => $id,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);

            return redirect()->route('eventos-vehiculares.index')
                ->with('error', 'Error al cargar el formulario de edición. Por favor, intente nuevamente.');
        }
    }

    /**
     * Actualizar evento vehicular
     */
    public function update(Request $request, $id)
    {
        try {
            // Buscar el evento vehicular por ID
            $eventoVehicular = EventoVehicular::findOrFail($id);

            // Log para debugging
            Log::info('Actualizando evento vehicular', [
                'evento_id' => $id,
                'datos_recibidos' => $request->all(),
                'user_id' => Auth::id()
            ]);

            // Validaciones
            $validatedData = $request->validate([
                'placa_vehiculo' => 'required|exists:vehiculoshuv,placa',
                'fechahora_procedimiento' => 'required|date',
                'observacion' => 'nullable|string|max:256'
            ], [
                'placa_vehiculo.required' => 'La placa del vehículo es obligatoria.',
                'placa_vehiculo.exists' => 'El vehículo seleccionado no existe.',
                'fechahora_procedimiento.required' => 'La fecha y hora del procedimiento es obligatoria.',
                'fechahora_procedimiento.date' => 'La fecha y hora debe tener un formato válido.',
                'observacion.max' => 'Las observaciones no pueden exceder 256 caracteres.'
            ]);

            DB::beginTransaction();

            // Guardar datos originales para el log
            $datosOriginales = $eventoVehicular->toArray();

            // Actualizar el evento vehicular
            $eventoVehicular->update($validatedData);

            // Registrar actividad
            ActivityLog::log(
                Auth::id(),
                'update',
                'eventos_vehiculares',
                $eventoVehicular->id,
                'Usuario actualizó evento vehicular',
                [
                    'module' => 'Eventos Vehiculares',
                    'sub_action' => 'update_event',
                    'placa_vehiculo' => $eventoVehicular->placa_vehiculo,
                    'datos_originales' => $datosOriginales,
                    'datos_nuevos' => $validatedData
                ]
            );

            DB::commit();

            Log::info('Evento vehicular actualizado exitosamente', [
                'evento_id' => $eventoVehicular->id,
                'user_id' => Auth::id(),
                'datos_actualizados' => $validatedData
            ]);

            return redirect()->route('eventos-vehiculares.index')
                ->with('success', 'Evento vehicular actualizado correctamente.');

        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException $e) {
            Log::error('Evento vehicular no encontrado para actualización', [
                'user_id' => Auth::id(),
                'evento_id' => $id,
                'error' => $e->getMessage()
            ]);

            return redirect()->route('eventos-vehiculares.index')
                ->with('error', 'El evento vehicular solicitado no existe.');

        } catch (\Illuminate\Validation\ValidationException $e) {
            Log::warning('Error de validación al actualizar evento vehicular', [
                'user_id' => Auth::id(),
                'evento_id' => $id,
                'validation_errors' => $e->errors(),
                'datos_enviados' => $request->all()
            ]);

            return redirect()->back()
                ->withErrors($e->validator)
                ->withInput()
                ->with('error', 'Por favor corrija los errores en el formulario.');

        } catch (\Exception $e) {
            DB::rollBack();

            Log::error('Error general al actualizar evento vehicular', [
                'user_id' => Auth::id(),
                'evento_id' => $id,
                'datos_enviados' => $request->all(),
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);

            return redirect()->back()
                ->withInput()
                ->with('error', 'Error al actualizar el evento vehicular. Por favor, intente nuevamente.');
        }
    }

    /**
     * Eliminar evento vehicular
     */
    public function destroy($id)
    {
        // Log inicial para verificar que la petición llega
        Log::info('=== INICIO DESTROY ===', [
            'evento_id' => $id,
            'user_id' => Auth::id(),
            'request_method' => request()->method(),
            'request_url' => request()->fullUrl(),
            'request_headers' => request()->headers->all()
        ]);

        DB::beginTransaction();
        try {
            // Buscar el evento vehicular por ID
            $eventoVehicular = EventoVehicular::findOrFail($id);

            // Log para debugging
            Log::info('Evento vehicular encontrado para eliminación', [
                'evento_id' => $id,
                'user_id' => Auth::id(),
                'placa_vehiculo' => $eventoVehicular->placa_vehiculo,
                'evento_data' => $eventoVehicular->toArray()
            ]);

            // Guardar datos para el log antes de eliminar
            $datosEvento = $eventoVehicular->toArray();

            // Eliminar el evento vehicular
            $resultado = $eventoVehicular->delete();

            if (!$resultado) {
                throw new \Exception('No se pudo eliminar el evento vehicular');
            }

            Log::info('Evento vehicular eliminado exitosamente', [
                'evento_id' => $id,
                'user_id' => Auth::id()
            ]);

            // Registrar actividad
            ActivityLog::log(
                Auth::id(),
                'delete',
                'eventos_vehiculares',
                $datosEvento['id'],
                'Usuario eliminó evento vehicular',
                [
                    'module' => 'Eventos Vehiculares',
                    'sub_action' => 'delete_event',
                    'request_data' => [
                        'placa_vehiculo' => $datosEvento['placa_vehiculo'],
                        'datos_eliminados' => $datosEvento
                    ]
                ]
            );

            DB::commit();

            // Verificar si es una petición AJAX de múltiples formas
            $isAjax = request()->ajax() ||
                      request()->wantsJson() ||
                      request()->header('X-Requested-With') === 'XMLHttpRequest' ||
                      request()->header('Accept') === 'application/json' ||
                      str_contains(request()->header('Accept', ''), 'application/json');

            if ($isAjax) {
                return response()->json([
                    'success' => true,
                    'message' => 'Evento vehicular eliminado correctamente.',
                    'evento_id' => $id
                ]);
            }

            return redirect()->route('eventos-vehiculares.index')
                ->with('success', 'Evento vehicular eliminado correctamente.');

        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException $e) {
            DB::rollBack();

            Log::error('Evento vehicular no encontrado para eliminación', [
                'user_id' => Auth::id(),
                'evento_id' => $id,
                'error' => $e->getMessage()
            ]);

            // Verificar si es una petición AJAX
            $isAjax = request()->ajax() ||
                      request()->wantsJson() ||
                      request()->header('X-Requested-With') === 'XMLHttpRequest' ||
                      request()->header('Accept') === 'application/json' ||
                      str_contains(request()->header('Accept', ''), 'application/json');

            if ($isAjax) {
                return response()->json([
                    'success' => false,
                    'message' => 'El evento vehicular solicitado no existe.',
                    'error' => 'not_found'
                ], 404);
            }

            return redirect()->route('eventos-vehiculares.index')
                ->with('error', 'El evento vehicular solicitado no existe.');

        } catch (\Exception $e) {
            DB::rollBack();

            Log::error('Error al eliminar evento vehicular', [
                'user_id' => Auth::id(),
                'evento_id' => $id,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);

            // Verificar si es una petición AJAX
            $isAjax = request()->ajax() ||
                      request()->wantsJson() ||
                      request()->header('X-Requested-With') === 'XMLHttpRequest' ||
                      request()->header('Accept') === 'application/json' ||
                      str_contains(request()->header('Accept', ''), 'application/json');

            if ($isAjax) {
                return response()->json([
                    'success' => false,
                    'message' => 'Error al eliminar el evento vehicular. Intente nuevamente.',
                    'error' => 'server_error'
                ], 500);
            }

            return redirect()->back()
                ->with('error', 'Error al eliminar el evento vehicular. Intente nuevamente.');
        }
    }

    /**
     * Buscar vehículos para Select2 AJAX
     */
    public function searchVehiculos(Request $request)
    {
        try {
            $term = $request->get('q', '');
            
            $vehiculos = Vehiculo::where('estado', 'Activo')
                ->where(function($query) use ($term) {
                    $query->where('placa', 'like', "%{$term}%")
                          ->orWhere('marca', 'like', "%{$term}%")
                          ->orWhere('modelo', 'like', "%{$term}%");
                })
                ->select('placa', 'marca', 'modelo', 'estado')
                ->limit(20)
                ->get();

            $results = $vehiculos->map(function($vehiculo) {
                return [
                    'id' => $vehiculo->placa,
                    'text' => "{$vehiculo->placa} - {$vehiculo->marca} {$vehiculo->modelo} ({$vehiculo->estado})"
                ];
            });

            return response()->json(['results' => $results]);

        } catch (\Exception $e) {
            Log::error('Error en búsqueda de vehículos', [
                'user_id' => Auth::id(),
                'term' => $term,
                'error' => $e->getMessage()
            ]);

            return response()->json(['results' => []], 500);
        }
    }
}
