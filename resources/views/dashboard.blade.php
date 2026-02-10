<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('VIGIA (Vehículos, Insumos Gestión Integral Automatizada)') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item active">VIGIA</li>
    </x-slot>

    {{-- ====================================================== --}}
    {{-- ========== DASHBOARD PARA ADMINISTRADOR/OPERADOR ========== --}}
    {{-- ====================================================== --}}
    @if(in_array($roleName, ['Administrador', 'Operador']))
        
        <!-- Info Boxes -->
        <div class="row">
            <div class="col-12 col-sm-6 col-md-3">
                <div class="info-box">
                    <span class="info-box-icon bg-info elevation-1"><i class="fas fa-car"></i></span>
                    <div class="info-box-content">
                        <span class="info-box-text">Vehículos Registrados</span>
                        <span class="info-box-number">{{ $totalVehiculos ?? 0 }}</span>
                    </div>
                </div>
            </div>
            <div class="col-12 col-sm-6 col-md-3">
                <div class="info-box mb-3">
                    <span class="info-box-icon bg-success elevation-1"><i class="fas fa-boxes"></i></span>
                    <div class="info-box-content">
                        <span class="info-box-text">Insumos Activos</span>
                        <span class="info-box-number">{{ $totalInsumos ?? 0 }}</span>
                    </div>
                </div>
            </div>
            <div class="clearfix hidden-md-up"></div>
            <div class="col-12 col-sm-6 col-md-3">
                <div class="info-box mb-3">
                    <span class="info-box-icon bg-warning elevation-1"><i class="fas fa-file-invoice-dollar"></i></span>
                    <div class="info-box-content">
                        <span class="info-box-text">Facturas (Mes Actual)</span>
                        <span class="info-box-number">{{ $totalFacturasMes ?? 0 }}</span>
                    </div>
                </div>
            </div>
            <div class="col-12 col-sm-6 col-md-3">
                <div class="info-box mb-3">
                    <span class="info-box-icon bg-primary elevation-1"><i class="fas fa-building"></i></span>
                    <div class="info-box-content">
                        <span class="info-box-text">Centros de Costos</span>
                        <span class="info-box-number">{{ $totalCentrosCostos ?? 0 }}</span>
                    </div>
                </div>
            </div>
        </div>
        <!-- /.row -->

        <!-- Fila Principal: Gráfico y Timeline -->
        <div class="row">
            <!-- Columna Izquierda -->
            <div class="col-md-8">
                <!-- Gráfico de Facturación -->
                <div class="card card-primary card-outline">
                    <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-chart-bar mr-1"></i>
                            Facturación Mensual (Último Año)
                        </h3>
                        <div class="card-tools">
                            <button type="button" class="btn btn-tool" data-card-widget="collapse">
                                <i class="fas fa-minus"></i>
                            </button>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="chart">
                            <canvas id="facturacionChart" style="min-height: 250px; height: 250px; max-height: 250px; max-width: 100%;"></canvas>
                        </div>
                    </div>
                </div>
                <!-- /.card -->

                <!-- Timeline de Actividad Reciente -->
                <div class="card card-info card-outline">
                    <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-history mr-1"></i>
                            Actividad Reciente del Sistema
                        </h3>
                        <div class="card-tools">
                            <button type="button" class="btn btn-tool" data-card-widget="collapse">
                                <i class="fas fa-minus"></i>
                            </button>
                        </div>
                    </div>
                    <div class="card-body">
                        <div class="timeline">
                            @forelse($ultimasActividades as $activity)
                                @php
                                    $actionMapping = [
                                        'create' => ['icon' => 'fas fa-plus bg-success', 'text' => 'Creación'],
                                        'update' => ['icon' => 'fas fa-pen bg-warning', 'text' => 'Actualización'],
                                        'delete' => ['icon' => 'fas fa-trash bg-danger', 'text' => 'Eliminación'],
                                        'login' => ['icon' => 'fas fa-sign-in-alt bg-primary', 'text' => 'Inicio Sesión'],
                                        'logout' => ['icon' => 'fas fa-sign-out-alt bg-secondary', 'text' => 'Cierre Sesión'],
                                        'details' => ['icon' => 'fas fa-info-circle bg-info', 'text' => 'Detalles'],
                                        'view' => ['icon' => 'fas fa-eye bg-purple', 'text' => 'Visualización'],
                                        'list' => ['icon' => 'fas fa-list bg-lightblue', 'text' => 'Listado'],
                                        'edit_form' => ['icon' => 'fas fa-edit bg-teal', 'text' => 'Form. Edición'],
                                        'create_form' => ['icon' => 'fas fa-file-alt bg-olive', 'text' => 'Form. Creación'],
                                        // Añade más mapeos si es necesario
                                    ];
                                    $actionInfo = $actionMapping[$activity->action_type] ?? ['icon' => 'fas fa-question-circle bg-gray', 'text' => ucfirst($activity->action_type)];
                                @endphp
                                <div>
                                    <i class="{{ $actionInfo['icon'] }}"></i>
                                    <div class="timeline-item">
                                        <span class="time"><i class="fas fa-clock"></i> {{ $activity->action_time->diffForHumans() }}</span>
                                        <h3 class="timeline-header no-border">
                                            <a href="#">{{ $activity->user->name ?? 'Sistema' }}</a> 
                                            realizó una acción de <strong>{{ $actionInfo['text'] }}</strong> 
                                            en el módulo <strong>{{ ucfirst($activity->entity_type) }}</strong> 
                                            @if($activity->entity_id)
                                                (ID: {{ $activity->entity_id }})
                                            @endif
                                        </h3>
                                        @if($activity->details)
                                            <div class="timeline-body text-sm text-muted">
                                                {{ Str::limit($activity->details, 150) }}
                                            </div>
                                        @endif
                                    </div>
                                </div>
                            @empty
                                <div>
                                    <i class="fas fa-info-circle bg-gray"></i>
                                    <div class="timeline-item">
                                        <h3 class="timeline-header no-border">No hay actividad reciente registrada.</h3>
                                    </div>
                                </div>
                            @endforelse
                            <!-- END timeline item -->
                            <div>
                                <i class="fas fa-clock bg-gray"></i>
                            </div>
                        </div>
                    </div>
                    <!-- /.card-body -->
                     <div class="card-footer text-center">
                        <a href="{{ route('admin.activity-logs.index') }}" class="text-info">
                            Ver todo el registro de actividad <i class="fas fa-arrow-circle-right ml-1"></i>
                        </a>
                    </div>
                </div>
                <!-- /.card -->
            </div>
            <!-- /.col -->

            <!-- Columna Derecha -->
            <div class="col-md-4">
                <!-- Últimas Facturas -->
                <div class="card card-warning card-outline">
                    <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-file-invoice mr-1"></i>
                            Últimas Facturas Registradas
                        </h3>
                         <div class="card-tools">
                            <button type="button" class="btn btn-tool" data-card-widget="collapse">
                                <i class="fas fa-minus"></i>
                            </button>
                        </div>
                    </div>
                    <div class="card-body p-0">
                         <ul class="list-group list-group-flush">
                            @forelse($ultimasFacturas as $factura)
                                <li class="list-group-item d-flex justify-content-between align-items-center">
                                    <div>
                                        <a href="{{ route('admin.facturas.show', $factura) }}">
                                            {{ $factura->codigo_factura }}
                                        </a>
                                        <small class="d-block text-muted">{{ $factura->proveedor_name }}</small>
                                    </div>
                                    <div class="text-right">
                                        <span class="badge badge-primary badge-pill">${{ number_format($factura->total_pagar, 0, ',', '.') }}</span>
                                        <small class="d-block text-muted">{{ $factura->fecha->format('d/m/Y') }}</small>
                                    </div>
                                </li>
                            @empty
                                <li class="list-group-item text-center">No hay facturas recientes.</li>
                            @endforelse
                        </ul>
                    </div>
                </div>
                <!-- /.card -->
                
                <!-- Accesos Rápidos -->
                <div class="card card-success card-outline">
                    <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-bolt mr-1"></i>
                            Accesos Rápidos
                        </h3>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-6 mb-2">
                                <a href="{{ route('admin.facturas.create') }}" class="btn btn-block btn-warning">
                                    <i class="fas fa-plus mr-1"></i> Nueva Factura
                                </a>
                            </div>
                             <div class="col-6 mb-2">
                                <a href="{{ route('admin.insumos.create') }}" class="btn btn-block btn-success">
                                    <i class="fas fa-plus mr-1"></i> Nuevo Insumo
                                </a>
                            </div>
                            <div class="col-6 mb-2">
                                <a href="{{ route('admin.vehiculos.index') }}" class="btn btn-block btn-info">
                                    <i class="fas fa-car mr-1"></i> Ver Vehículos
                                </a>
                            </div>
                            <div class="col-6 mb-2">
                                <a href="{{ route('admin.consultas.index') }}" class="btn btn-block btn-primary">
                                    <i class="fas fa-search mr-1"></i> Consultas
                                </a>
                            </div>
                            @if($roleName === 'Administrador') {{-- Solo Admin --}}
                                <div class="col-6 mb-2">
                                    <a href="{{ route('admin.users.index') }}" class="btn btn-block btn-danger">
                                        <i class="fas fa-users mr-1"></i> Usuarios
                                    </a>
                                </div>
                                <div class="col-6 mb-2">
                                     <a href="{{ route('admin.centros-costos.index') }}" class="btn btn-block btn-secondary">
                                        <i class="fas fa-building mr-1"></i> Centros Costo
                                    </a>
                                </div>
                            @endif
                        </div>
                    </div>
                </div>
                <!-- /.card -->
            </div>
            <!-- /.col -->
        </div>
        <!-- /.row -->

    {{-- ======================================== --}}
    {{-- ========== DASHBOARD PARA PROVEEDOR ========== --}}
    {{-- ======================================== --}}
    @elseif($roleName === 'Proveedor')
        <div class="row">
            <div class="col-md-6">
                 <div class="small-box bg-warning">
                    <div class="inner">
                        <h3>{{ $totalFacturasMes ?? 0 }}</h3>
                        <p>Facturas Emitidas (Mes Actual)</p>
                    </div>
                    <div class="icon">
                        <i class="fas fa-file-invoice"></i>
                    </div>
                    <a href="{{ route('admin.facturas.index') }}" class="small-box-footer">
                        Ver mis facturas <i class="fas fa-arrow-circle-right"></i>
                    </a>
                </div>
            </div>
             <div class="col-md-6">
                 <div class="small-box bg-success">
                    <div class="inner">
                        <h3>${{ number_format($montoTotalMes ?? 0, 0, ',', '.') }}</h3>
                        <p>Monto Facturado (Mes Actual)</p>
                    </div>
                    <div class="icon">
                        <i class="fas fa-dollar-sign"></i>
                    </div>
                    <a href="{{ route('admin.facturas.index') }}" class="small-box-footer">
                         Ver mis facturas <i class="fas fa-arrow-circle-right"></i>
                    </a>
                </div>
            </div>
        </div>
        <div class="row">
            <div class="col-md-8">
                <div class="card card-warning card-outline">
                     <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-list-alt mr-1"></i>
                            Mis Últimas Facturas
                        </h3>
                    </div>
                    <div class="card-body p-0">
                         <ul class="list-group list-group-flush">
                            @forelse($ultimasFacturas as $factura)
                                <li class="list-group-item d-flex justify-content-between align-items-center">
                                    <div>
                                        <a href="{{ route('admin.facturas.show', $factura) }}">
                                            {{ $factura->codigo_factura }}
                                        </a>
                                        <small class="d-block text-muted">Recibió: {{ $factura->recibio_cliente }}</small>
                                    </div>
                                    <div class="text-right">
                                        <span class="badge badge-primary badge-pill">${{ number_format($factura->total_pagar, 0, ',', '.') }}</span>
                                        <small class="d-block text-muted">{{ $factura->fecha->format('d/m/Y') }}</small>
                                    </div>
                                </li>
                            @empty
                                <li class="list-group-item text-center">No has emitido facturas recientemente.</li>
                            @endforelse
                        </ul>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                 <div class="card card-success card-outline">
                    <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-bolt mr-1"></i>
                            Acciones Rápidas
                        </h3>
                    </div>
                    <div class="card-body">
                        <a href="{{ route('admin.facturas.create') }}" class="btn btn-block btn-primary">
                            <i class="fas fa-plus mr-1"></i> Crear Nueva Factura
                        </a>
                        <a href="{{ route('admin.facturas.index') }}" class="btn btn-block btn-secondary mt-2">
                            <i class="fas fa-list mr-1"></i> Ver Todas Mis Facturas
                        </a>
                    </div>
                </div>
            </div>
        </div>

    {{-- =============================================== --}}
    {{-- ========== DASHBOARD PARA OTROS ROLES (o sin rol) ========== --}}
    {{-- =============================================== --}}
    @else
        <div class="row">
            <div class="col-12">
                <div class="card card-widget">
                    <div class="card-body">
                        <h4 class="text-center">Bienvenido a VIGIA, {{ Auth::user()->name }}</h4>
                        <p class="text-center text-muted">Tu dashboard personalizado se mostrará aquí.</p>
                        {{-- Puedes añadir contenido específico para otros roles aquí --}}
                </div>
            </div>
        </div>
    </div>
    @endif

    {{-- Script de Chart.js (solo se carga si es Admin/Operador) --}}
    @if(in_array($roleName, ['Administrador', 'Operador']))
        @push('scripts')
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
        <script>
            var mesesData = {!! json_encode($mesesLabel ?? []) !!};
            var montosData = {!! json_encode($montosFacturacion ?? []) !!};
            
            if (mesesData.length > 0 && montosData.length > 0) {
                var ctx = document.getElementById('facturacionChart').getContext('2d');
                new Chart(ctx, {
                    type: 'bar',
                    data: {
                        labels: mesesData,
                        datasets: [{
                            label: 'Facturación Mensual ($)',
                            data: montosData,
                            backgroundColor: 'rgba(0, 123, 255, 0.5)', // Azul primario
                            borderColor: 'rgba(0, 123, 255, 1)',
                            borderWidth: 1
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        scales: {
                            y: {
                                beginAtZero: true,
                                ticks: {
                                    callback: function(value) {
                                        return '$' + value.toLocaleString('es-CO');
                                    }
                                }
                            }
                        },
                        plugins: {
                            legend: {
                                display: false // Ocultar leyenda si solo hay un dataset
                            },
                            tooltip: {
                                callbacks: {
                                    label: function(context) {
                                        var label = ' ';
                                        if (context.parsed.y !== null) {
                                            label += '$' + context.parsed.y.toLocaleString('es-CO');
                                        }
                                        return label;
                                    }
                                }
                            }
                        }
                    }
                });
            } else {
                // Opcional: Mostrar mensaje si no hay datos para el gráfico
                var canvas = document.getElementById('facturacionChart');
                var ctx = canvas.getContext('2d');
                ctx.font = '16px Arial';
                ctx.fillStyle = '#888';
                ctx.textAlign = 'center';
                ctx.fillText('No hay datos de facturación disponibles para mostrar.', canvas.width / 2, canvas.height / 2);
            }
        </script>
        @endpush
    @endif

</x-adminlte-layout>
