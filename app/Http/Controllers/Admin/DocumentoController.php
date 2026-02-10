<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Documento;
use App\Models\ActivityLog;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;

class DocumentoController extends Controller
{


    /**
     * Verificar permisos específicos para la acción destroy
     */
    private function checkDestroyPermission()
    {
        $user = Auth::user();

        if (!$user || !$user->role) {
            abort(403, 'No tiene permisos para realizar esta acción.');
        }

        // Los usuarios Proveedor no pueden eliminar documentos
        if ($user->role->nombre === 'Proveedor') {
            abort(403, 'Los usuarios Proveedor no pueden eliminar documentos.');
        }
    }
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        try {
            $documentos = Documento::with('user')->latest()->get();

            // Registrar actividad de consulta de documentos
            ActivityLog::log(
                Auth::id(),
                'list',
                'documentos',
                null,
                'Usuario consultó lista de documentos',
                [
                    'module' => 'Documentos',
                    'sub_action' => 'index_view',
                    'request_data' => ['total_documentos' => $documentos->count()]
                ]
            );

            return view('admin.documentos.index', compact('documentos'));

        } catch (\Exception $e) {
            Log::error('Error al cargar lista de documentos', [
                'user_id' => Auth::id(),
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);

            return redirect()->back()
                ->with('error', 'Error al cargar los documentos. Intente nuevamente.');
        }
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return view('admin.documentos.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        try {
            $request->validate([
                'nombre' => 'required|string|max:255',
                'descripcion' => 'nullable|string',
                'archivo' => 'required|file|mimes:pdf,jpg,jpeg,png,gif,doc,docx,xls,xlsx|max:10240', // 10MB máx
            ]);

            // Procesar el archivo
            if ($request->hasFile('archivo')) {
                $archivo = $request->file('archivo');
                $extension = $archivo->getClientOriginalExtension();
                $nombre_archivo = Str::random(20) . '.' . $extension;
                $ruta = $archivo->storeAs('documentos', $nombre_archivo, 'public');

                // Determinar tipo de documento
                $tipo_documento = 'Otro';
                if (in_array($extension, ['pdf'])) {
                    $tipo_documento = 'PDF';
                } elseif (in_array($extension, ['jpg', 'jpeg', 'png', 'gif'])) {
                    $tipo_documento = 'Imagen';
                } elseif (in_array($extension, ['doc', 'docx'])) {
                    $tipo_documento = 'Word';
                } elseif (in_array($extension, ['xls', 'xlsx'])) {
                    $tipo_documento = 'Excel';
                }

                // Crear documento en la base de datos
                $documento = Documento::create([
                    'nombre' => $request->nombre,
                    'descripcion' => $request->descripcion,
                    'tipo_documento' => $tipo_documento,
                    'ruta_archivo' => $ruta,
                    'extension' => $extension,
                    'tamano' => round($archivo->getSize() / 1024), // Convertir a KB
                    'user_id' => Auth::id(),
                ]);

                // Registrar actividad de carga de documento
                ActivityLog::log(
                    Auth::id(),
                    'upload',
                    'documentos',
                    $documento->id,
                    "Documento cargado: {$documento->nombre}",
                    [
                        'module' => 'Documentos',
                        'sub_action' => 'document_upload',
                        'request_data' => [
                            'filename' => $archivo->getClientOriginalName(),
                            'file_type' => $tipo_documento,
                            'file_extension' => $extension,
                            'file_size_kb' => $documento->tamano,
                            'stored_filename' => $nombre_archivo,
                            'upload_success' => true
                        ]
                    ]
                );

                return redirect()->route('admin.documentos.index')
                    ->with('success', 'Documento cargado exitosamente.');
            }

            // Registrar intento fallido de carga
            ActivityLog::log(
                Auth::id(),
                'upload_failed',
                'documentos',
                null,
                'Intento fallido de carga de documento - No se recibió archivo',
                [
                    'module' => 'Documentos',
                    'sub_action' => 'document_upload_failed',
                    'status' => 'error',
                    'request_data' => [
                        'error_reason' => 'No file received',
                        'upload_success' => false
                    ]
                ]
            );

            return back()->with('error', 'Error al cargar el archivo.');

        } catch (\Illuminate\Validation\ValidationException $e) {
            // Registrar error de validación
            ActivityLog::log(
                Auth::id(),
                'upload_failed',
                'documentos',
                null,
                'Intento fallido de carga de documento - Error de validación',
                [
                    'module' => 'Documentos',
                    'sub_action' => 'document_upload_validation_failed',
                    'status' => 'validation_error',
                    'request_data' => [
                        'validation_errors' => $e->errors(),
                        'upload_success' => false
                    ]
                ]
            );

            throw $e; // Re-lanzar para que Laravel maneje la respuesta de validación

        } catch (\Exception $e) {
            Log::error('Error al cargar documento', [
                'user_id' => Auth::id(),
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString(),
                'request_data' => $request->except(['archivo']) // Excluir archivo para evitar logs grandes
            ]);

            // Registrar error general
            ActivityLog::log(
                Auth::id(),
                'upload_failed',
                'documentos',
                null,
                'Error general al cargar documento',
                [
                    'module' => 'Documentos',
                    'sub_action' => 'document_upload_error',
                    'status' => 'error',
                    'request_data' => [
                        'error_message' => $e->getMessage(),
                        'upload_success' => false
                    ]
                ]
            );

            return back()
                ->withInput()
                ->with('error', 'Error al cargar el documento. Intente nuevamente.');
        }
    }

