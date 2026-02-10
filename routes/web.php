<?php

use App\Http\Controllers\Admin\UserController;
use App\Http\Controllers\Admin\VehiculoController;
use App\Http\Controllers\Admin\AccessLogController;
use App\Http\Controllers\Admin\ActivityLogController;
use App\Http\Controllers\Admin\FacturaController;
use App\Http\Controllers\Admin\DetalleFacturaController;
use App\Http\Controllers\Admin\CentrosCostosController;
use App\Http\Controllers\Admin\DocumentoController;
use App\Http\Controllers\Admin\CargaCombustibleController;
use App\Http\Controllers\EventoVehicularController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\UserLoginController;
use App\Http\Controllers\DashboardController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return redirect()->route('login');
});

Route::get('/dashboard', [DashboardController::class, 'index'])
    ->middleware(['auth', 'verified'])
    ->name('dashboard');

Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
    
    // Historial de inicios de sesión
    Route::get('/logins', [UserLoginController::class, 'index'])->name('user.logins');
    
    // Rutas para la administración de usuarios (CRUD)
    Route::prefix('admin')->name('admin.')->group(function () {
        // Users routes - restringir acceso a Proveedores
        Route::resource('users', UserController::class)->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);

        // Vehicles routes - restringir acceso a Proveedores
        Route::resource('vehiculos', VehiculoController::class)->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);

        // Ruta AJAX para búsqueda de centros de costos
        Route::get('vehiculos/buscar-centros-costos', [VehiculoController::class, 'buscarCentrosCostos'])
            ->name('admin.vehiculos.buscar-centros-costos')
            ->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);

        // Insumos routes - restringir acceso a Proveedores
        Route::resource('insumos', \App\Http\Controllers\Admin\InsumoController::class)->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);

        // Centros de Costos routes - restringir acceso a Proveedores
        Route::resource('centros-costos', CentrosCostosController::class)->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);

        // Facturas routes - restringir acceso a Proveedores
        Route::resource('facturas', FacturaController::class)->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::get('facturas/verificar-documentos', [FacturaController::class, 'verificarDocumentos'])->name('facturas.verificar-documentos')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);

        // OCR routes - procesar facturas PDF
        Route::post('ocr/procesar-factura', [\App\Http\Controllers\Admin\OcrController::class, 'procesarFacturaPdf'])->name('ocr.procesar-factura')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::post('facturas/validar-almacenar-ocr', [FacturaController::class, 'validarYAlmacenarOcr'])->name('facturas.validar-almacenar-ocr')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        
        // Detalles de Factura routes - restringir acceso a Proveedores
        Route::get('facturas/{factura}/detalles', [DetalleFacturaController::class, 'index'])->name('detalles-factura.index')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::get('facturas/{factura}/detalles/create', [DetalleFacturaController::class, 'create'])->name('detalles-factura.create')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::post('facturas/{factura}/detalles', [DetalleFacturaController::class, 'store'])->name('detalles-factura.store')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::get('facturas/{factura}/detalles/{detalle}/edit', [DetalleFacturaController::class, 'edit'])->name('detalles-factura.edit')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::put('facturas/{factura}/detalles/{detalle}', [DetalleFacturaController::class, 'update'])->name('detalles-factura.update')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::delete('facturas/{factura}/detalles/{detalle}', [DetalleFacturaController::class, 'destroy'])->name('detalles-factura.destroy')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);

        // Consultas de facturas - restringir acceso a Proveedores
        Route::get('consultas', [App\Http\Controllers\Admin\ConsultaFacturaController::class, 'index'])->name('consultas.index')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::get('consultas/export', [App\Http\Controllers\Admin\ConsultaFacturaController::class, 'exportCSV'])->name('consultas.export')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::get('consultas/dashboard', [App\Http\Controllers\Admin\ConsultaFacturaController::class, 'dashboard'])->name('consultas.dashboard')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::get('consultas/dashboard/exportar', [App\Http\Controllers\Admin\ConsultaFacturaController::class, 'exportarDashboard'])->name('consultas.exportar-dashboard')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);

        // Vista Detallada (Dashboard gráfico) - restringir acceso a Proveedores
        Route::get('vista-detallada', [App\Http\Controllers\Admin\VistaDetalladaController::class, 'index'])->name('vista-detallada.index')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::get('vista-detallada/imprimir', [App\Http\Controllers\Admin\VistaDetalladaController::class, 'vistaImprimir'])->name('vista-detallada.imprimir')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::get('vista-detallada/detalles-inversion', [App\Http\Controllers\Admin\VistaDetalladaController::class, 'detallesInversion'])->name('vista-detallada.detalles-inversion')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::get('vista-detallada/exportar-excel', [App\Http\Controllers\Admin\VistaDetalladaController::class, 'exportarExcel'])->name('vista-detallada.exportar-excel')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        
        // Rutas para la gestión de documentos
        Route::resource('documentos', DocumentoController::class);
        Route::get('documentos/preview/{id}', [DocumentoController::class, 'preview'])->name('documentos.preview');

        // Rutas para carga de combustible - restringir acceso a Proveedores
        Route::get('carga-combustible', [CargaCombustibleController::class, 'index'])->name('carga-combustible.index')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::post('carga-combustible/upload', [CargaCombustibleController::class, 'upload'])->name('carga-combustible.upload')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::get('carga-combustible/preview', [CargaCombustibleController::class, 'preview'])->name('carga-combustible.preview')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        Route::post('carga-combustible/process', [CargaCombustibleController::class, 'process'])->name('carga-combustible.process')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);
        
        // Historial de accesos generales (solo para administradores) - restringir acceso a Proveedores
        Route::get('access-logs', [AccessLogController::class, 'index'])->name('access-logs.index')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class);

        // Registro de actividades del sistema (solo para administradores) - restringir acceso a Proveedores
        Route::prefix('activity-logs')->name('activity-logs.')->middleware(\App\Http\Middleware\RestrictProveedorAccess::class)->group(function () {
            Route::get('/', [ActivityLogController::class, 'index'])->name('index');
            Route::get('/dashboard', [ActivityLogController::class, 'dashboard'])->name('dashboard');
            Route::get('/active-sessions', [ActivityLogController::class, 'activeSessions'])->name('active-sessions');
            Route::get('/security-events', [ActivityLogController::class, 'securityEvents'])->name('security-events');
            Route::get('/export', [ActivityLogController::class, 'export'])->name('export');
            Route::post('/force-logout', [ActivityLogController::class, 'forceLogout'])->name('force-logout');
            Route::post('/resolve-security-event', [ActivityLogController::class, 'resolveSecurityEvent'])->name('resolve-security-event');
        });
    });

    // Eventos Vehiculares routes - restringir acceso a Proveedores
    Route::middleware(\App\Http\Middleware\RestrictProveedorAccess::class)->group(function () {
        Route::resource('eventos-vehiculares', EventoVehicularController::class);
        Route::get('/api/vehiculos/search', [EventoVehicularController::class, 'searchVehiculos'])->name('vehiculos.search');
    });

    // Ruta de prueba para cierre de sesión
    Route::get('/test-logout', function () {
        return view('auth.test-logout');
    })->name('test.logout');
});

require __DIR__.'/auth.php';
