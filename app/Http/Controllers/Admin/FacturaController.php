<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\EncabezadoFactura;
use App\Models\User;
use App\Models\Role;
use App\Helpers\ColombianDateHelper;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class FacturaController extends Controller
{
    /**
     * Verificar que el usuario tenga rol válido para gestionar facturas
     */
    private function checkValidRole()
    {
        if (!Auth::check() || !Auth::user()->role ||
            !in_array(Auth::user()->role->nombre, ['Proveedor', 'Administrador', 'Operador'])) {
            abort(403, 'No tiene permisos para acceder a esta sección.');
        }
    }

    /**
     * Verificar permisos específicos para eliminación de facturas
     * Solo bloquea a usuarios Operador, permite Administrador y Proveedor
     */
    private function checkDeletePermission()
    {
        $user = Auth::user();

        if (!$user || !$user->role) {
            abort(403, 'No tiene permisos para realizar esta acción.');
        }

        // Solo los usuarios Operador no pueden eliminar facturas
        // Administradores y Proveedores sí pueden (con sus respectivas validaciones)
        if ($user->role->nombre === 'Operador') {
            abort(403, 'Los usuarios Operador no tienen permisos para eliminar facturas.');
        }
    }
    
    /**
     * Mostrar todas las facturas
     */
    public function index()
    {
        $facturas = EncabezadoFactura::orderBy('fecha', 'desc')->get();
        
        // Si es proveedor, solo mostrar sus facturas
        if (Auth::user()->role && Auth::user()->role->nombre === 'Proveedor') {
            $facturas = $facturas->where('proveedor_name', Auth::user()->name);
        }
        
        return view('admin.facturas.index', compact('facturas'));
    }
    
    /**
     * Mostrar el formulario para crear una nueva factura
     */
    public function create()
    {
        // Verificar permiso
        $this->checkValidRole();
        
        // Obtener proveedores (usuarios con rol de proveedor)
        $rolProveedor = Role::where('nombre', 'Proveedor')->first();
        $proveedores = [];
        
        if ($rolProveedor) {
            $proveedores = User::where('role_id', $rolProveedor->id)
                ->where('estado', 'Activo')
                ->get();
        }
        
        // Obtener clientes (usuarios con rol de Administrador u Operador)
        $rolesClientes = Role::whereIn('nombre', ['Administrador', 'Operador'])->pluck('id');
        $clientes = User::whereIn('role_id', $rolesClientes)
            ->where('estado', 'Activo')
            ->get();
        
        // Obtener insumos activos
        $insumos = \App\Models\Insumo::where('estado', 'Activo')->get();
        
        // Obtener vehículos activos
        $vehiculos = \App\Models\Vehiculo::where('estado', 'Activo')->get();
        
        return view('admin.facturas.create', compact('proveedores', 'clientes', 'insumos', 'vehiculos'));
    }
    
    /**
     * Guardar una nueva factura
     */
    public function store(Request $request)
    {
        // Verificar permiso
        $this->checkValidRole();
        
        $request->validate([
            'codigo_factura' => 'required|string|max:50|unique:encabezado_factura,codigo_factura',
            'proveedor_name' => 'required|string|max:100',
            'fecha' => 'required|date_format:Y-m-d\TH:i',
            'proveedor_tel' => 'required|string|max:20',
            'recibio_cliente' => 'required|string|max:100',
            'detalles' => 'required|array|min:1',
            'detalles.*.cod_insumo' => 'required|exists:insumos,codigo',
            'detalles.*.placa_vehiculo' => 'required|exists:vehiculoshuv,placa',
            'detalles.*.cantidad' => 'required|numeric|min:0.001',
            'detalles.*.valor_unit' => 'required|numeric|min:0',
            'detalles.*.total_parcial' => 'required|numeric|min:0',
            'factura_pdf' => 'nullable|file|mimes:pdf|max:5120', // PDF máximo 5MB
        ]);
        
        // Calcular el total a pagar
        $totalPagar = 0;
        foreach ($request->detalles as $detalle) {
            $totalPagar += $detalle['total_parcial'];
        }
        
        // Subir archivo PDF si existe
        $pdfUrl = null;
        if ($request->hasFile('factura_pdf') && $request->file('factura_pdf')->isValid()) {
            try {
                $file = $request->file('factura_pdf');
                $fileName = 'factura_' . $request->codigo_factura . '_' . time() . '.' . $file->getClientOriginalExtension();
                
                // Asegurarse de que el directorio exista y tenga permisos correctos
                $facturasPath = public_path('facturas');
                if (!file_exists($facturasPath)) {
                    mkdir($facturasPath, 0755, true);
                }
                
                $file->move($facturasPath, $fileName);
                $pdfUrl = 'facturas/' . $fileName;
                
                // Establecer permisos de archivo para asegurar que sea accesible
                chmod(public_path($pdfUrl), 0644);
            } catch (\Exception $e) {
                return back()->with('error', 'Error al guardar el archivo PDF: ' . $e->getMessage());
            }
        }
        
        // Crear la factura
        $factura = EncabezadoFactura::create([
            'codigo_factura' => $request->codigo_factura,
            'proveedor_name' => $request->proveedor_name,
            'fecha' => $request->fecha,
            'proveedor_tel' => $request->proveedor_tel,
            'recibio_cliente' => $request->recibio_cliente,
            'total_pagar' => $totalPagar,
            'pdf_url' => $pdfUrl,
        ]);
        
        // Registrar actividad de creación de factura
        \App\Models\ActivityLog::log(
            Auth::id(),
            'create',
            'facturas',
            $factura->id,
            "Factura creada: {$factura->codigo_factura} - Proveedor: {$factura->proveedor_name} - Total: " . ColombianDateHelper::formatCurrency($factura->total_pagar, 2)
        );
        
        // Crear los detalles de la factura
        $detallesInfo = [];
        foreach ($request->detalles as $detalle) {
            $detalleFactura = \App\Models\DetalleFactura::create([
                'cod_factura' => $factura->codigo_factura,
                'cod_insumo' => $detalle['cod_insumo'],
                'placa_vehiculo' => $detalle['placa_vehiculo'],
                'cantidad' => $detalle['cantidad'],
                'valor_unit' => $detalle['valor_unit'],
                'total_parcial' => $detalle['total_parcial'],
            ]);
            
            // Obtener información del insumo y vehículo para el log
            $insumo = \App\Models\Insumo::where('codigo', $detalle['cod_insumo'])->first();
            $vehiculo = \App\Models\Vehiculo::where('placa', $detalle['placa_vehiculo'])->first();
            
            $detallesInfo[] = "Insumo: {$insumo->nombre} - Vehículo: {$vehiculo->placa} - Cantidad: {$detalle['cantidad']} - Total: " . ColombianDateHelper::formatCurrency($detalle['total_parcial'], 2);
            
            // Registrar actividad de creación de cada detalle
            \App\Models\ActivityLog::log(
                Auth::id(),
                'create',
                'detalles_factura',
                $detalleFactura->id,
                "Detalle añadido a factura {$factura->codigo_factura} - Insumo: {$insumo->nombre} - Vehículo: {$vehiculo->placa}"
            );
        }
        
        // Registrar información detallada de la factura
        \App\Models\ActivityLog::log(
            Auth::id(),
            'details',
            'facturas',
            $factura->id,
            "Detalles de factura {$factura->codigo_factura}: " . $this->getResumenDetalles($detallesInfo)
        );
        
        return redirect()->route('admin.facturas.show', $factura)
            ->with('success', 'Factura creada exitosamente');
    }
    
    /**
     * Mostrar una factura específica
     */
    public function show(EncabezadoFactura $factura)
    {
        // Verificar que sea proveedor y su propia factura
        if (Auth::user()->role && Auth::user()->role->nombre === 'Proveedor' && $factura->proveedor_name !== Auth::user()->name) {
            abort(403, 'No tiene permisos para ver esta factura.');
        }
        
        // Cargar los detalles de la factura
        $factura->load('detalles.insumo', 'detalles.vehiculo');
        
        return view('admin.facturas.show', compact('factura'));
    }
    
    /**
     * Mostrar formulario para editar una factura
     */
    public function edit(EncabezadoFactura $factura)
    {
        // Verificar permiso
        $this->checkValidRole();
        
        // Si es proveedor, verificar que sea su factura
        if (Auth::user()->role->nombre === 'Proveedor' && $factura->proveedor_name !== Auth::user()->name) {
            abort(403, 'No tiene permisos para editar esta factura.');
        }
        
        // Obtener proveedores (usuarios con rol de proveedor)
        $rolProveedor = Role::where('nombre', 'Proveedor')->first();
        $proveedores = [];
        
        if ($rolProveedor) {
            $proveedores = User::where('role_id', $rolProveedor->id)
                ->where('estado', 'Activo')
                ->get();
        }
        
        // Obtener clientes (usuarios con rol de Administrador u Operador)
        $rolesClientes = Role::whereIn('nombre', ['Administrador', 'Operador'])->pluck('id');
        $clientes = User::whereIn('role_id', $rolesClientes)
            ->where('estado', 'Activo')
            ->get();
        
        return view('admin.facturas.edit', compact('factura', 'proveedores', 'clientes'));
    }
    
    /**
     * Actualizar una factura
     */
    public function update(Request $request, EncabezadoFactura $factura)
    {
        // Verificar permiso
        $this->checkValidRole();
        
        // Si es proveedor, verificar que sea su factura
        if (Auth::user()->role->nombre === 'Proveedor' && $factura->proveedor_name !== Auth::user()->name) {
            abort(403, 'No tiene permisos para actualizar esta factura.');
        }
        
        $request->validate([
            'codigo_factura' => 'required|string|max:50|unique:encabezado_factura,codigo_factura,'.$factura->id,
            'proveedor_name' => 'required|string|max:100',
            'fecha' => 'required|date_format:Y-m-d\TH:i',
            'proveedor_tel' => 'required|string|max:20',
            'recibio_cliente' => 'required|string|max:100',
            'total_pagar' => 'required|numeric|min:0',
            'factura_pdf' => 'nullable|file|mimes:pdf|max:5120', // PDF máximo 5MB
        ]);
        
        // Guardar valores antiguos para el registro de actividad
        $oldValues = [
            'codigo_factura' => $factura->codigo_factura,
            'proveedor_name' => $factura->proveedor_name,
            'fecha' => $factura->fecha->format('Y-m-d'),
            'proveedor_tel' => $factura->proveedor_tel,
            'recibio_cliente' => $factura->recibio_cliente,
            'total_pagar' => $factura->total_pagar,
            'pdf_url' => $factura->pdf_url,
        ];
        
        // Procesar el archivo PDF si se ha subido uno nuevo
        if ($request->hasFile('factura_pdf') && $request->file('factura_pdf')->isValid()) {
            try {
                // Eliminar archivo anterior si existe
                if ($factura->pdf_url && file_exists(public_path($factura->pdf_url))) {
                    unlink(public_path($factura->pdf_url));
                }
                
                $file = $request->file('factura_pdf');
                $fileName = 'factura_' . $request->codigo_factura . '_' . time() . '.' . $file->getClientOriginalExtension();
                
                // Asegurarse de que el directorio exista y tenga permisos correctos
                $facturasPath = public_path('facturas');
                if (!file_exists($facturasPath)) {
                    mkdir($facturasPath, 0755, true);
                }
                
                $file->move($facturasPath, $fileName);
                $factura->pdf_url = 'facturas/' . $fileName;
                
                // Establecer permisos de archivo para asegurar que sea accesible
                chmod(public_path($factura->pdf_url), 0644);
                
                // Registrar actividad de subida de documento
                \App\Models\ActivityLog::log(
                    Auth::id(),
                    'update',
                    'facturas',
                    $factura->id,
                    "Documento PDF de la factura {$factura->codigo_factura} actualizado"
                );
            } catch (\Exception $e) {
                return back()->with('error', 'Error al actualizar el archivo PDF: ' . $e->getMessage());
            }
        }
        
        // Actualizar la factura con los demás campos
        $factura->codigo_factura = $request->codigo_factura;
        $factura->proveedor_name = $request->proveedor_name;
        $factura->fecha = $request->fecha;
        $factura->proveedor_tel = $request->proveedor_tel;
        $factura->recibio_cliente = $request->recibio_cliente;
        $factura->total_pagar = $request->total_pagar;
        $factura->save();
        
        // Construir mensaje de cambios realizados
        $cambios = [];
        if ($oldValues['codigo_factura'] != $request->codigo_factura) {
            $cambios[] = "Código: {$oldValues['codigo_factura']} → {$request->codigo_factura}";
        }
        if ($oldValues['proveedor_name'] != $request->proveedor_name) {
            $cambios[] = "Proveedor: {$oldValues['proveedor_name']} → {$request->proveedor_name}";
        }
        if ($oldValues['fecha'] != $request->fecha) {
            $cambios[] = "Fecha: {$oldValues['fecha']} → {$request->fecha}";
        }
        if ($oldValues['proveedor_tel'] != $request->proveedor_tel) {
            $cambios[] = "Teléfono proveedor: {$oldValues['proveedor_tel']} → {$request->proveedor_tel}";
        }
        if ($oldValues['recibio_cliente'] != $request->recibio_cliente) {
            $cambios[] = "Recibido por: {$oldValues['recibio_cliente']} → {$request->recibio_cliente}";
        }
        if ($oldValues['total_pagar'] != $request->total_pagar) {
            $cambios[] = "Total a pagar: " . ColombianDateHelper::formatCurrency($oldValues['total_pagar'], 2) . " → " . ColombianDateHelper::formatCurrency($request->total_pagar, 2);
        }
        if ($oldValues['pdf_url'] != $factura->pdf_url && $request->hasFile('factura_pdf')) {
            $cambios[] = "Documento PDF actualizado";
        }
        
        // Registrar actividad de actualización de factura
        if (!empty($cambios)) {
            \App\Models\ActivityLog::log(
                Auth::id(),
                'update',
                'facturas',
                $factura->id,
                "Factura {$factura->codigo_factura} actualizada: " . implode(', ', $cambios)
            );
        }
        
        return redirect()->route('admin.facturas.show', $factura)
            ->with('success', 'Factura actualizada exitosamente');
    }
    
    /**
     * Eliminar una factura
     */
    public function destroy(EncabezadoFactura $factura)
    {
        // Verificar permiso general
        $this->checkValidRole();

        // Verificar permisos específicos de eliminación
        $this->checkDeletePermission();

        // Si es proveedor, verificar que sea su factura
        if (Auth::user()->role->nombre === 'Proveedor' && $factura->proveedor_name !== Auth::user()->name) {
            abort(403, 'No tiene permisos para eliminar esta factura.');
        }
        
        // Guardar información de la factura antes de eliminarla
        $facturaInfo = "Código: {$factura->codigo_factura}, Proveedor: {$factura->proveedor_name}, " .
                      "Fecha: {$factura->fecha->format('Y-m-d')}, Total: " . ColombianDateHelper::formatCurrency($factura->total_pagar, 2);
        $facturaId = $factura->id;
        
        // Contar detalles asociados
        $numDetalles = $factura->detalles()->count();
        
        // Registrar actividad de eliminación de factura
        \App\Models\ActivityLog::log(
            Auth::id(),
            'delete',
            'facturas',
            $facturaId,
            "Factura eliminada - {$facturaInfo} - Contenía {$numDetalles} detalle(s)"
        );
        
        $factura->delete();
        
        return redirect()->route('admin.facturas.index')
            ->with('success', 'Factura eliminada exitosamente');
    }

    /**
     * Obtener un resumen de los detalles para el registro de actividad
     * Limita el tamaño del registro para evitar errores de cadena demasiado larga
     */
    private function getResumenDetalles($detallesInfo)
    {
        // Si hay más de 5 detalles, mostrar solo los primeros 5 con resumen
        if (count($detallesInfo) > 5) {
            $resumen = array_slice($detallesInfo, 0, 5);
            $resumen[] = "... y " . (count($detallesInfo) - 5) . " detalles más.";
            return implode(' | ', $resumen);
        }
        
        return implode(' | ', $detallesInfo);
    }
    
    /**
     * Verificar y reparar permisos de archivos PDF
     */
    public function verificarDocumentos()
    {
        // Verificar permiso (solo administradores)
        if (!Auth::check() || !Auth::user()->role || Auth::user()->role->nombre !== 'Administrador') {
            abort(403, 'No tiene permisos para ejecutar esta acción.');
        }
        
        $directorio = public_path('facturas');
        $resultados = [];
        
        // Verificar si el directorio existe
        if (!file_exists($directorio)) {
            mkdir($directorio, 0755, true);
            $resultados[] = "Se creó el directorio de facturas porque no existía.";
        }
        
        // Establecer permisos del directorio
        chmod($directorio, 0755);
        $resultados[] = "Permisos del directorio establecidos a 0755.";
        
        // Verificar archivos PDF
        $facturas = EncabezadoFactura::whereNotNull('pdf_url')->get();
        $archivosReparados = 0;
        $archivosFaltantes = 0;
        
        foreach ($facturas as $factura) {
            $rutaArchivo = public_path($factura->pdf_url);
            
            if (file_exists($rutaArchivo)) {
                // Establecer permisos de archivo
                chmod($rutaArchivo, 0644);
                $archivosReparados++;
            } else {
                $archivosFaltantes++;
            }
        }
        
        $resultados[] = "Se repararon permisos de {$archivosReparados} archivos.";
        $resultados[] = "Se encontraron {$archivosFaltantes} archivos faltantes.";
        
        // Registrar actividad
        \App\Models\ActivityLog::log(
            Auth::id(),
            'maintenance',
            'system',
            null,
            "Verificación de documentos PDF: " . implode(' ', $resultados)
        );
        
        return redirect()->route('admin.facturas.index')
            ->with('success', 'Verificación de documentos completada: ' . implode(' ', $resultados));
    }

    /**
     * Validar y almacenar datos extraídos del OCR
     */
    public function validarYAlmacenarOcr(Request $request)
    {
        // Verificar permiso
        $this->checkValidRole();
        
        try {
            // Validar datos de entrada
            $request->validate([
                'codigo_factura' => 'required|string|max:50|unique:encabezado_factura,codigo_factura',
                'proveedor' => 'required|string|max:100',
                'fecha_documento' => 'required|date',
                'total' => 'required|numeric|min:0',
                'pdf_url' => 'required|string',
                'items' => 'required|array|min:1',
                'items.*.codigo' => 'required|string',
                'items.*.placa' => 'required|string',
                'items.*.cantidad' => 'required|numeric|min:0.001',
                'items.*.valor_unitario' => 'required|numeric|min:0',
            ]);

            $errores = [];
            $insumosValidados = [];
            $placasValidadas = [];

            // Validar cada ítem: códigos de insumos y placas de vehículos
            foreach ($request->items as $index => $item) {
                $codigoInsumo = trim($item['codigo']);
                $placaRecibida = strtoupper(str_replace(' ', '', trim($item['placa'])));
                
                // Formatear placa con espacio para búsqueda alternativa (XYZ 789)
                $placaConEspacio = '';
                if (strlen($placaRecibida) === 6) {
                    $placaConEspacio = substr($placaRecibida, 0, 3) . ' ' . substr($placaRecibida, 3, 3);
                } else {
                    $placaConEspacio = $placaRecibida;
                }

                // Validar que el insumo exista
                $insumo = \App\Models\Insumo::where('codigo', $codigoInsumo)->first();
                if (!$insumo) {
                    $errores[] = [
                        'tipo' => 'insumo',
                        'item' => $index + 1,
                        'codigo' => $codigoInsumo,
                        'mensaje' => "El código de insumo '{$codigoInsumo}' no existe en la base de datos."
                    ];
                    continue;
                }

                // Validar que el vehículo exista (buscar con múltiples formatos)
                $vehiculo = \App\Models\Vehiculo::where('placa', $placaRecibida)
                    ->orWhere('placa', $placaConEspacio)
                    ->first();
                
                // Si no se encuentra, intentar reemplazando 0 por O y viceversa
                if (!$vehiculo) {
                    // Intentar con 0 reemplazado por O
                    $placaConO = str_replace('0', 'O', $placaRecibida);
                    $placaConEspacioConO = str_replace('0', 'O', $placaConEspacio);
                    
                    $vehiculo = \App\Models\Vehiculo::where('placa', $placaConO)
                        ->orWhere('placa', $placaConEspacioConO)
                        ->first();
                    
                    // Si aún no se encuentra, intentar con O reemplazado por 0
                    if (!$vehiculo) {
                        $placaCon0 = str_replace('O', '0', $placaRecibida);
                        $placaConEspacioCon0 = str_replace('O', '0', $placaConEspacio);
                        
                        $vehiculo = \App\Models\Vehiculo::where('placa', $placaCon0)
                            ->orWhere('placa', $placaConEspacioCon0)
                            ->first();
                    }
                }
                    
                if (!$vehiculo) {
                    // Buscar placas similares para sugerir
                    $placaSimilar = \App\Models\Vehiculo::where('placa', 'LIKE', '%' . substr($placaRecibida, 1, 4) . '%')
                        ->limit(3)
                        ->pluck('placa')
                        ->toArray();
                    
                    $mensaje = "El vehículo con placa '{$placaRecibida}' no existe en la base de datos.";
                    
                    if (!empty($placaSimilar)) {
                        $mensaje .= " ¿Quizás buscaba alguna de estas? " . implode(', ', $placaSimilar);
                    } else {
                        $mensaje .= " Por favor, registre el vehículo antes de continuar.";
                    }
                    
                    $errores[] = [
                        'tipo' => 'vehiculo',
                        'item' => $index + 1,
                        'placa' => $placaRecibida,
                        'mensaje' => $mensaje,
                        'sugerencias' => $placaSimilar
                    ];
                    continue;
                }

                // Guardar datos validados
                $insumosValidados[$index] = $insumo;
                $placasValidadas[$index] = $vehiculo->placa; // Usar la placa tal como está en la BD
            }

            // Si hay errores, retornar con los mensajes
            if (!empty($errores)) {
                return response()->json([
                    'success' => false,
                    'errores' => $errores
                ], 422);
            }

            // Buscar el teléfono del proveedor en la tabla users
            // Primero intentar por nombre_completo, si no existe intentar por name
            $proveedorUser = User::where('nombre_completo', $request->proveedor)->first();
            
            if (!$proveedorUser) {
                $proveedorUser = User::where('name', $request->proveedor)->first();
            }
            
            $proveedorTel = $proveedorUser && $proveedorUser->contacto ? $proveedorUser->contacto : '';

            // Obtener nombre completo del usuario logueado
            $recibioCliente = Auth::user()->nombre_completo ?? Auth::user()->name;

            // Determinar el nombre del proveedor a guardar
            $proveedorName = $request->proveedor;
            
            // Si el proveedor es "ESTACIÓN DE SERVICIO LA 25", usar datos del usuario id=8
            if (strtoupper(trim($request->proveedor)) === 'ESTACIÓN DE SERVICIO LA 25') {
                $usuarioEstacion = User::find(8);
                if ($usuarioEstacion) {
                    // Concatenar nombre, apellido1, apellido2 del usuario id=8
                    $nombreCompleto = trim(
                        ($usuarioEstacion->nombre ?? '') . ' ' . 
                        ($usuarioEstacion->apellido1 ?? '') . ' ' . 
                        ($usuarioEstacion->apellido2 ?? '')
                    );
                    
                    if (!empty($nombreCompleto)) {
                        $proveedorName = $nombreCompleto;
                    }
                }
            }

            // Crear el encabezado de la factura
            $factura = EncabezadoFactura::create([
                'codigo_factura' => $request->codigo_factura,
                'proveedor_name' => $proveedorName,
                'fecha' => $request->fecha_documento,
                'proveedor_tel' => $proveedorTel,
                'recibio_cliente' => $recibioCliente,
                'total_pagar' => $request->total,
                'pdf_url' => $request->pdf_url,
            ]);

            // Registrar actividad de creación de factura
            \App\Models\ActivityLog::log(
                Auth::id(),
                'create',
                'facturas',
                $factura->id,
                "Factura creada desde OCR: {$factura->codigo_factura} - Proveedor: {$factura->proveedor_name} - Total: " . ColombianDateHelper::formatCurrency($factura->total_pagar, 2)
            );

            // Crear los detalles de la factura
            $detallesCreados = [];
            foreach ($request->items as $index => $item) {
                // Verificar que el item haya sido validado correctamente
                if (!isset($insumosValidados[$index]) || !isset($placasValidadas[$index])) {
                    continue;
                }

                $cantidad = floatval($item['cantidad']);
                $valorUnit = floatval($item['valor_unitario']);
                
                // Obtener el tipo de insumo
                $tipoInsumo = strtoupper(trim($insumosValidados[$index]->tipo_insumo ?? ''));
                
                // Calcular según el tipo de insumo
                if ($tipoInsumo === 'LUBRICANTE') {
                    // Para LUBRICANTES: IVA = 0
                    $subtotal = $cantidad * $valorUnit;
                    $iva = 0;
                    $totalParcial = $subtotal;
                } else {
                    // Para COMBUSTIBLE y otros: aplicar IVA del 19%
                    // Subtotal = (cantidad × valor_unit) menos el 19%
                    $subtotal = ($cantidad * $valorUnit) * 0.81;  // 81% es el valor sin IVA (100% - 19%)
                    
                    // IVA = (cantidad × valor_unit) por el 19%
                    $iva = ($cantidad * $valorUnit) * 0.19;
                    
                    // Total Parcial = subtotal + iva
                    $totalParcial = $subtotal + $iva;
                }

                $detalle = \App\Models\DetalleFactura::create([
                    'cod_factura' => $factura->codigo_factura,
                    'cod_insumo' => $insumosValidados[$index]->codigo,
                    'placa_vehiculo' => $placasValidadas[$index],
                    'cantidad' => $cantidad,
                    'valor_unit' => $valorUnit,
                    'subtotal' => round($subtotal, 2),
                    'iva' => round($iva, 2),
                    'total_parcial' => round($totalParcial, 2),
                ]);

                // Registrar actividad de creación de detalle
                \App\Models\ActivityLog::log(
                    Auth::id(),
                    'create',
                    'detalles_factura',
                    $detalle->id,
                    "Detalle añadido desde OCR a factura {$factura->codigo_factura} - Insumo: {$insumosValidados[$index]->nombre} - Vehículo: {$placasValidadas[$index]}"
                );

                $detallesCreados[] = $detalle;
            }

            return response()->json([
                'success' => true,
                'mensaje' => 'Factura almacenada exitosamente',
                'factura_id' => $factura->id,
                'codigo_factura' => $factura->codigo_factura,
                'total_detalles' => count($detallesCreados)
            ]);

        } catch (\Illuminate\Validation\ValidationException $e) {
            // Convertir errores de validación de Laravel a formato más legible
            $erroresFormateados = [];
            foreach ($e->errors() as $campo => $mensajes) {
                foreach ($mensajes as $mensaje) {
                    $erroresFormateados[] = [
                        'tipo' => 'validacion',
                        'campo' => $campo,
                        'mensaje' => $mensaje
                    ];
                }
            }
            
            return response()->json([
                'success' => false,
                'errores' => $erroresFormateados
            ], 422);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'errores' => [[
                    'tipo' => 'sistema',
                    'mensaje' => 'Error al procesar la factura: ' . $e->getMessage()
                ]]
            ], 500);
        }
    }
} 