    /**
     * Display the specified resource.
     */
    public function show(Documento $documento)
    {
        try {
            // Registrar actividad de visualización de documento
            ActivityLog::log(
                Auth::id(),
                'view',
                'documentos',
                $documento->id,
                "Usuario consultó detalles del documento: {$documento->nombre}",
                [
                    'module' => 'Documentos',
                    'sub_action' => 'document_view',
                    'request_data' => [
                        'document_name' => $documento->nombre,
                        'document_type' => $documento->tipo_documento,
                        'file_size_kb' => $documento->tamano
                    ]
                ]
            );

            return view('admin.documentos.show', compact('documento'));

        } catch (\Exception $e) {
            Log::error('Error al mostrar documento', [
                'user_id' => Auth::id(),
                'documento_id' => $documento->id,
                'error' => $e->getMessage()
            ]);

            return redirect()->route('admin.documentos.index')
                ->with('error', 'Error al cargar el documento.');
        }
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Documento $documento)
    {
        return view('admin.documentos.edit', compact('documento'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Documento $documento)
    {
        try {
            // Guardar datos originales para el log
            $datosOriginales = [
                'nombre' => $documento->nombre,
                'descripcion' => $documento->descripcion,
                'tipo_documento' => $documento->tipo_documento,
                'tamano' => $documento->tamano
            ];

            $request->validate([
                'nombre' => 'required|string|max:255',
                'descripcion' => 'nullable|string',
                'archivo' => 'nullable|file|mimes:pdf,jpg,jpeg,png,gif,doc,docx,xls,xlsx|max:10240', // 10MB máx
            ]);

            // Actualizar campos básicos
            $documento->nombre = $request->nombre;
            $documento->descripcion = $request->descripcion;

            $cambios = [];
            $archivoActualizado = false;

            // Verificar cambios en campos básicos
            if ($datosOriginales['nombre'] !== $request->nombre) {
                $cambios[] = "Nombre: '{$datosOriginales['nombre']}' → '{$request->nombre}'";
            }
            if ($datosOriginales['descripcion'] !== $request->descripcion) {
                $cambios[] = "Descripción actualizada";
            }

            // Procesar el archivo si se ha subido uno nuevo
            if ($request->hasFile('archivo')) {
                // Eliminar archivo anterior
                if (Storage::disk('public')->exists($documento->ruta_archivo)) {
                    Storage::disk('public')->delete($documento->ruta_archivo);
                }

                $archivo = $request->file('archivo');
                $extension = $archivo->getClientOriginalExtension();
                $nombre_archivo = Str::random(20) . '.' . $extension;
                $ruta = $archivo->storeAs('documentos', $nombre_archivo, 'public');

                // Determinar tipo de documento
                $tipo_documento = 'Otro';
                if (in_array($extension, ['pdf'])) {
                    $tipo_documento = 'PDF';
                } elseif (in_array($extension, ['jpg', 'jpeg', 'png', 'gif'])) {
                    $tipo_documento = 'Imagen';
                } elseif (in_array($extension, ['doc', 'docx'])) {
                    $tipo_documento = 'Word';
                } elseif (in_array($extension, ['xls', 'xlsx'])) {
                    $tipo_documento = 'Excel';
                }

                // Actualizar campos relacionados con el archivo
                $documento->tipo_documento = $tipo_documento;
                $documento->ruta_archivo = $ruta;
                $documento->extension = $extension;
                $documento->tamano = round($archivo->getSize() / 1024);

                $cambios[] = "Archivo reemplazado: {$archivo->getClientOriginalName()} ({$tipo_documento}, {$documento->tamano} KB)";
                $archivoActualizado = true;
            }

            $documento->save();

            // Registrar actividad de actualización
            ActivityLog::log(
                Auth::id(),
                'update',
                'documentos',
                $documento->id,
                "Documento actualizado: {$documento->nombre}" . (empty($cambios) ? '' : ' - Cambios: ' . implode(', ', $cambios)),
                [
                    'module' => 'Documentos',
                    'sub_action' => $archivoActualizado ? 'document_update_with_file' : 'document_update_info',
                    'request_data' => [
                        'document_name' => $documento->nombre,
                        'changes_made' => $cambios,
                        'file_updated' => $archivoActualizado,
                        'new_file_size_kb' => $archivoActualizado ? $documento->tamano : null,
                        'datos_originales' => $datosOriginales
                    ]
                ]
            );

            return redirect()->route('admin.documentos.index')
                ->with('success', 'Documento actualizado exitosamente.');

        } catch (\Illuminate\Validation\ValidationException $e) {
            // Registrar error de validación
            ActivityLog::log(
                Auth::id(),
                'update_failed',
                'documentos',
                $documento->id,
                'Intento fallido de actualización de documento - Error de validación',
                [
                    'module' => 'Documentos',
                    'sub_action' => 'document_update_validation_failed',
                    'validation_errors' => $e->errors(),
                    'document_name' => $documento->nombre
                ]
            );

            throw $e; // Re-lanzar para que Laravel maneje la respuesta de validación

        } catch (\Exception $e) {
            Log::error('Error al actualizar documento', [
                'user_id' => Auth::id(),
                'documento_id' => $documento->id,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);

            // Registrar error general
            ActivityLog::log(
                Auth::id(),
                'update_failed',
                'documentos',
                $documento->id,
                'Error general al actualizar documento',
                [
                    'module' => 'Documentos',
                    'sub_action' => 'document_update_error',
                    'error_message' => $e->getMessage(),
                    'document_name' => $documento->nombre
                ]
            );

            return back()
                ->withInput()
                ->with('error', 'Error al actualizar el documento. Intente nuevamente.');
        }
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Documento $documento)
    {
        // Verificar permisos antes de eliminar
        $this->checkDestroyPermission();

        try {
            // Guardar información del documento antes de eliminarlo para el log
            $documentoInfo = [
                'id' => $documento->id,
                'nombre' => $documento->nombre,
                'tipo_documento' => $documento->tipo_documento,
                'tamano' => $documento->tamano,
                'extension' => $documento->extension,
                'ruta_archivo' => $documento->ruta_archivo
            ];

            // Eliminar el archivo físico
            $archivoEliminado = false;
            if (Storage::disk('public')->exists($documento->ruta_archivo)) {
                Storage::disk('public')->delete($documento->ruta_archivo);
                $archivoEliminado = true;
            }

            // Eliminar el registro de la base de datos
            $documento->delete();

            // Registrar actividad de eliminación
            ActivityLog::log(
                Auth::id(),
                'delete',
                'documentos',
                $documentoInfo['id'],
                "Documento eliminado: {$documentoInfo['nombre']}",
                [
                    'module' => 'Documentos',
                    'sub_action' => 'document_delete',
                    'document_info' => $documentoInfo,
                    'file_deleted' => $archivoEliminado,
                    'deletion_success' => true
                ]
            );

            return redirect()->route('admin.documentos.index')
                ->with('success', 'Documento eliminado exitosamente.');

        } catch (\Exception $e) {
            Log::error('Error al eliminar documento', [
                'user_id' => Auth::id(),
                'documento_id' => $documento->id,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);

            // Registrar error de eliminación
            ActivityLog::log(
                Auth::id(),
                'delete_failed',
                'documentos',
                $documento->id,
                'Error al eliminar documento',
                [
                    'module' => 'Documentos',
                    'sub_action' => 'document_delete_error',
                    'error_message' => $e->getMessage(),
                    'document_name' => $documento->nombre,
                    'deletion_success' => false
                ]
            );

            return redirect()->route('admin.documentos.index')
                ->with('error', 'Error al eliminar el documento: ' . $e->getMessage());
        }
    }
    
    /**
     * Muestra una vista previa del documento.
     */
    public function preview($id)
    {
        try {
            $documento = Documento::findOrFail($id);
            $rutaCompleta = Storage::disk('public')->path($documento->ruta_archivo);

            if (!file_exists($rutaCompleta)) {
                // Registrar error de archivo no encontrado
                ActivityLog::log(
                    Auth::id(),
                    'preview_failed',
                    'documentos',
                    $id,
                    "Error al acceder al documento: {$documento->nombre} - Archivo no encontrado",
                    [
                        'module' => 'Documentos',
                        'sub_action' => 'document_preview_file_not_found',
                        'document_name' => $documento->nombre,
                        'file_path' => $documento->ruta_archivo,
                        'error_reason' => 'File not found'
                    ]
                );

                return redirect()->route('admin.documentos.index')
                    ->with('error', 'El archivo no existe.');
            }

            // Determinar si es vista previa o descarga
            $esVistaPrevia = in_array($documento->extension, ['jpg', 'jpeg', 'png', 'gif', 'pdf']);
            $accion = $esVistaPrevia ? 'preview' : 'download';
            $descripcionAccion = $esVistaPrevia ? 'visualizó' : 'descargó';

            // Registrar actividad de acceso al documento
            ActivityLog::log(
                Auth::id(),
                $accion,
                'documentos',
                $id,
                "Usuario {$descripcionAccion} el documento: {$documento->nombre}",
                [
                    'module' => 'Documentos',
                    'sub_action' => $esVistaPrevia ? 'document_preview' : 'document_download',
                    'document_name' => $documento->nombre,
                    'document_type' => $documento->tipo_documento,
                    'file_extension' => $documento->extension,
                    'file_size_kb' => $documento->tamano,
                    'access_type' => $esVistaPrevia ? 'preview' : 'download'
                ]
            );

            // Si es una imagen o PDF, mostrar directamente
            if ($esVistaPrevia) {
                $contenido = Storage::disk('public')->get($documento->ruta_archivo);
                $tipo = mime_content_type($rutaCompleta);
                return response($contenido, 200)->header('Content-Type', $tipo);
            }

            // Para otros tipos, descargar
            return response()->download($rutaCompleta, $documento->nombre . '.' . $documento->extension);

        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException $e) {
            // Registrar error de documento no encontrado
            ActivityLog::log(
                Auth::id(),
                'preview_failed',
                'documentos',
                $id,
                'Intento de acceso a documento inexistente',
                [
                    'module' => 'Documentos',
                    'sub_action' => 'document_preview_not_found',
                    'document_id' => $id,
                    'error_reason' => 'Document not found in database'
                ]
            );

            return redirect()->route('admin.documentos.index')
                ->with('error', 'El documento solicitado no existe.');

        } catch (\Exception $e) {
            Log::error('Error al acceder al documento', [
                'user_id' => Auth::id(),
                'documento_id' => $id,
                'error' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);

            // Registrar error general
            ActivityLog::log(
                Auth::id(),
                'preview_failed',
                'documentos',
                $id,
                'Error general al acceder al documento',
                [
                    'module' => 'Documentos',
                    'sub_action' => 'document_preview_error',
                    'error_message' => $e->getMessage()
                ]
            );

            return redirect()->route('admin.documentos.index')
                ->with('error', 'Error al acceder al documento. Intente nuevamente.');
        }
    }

}
