<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Registro de Actividades Completo') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.activity-logs.dashboard') }}">Dashboard</a></li>
        <li class="breadcrumb-item active">Registro de Actividades</li>
    </x-slot>

    <!-- Estadísticas Rápidas -->
    <div class="row mb-3">
        <div class="col-lg-3 col-6">
            <div class="small-box bg-info">
                <div class="inner">
                    <h3>{{ number_format($stats['total_activities']) }}</h3>
                    <p>Total Actividades</p>
                </div>
                <div class="icon">
                    <i class="fas fa-list"></i>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-6">
            <div class="small-box bg-success">
                <div class="inner">
                    <h3>{{ number_format($stats['today_activities']) }}</h3>
                    <p>Actividades Hoy</p>
                </div>
                <div class="icon">
                    <i class="fas fa-calendar-day"></i>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-6">
            <div class="small-box bg-warning">
                <div class="inner">
                    <h3>{{ number_format($stats['suspicious_activities']) }}</h3>
                    <p>Actividades Sospechosas</p>
                </div>
                <div class="icon">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-6">
            <div class="small-box bg-danger">
                <div class="inner">
                    <h3>{{ number_format($stats['active_sessions']) }}</h3>
                    <p>Sesiones Activas</p>
                </div>
                <div class="icon">
                    <i class="fas fa-users"></i>
                </div>
            </div>
        </div>
    </div>

    <!-- Filtros Avanzados -->
    <div class="row">
        <div class="col-12">
            <div class="card collapsed-card">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-filter"></i> Filtros Avanzados
                    </h3>
                    <div class="card-tools">
                        <button type="button" class="btn btn-tool" data-card-widget="collapse">
                            <i class="fas fa-plus"></i>
                        </button>
                    </div>
                </div>
                <div class="card-body" style="display: none;">
                    <form method="GET" action="{{ route('admin.activity-logs.index') }}" id="filter-form">
                        <div class="row">
                            <div class="col-md-3">
                                <div class="form-group">
                                    <label>Usuario</label>
                                    <select name="user_id" class="form-control select2">
                                        <option value="">Todos los usuarios</option>
                                        @foreach($users as $user)
                                            <option value="{{ $user->id }}" {{ request('user_id') == $user->id ? 'selected' : '' }}>
                                                {{ $user->name }} ({{ $user->role->nombre ?? 'Sin rol' }})
                                            </option>
                                        @endforeach
                                    </select>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="form-group">
                                    <label>Tipo de Acción</label>
                                    <select name="action_type" class="form-control">
                                        <option value="">Todas las acciones</option>
                                        @foreach($actionTypes as $actionType)
                                            <option value="{{ $actionType }}" {{ request('action_type') == $actionType ? 'selected' : '' }}>
                                                {{ ucfirst($actionType) }}
                                            </option>
                                        @endforeach
                                    </select>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="form-group">
                                    <label>Módulo</label>
                                    <select name="module" class="form-control">
                                        <option value="">Todos los módulos</option>
                                        @foreach($modules as $module)
                                            <option value="{{ $module }}" {{ request('module') == $module ? 'selected' : '' }}>
                                                {{ $module }}
                                            </option>
                                        @endforeach
                                    </select>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="form-group">
                                    <label>Dirección IP</label>
                                    <select name="ip_address" class="form-control select2">
                                        <option value="">Todas las IPs</option>
                                        @foreach($ipAddresses as $ip)
                                            <option value="{{ $ip }}" {{ request('ip_address') == $ip ? 'selected' : '' }}>
                                                {{ $ip }}
                                            </option>
                                        @endforeach
                                    </select>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-3">
                                <div class="form-group">
                                    <label>Fecha Desde</label>
                                    <input type="date" name="date_from" class="form-control" value="{{ request('date_from') }}">
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="form-group">
                                    <label>Fecha Hasta</label>
                                    <input type="date" name="date_to" class="form-control" value="{{ request('date_to') }}">
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="form-group">
                                    <label>&nbsp;</label>
                                    <div class="form-check">
                                        <input type="checkbox" name="suspicious_only" value="1" class="form-check-input" {{ request('suspicious_only') ? 'checked' : '' }}>
                                        <label class="form-check-label">Solo actividades sospechosas</label>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="form-group">
                                    <label>&nbsp;</label>
                                    <div class="btn-group d-block">
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fas fa-search"></i> Filtrar
                                        </button>
                                        <a href="{{ route('admin.activity-logs.index') }}" class="btn btn-secondary">
                                            <i class="fas fa-times"></i> Limpiar
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-history"></i> Historial de Actividades del Sistema
                        <span class="badge badge-info ml-2">{{ $activities->total() }} registros</span>
                    </h3>
                    <div class="card-tools">
                        <div class="btn-group">
                            <a href="{{ route('admin.activity-logs.dashboard') }}" class="btn btn-success btn-sm" data-toggle="tooltip" title="Dashboard en tiempo real">
                                <i class="fas fa-tachometer-alt"></i> Dashboard
                            </a>
                            <a href="{{ route('admin.activity-logs.active-sessions') }}" class="btn btn-warning btn-sm" data-toggle="tooltip" title="Sesiones activas">
                                <i class="fas fa-users"></i> Sesiones
                            </a>
                            <a href="{{ route('admin.activity-logs.security-events') }}" class="btn btn-danger btn-sm" data-toggle="tooltip" title="Eventos de seguridad">
                                <i class="fas fa-shield-alt"></i> Seguridad
                            </a>
                            <a href="{{ route('admin.activity-logs.export') }}{{ request()->getQueryString() ? '?' . request()->getQueryString() : '' }}" class="btn btn-info btn-sm" data-toggle="tooltip" title="Exportar a CSV">
                                <i class="fas fa-download"></i> Exportar
                            </a>
                            <button id="print-button" class="btn btn-secondary btn-sm" data-toggle="tooltip" title="Imprimir registro">
                                <i class="fas fa-print"></i> Imprimir
                            </button>
                        </div>
                    </div>
                </div>
                <div class="card-body">
                    @if(session('status'))
                        <div class="alert alert-success alert-dismissible">
                            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">×</button>
                            <h5><i class="icon fas fa-check"></i> ¡Éxito!</h5>
                            {{ session('status') }}
                        </div>
                    @endif

                    <div class="table-responsive">
                        <table id="activity-logs-table" class="table table-bordered table-striped table-hover">
                            <thead class="thead-dark">
                                <tr>
                                    <th><i class="fas fa-user"></i> Usuario</th>
                                    <th><i class="fas fa-cog"></i> Acción</th>
                                    <th><i class="fas fa-cube"></i> Módulo</th>
                                    <th><i class="fas fa-info-circle"></i> Detalles</th>
                                    <th><i class="fas fa-globe"></i> IP / Dispositivo</th>
                                    <th><i class="fas fa-clock"></i> Fecha y Hora</th>
                                    <th><i class="fas fa-shield-alt"></i> Estado</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($activities as $activity)
                                    <tr class="{{ $activity->is_suspicious ? 'table-warning' : '' }}">
                                        <td>
                                            <div class="d-flex align-items-center">
                                                <div class="user-avatar mr-2">
                                                    @if($activity->user)
                                                        <img src="https://ui-avatars.com/api/?name={{ urlencode($activity->user->name) }}&size=32&background=007bff&color=fff"
                                                             class="img-circle" alt="Avatar" width="32" height="32">
                                                    @else
                                                        <i class="fas fa-user-slash text-muted"></i>
                                                    @endif
                                                </div>
                                                <div>
                                                    <strong>{{ $activity->user->name ?? 'Usuario eliminado' }}</strong>
                                                    @if($activity->role_name)
                                                        <br><small class="text-muted">{{ $activity->role_name }}</small>
                                                    @endif
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            @php
                                                $actionMapping = [
                                                    'create' => ['name' => 'Creación', 'icon' => 'fas fa-plus', 'class' => 'badge-success'],
                                                    'update' => ['name' => 'Actualización', 'icon' => 'fas fa-edit', 'class' => 'badge-warning'],
                                                    'delete' => ['name' => 'Eliminación', 'icon' => 'fas fa-trash', 'class' => 'badge-danger'],
                                                    'view' => ['name' => 'Visualización', 'icon' => 'fas fa-eye', 'class' => 'badge-info'],
                                                    'list' => ['name' => 'Listar', 'icon' => 'fas fa-list', 'class' => 'badge-secondary'],
                                                    'edit_form' => ['name' => 'Form. Edición', 'icon' => 'fas fa-edit', 'class' => 'badge-warning'],
                                                    'create_form' => ['name' => 'Form. Creación', 'icon' => 'fas fa-plus', 'class' => 'badge-success'],
                                                    'login' => ['name' => 'Inicio Sesión', 'icon' => 'fas fa-sign-in-alt', 'class' => 'badge-primary'],
                                                    'logout' => ['name' => 'Cierre Sesión', 'icon' => 'fas fa-sign-out-alt', 'class' => 'badge-secondary'],
                                                    'details' => ['name' => 'Detalles', 'icon' => 'fas fa-info', 'class' => 'badge-info']
                                                ];
                                                $actionInfo = $actionMapping[$activity->action_type] ?? ['name' => ucfirst($activity->action_type), 'icon' => 'fas fa-cog', 'class' => 'badge-secondary'];
                                            @endphp
                                            <span class="badge {{ $actionInfo['class'] }}">
                                                <i class="{{ $actionInfo['icon'] }}"></i> {{ $actionInfo['name'] }}
                                            </span>
                                            @if($activity->sub_action)
                                                <br><small class="text-muted">{{ $activity->sub_action }}</small>
                                            @endif
                                        </td>
                                        <td>
                                            @php
                                                $moduleName = $activity->module ?? $activity->entity_type;
                                                $moduleClass = 'badge-secondary';
                                                $moduleIcon = 'fas fa-cube';

                                                switch($moduleName) {
                                                    case 'Usuarios':
                                                        $moduleClass = 'badge-purple';
                                                        $moduleIcon = 'fas fa-users';
                                                        break;
                                                    case 'Vehículos':
                                                        $moduleClass = 'badge-success';
                                                        $moduleIcon = 'fas fa-car';
                                                        break;
                                                    case 'Insumos':
                                                        $moduleClass = 'badge-warning';
                                                        $moduleIcon = 'fas fa-boxes';
                                                        break;
                                                    case 'Facturas':
                                                        $moduleClass = 'badge-primary';
                                                        $moduleIcon = 'fas fa-file-invoice';
                                                        break;
                                                    case 'Documentos':
                                                        $moduleClass = 'badge-info';
                                                        $moduleIcon = 'fas fa-file-alt';
                                                        break;
                                                    case 'Autenticación':
                                                        $moduleClass = 'badge-dark';
                                                        $moduleIcon = 'fas fa-shield-alt';
                                                        break;
                                                }
                                            @endphp
                                            <span class="badge {{ $moduleClass }}">
                                                <i class="{{ $moduleIcon }}"></i> {{ $moduleName }}
                                            </span>
                                            @if($activity->entity_id)
                                                <br><small class="text-muted">ID: {{ $activity->entity_id }}</small>
                                            @endif
                                        </td>
                                        <td>
                                            <div class="activity-details">
                                                <span class="text-sm" title="{{ $activity->details }}">
                                                    {{ Str::limit($activity->details, 60) ?? '-' }}
                                                </span>
                                                @if($activity->duration_ms)
                                                    <br><small class="text-muted">
                                                        <i class="fas fa-stopwatch"></i> {{ number_format($activity->duration_ms, 2) }}ms
                                                    </small>
                                                @endif
                                            </div>
                                        </td>
                                        <td>
                                            <div class="device-info">
                                                <strong>{{ $activity->ip_address }}</strong>
                                                @if($activity->device_type)
                                                    <br><small class="text-muted">
                                                        @if($activity->device_type == 'mobile')
                                                            <i class="fas fa-mobile-alt"></i>
                                                        @elseif($activity->device_type == 'tablet')
                                                            <i class="fas fa-tablet-alt"></i>
                                                        @else
                                                            <i class="fas fa-desktop"></i>
                                                        @endif
                                                        {{ ucfirst($activity->device_type) }}
                                                    </small>
                                                @endif
                                                @if($activity->browser)
                                                    <br><small class="text-muted" title="{{ $activity->browser }}">
                                                        {{ Str::limit($activity->browser, 20) }}
                                                    </small>
                                                @endif
                                            </div>
                                        </td>
                                        <td>
                                            <div class="timestamp">
                                                <strong>{{ $activity->action_time->format('d/m/Y') }}</strong>
                                                <br><small class="text-muted">{{ $activity->action_time->format('H:i:s') }}</small>
                                                <br><small class="text-muted">{{ $activity->action_time->diffForHumans() }}</small>
                                            </div>
                                        </td>
                                        <td>
                                            <div class="status-indicators">
                                                @if($activity->status == 'success')
                                                    <span class="badge badge-success">
                                                        <i class="fas fa-check"></i> Éxito
                                                    </span>
                                                @elseif($activity->status == 'failed')
                                                    <span class="badge badge-danger">
                                                        <i class="fas fa-times"></i> Error
                                                    </span>
                                                @else
                                                    <span class="badge badge-secondary">
                                                        <i class="fas fa-question"></i> {{ ucfirst($activity->status) }}
                                                    </span>
                                                @endif

                                                @if($activity->is_suspicious)
                                                    <br><span class="badge badge-warning mt-1">
                                                        <i class="fas fa-exclamation-triangle"></i> Sospechoso
                                                    </span>
                                                @endif

                                                @if($activity->session_id)
                                                    <br><small class="text-muted mt-1" title="Session ID: {{ $activity->session_id }}">
                                                        <i class="fas fa-fingerprint"></i> {{ Str::limit($activity->session_id, 8) }}
                                                    </small>
                                                @endif
                                            </div>
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>

                    <!-- Paginación -->
                    <div class="d-flex justify-content-between align-items-center mt-3">
                        <div>
                            <small class="text-muted">
                                Mostrando {{ $activities->firstItem() }} a {{ $activities->lastItem() }}
                                de {{ $activities->total() }} registros
                            </small>
                        </div>
                        <div>
                            {{ $activities->appends(request()->query())->links() }}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    @push('styles')
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/select2-bootstrap4-theme@1.0.0/dist/select2-bootstrap4.min.css">
    <style>
        .badge-purple {
            color: #fff;
            background-color: #6f42c1;
        }
        .badge-indigo {
            color: #fff;
            background-color: #6610f2;
        }
        .badge-orange {
            color: #212529;
            background-color: #fd7e14;
        }
        .table-hover tbody tr:hover {
            background-color: rgba(0,123,255,.075);
        }
        .activity-details {
            max-width: 200px;
        }
        .device-info {
            max-width: 150px;
        }
        .timestamp {
            min-width: 120px;
        }
        .status-indicators {
            min-width: 100px;
        }
        .user-avatar img {
            border: 2px solid #dee2e6;
        }
        .small-box .icon {
            transition: all 0.3s ease;
        }
        .small-box:hover .icon {
            transform: scale(1.1);
        }
        .card.collapsed-card .card-body {
            display: none;
        }
        .real-time-indicator {
            animation: pulse 2s infinite;
        }
        @keyframes pulse {
            0% { opacity: 1; }
            50% { opacity: 0.5; }
            100% { opacity: 1; }
        }
    </style>
    @endpush

    @push('scripts')
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script>
        $(document).ready(function() {
            // Inicializar Select2
            $('.select2').select2({
                theme: 'bootstrap4',
                placeholder: 'Seleccionar...',
                allowClear: true
            });

            // Inicializar DataTable con configuración avanzada
            $('#activity-logs-table').DataTable({
                responsive: true,
                autoWidth: false,
                processing: true,
                language: {
                    url: '{{ asset('js/datatables/i18n/es-ES.json') }}',
                },
                columnDefs: [
                    { responsivePriority: 1, targets: 0 }, // Usuario
                    { responsivePriority: 2, targets: 1 }, // Acción
                    { responsivePriority: 3, targets: 5 }, // Fecha
                    { orderable: false, targets: [3, 6] }, // Detalles y Estado no ordenables
                ],
                dom: 'Blfrtip',
                buttons: [
                    {
                        extend: 'excel',
                        text: '<i class="fas fa-file-excel"></i> Excel',
                        className: 'btn btn-success btn-sm'
                    },
                    {
                        extend: 'pdf',
                        text: '<i class="fas fa-file-pdf"></i> PDF',
                        className: 'btn btn-danger btn-sm'
                    },
                    {
                        extend: 'copy',
                        text: '<i class="fas fa-copy"></i> Copiar',
                        className: 'btn btn-info btn-sm'
                    }
                ],
                lengthMenu: [[25, 50, 100, 250, -1], [25, 50, 100, 250, "Todos"]],
                pageLength: 25,
                order: [[5, 'desc']], // Ordenar por fecha descendente
                drawCallback: function() {
                    // Reinicializar tooltips después de cada redibujado
                    $('[data-toggle="tooltip"]').tooltip();
                }
            });

            // Inicializar tooltips
            $('[data-toggle="tooltip"]').tooltip();

            // Auto-refresh cada 30 segundos si no hay filtros aplicados
            @if(!request()->hasAny(['user_id', 'action_type', 'module', 'ip_address', 'date_from', 'date_to', 'suspicious_only']))
            setInterval(function() {
                // Solo refrescar si la página está visible
                if (!document.hidden) {
                    location.reload();
                }
            }, 30000);
            @endif

            // Función de impresión simplificada
            $('#print-button').on('click', function() {
                Swal.fire({
                    title: 'Preparando reporte...',
                    text: 'Generando documento para impresión',
                    icon: 'info',
                    showConfirmButton: false,
                    allowOutsideClick: false,
                    timer: 1500
                }).then(() => {
                    window.print();
                });
            });

            // Filtros en tiempo real
            $('#filter-form select, #filter-form input').on('change', function() {
                if ($(this).attr('type') !== 'date') {
                    $('#filter-form').submit();
                }
            });

            // Indicador de tiempo real
            function updateTimeIndicators() {
                $('.timestamp small:last-child').each(function() {
                    const timestamp = $(this).data('timestamp');
                    if (timestamp) {
                        $(this).text(moment(timestamp).fromNow());
                    }
                });
            }

            // Actualizar indicadores cada minuto
            setInterval(updateTimeIndicators, 60000);
        });
    </script>
    @endpush
</x-adminlte-layout>