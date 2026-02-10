<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">
            <i class="fas fa-tachometer-alt"></i> Dashboard de Monitoreo en Tiempo Real
            <span class="badge badge-success real-time-indicator ml-2">LIVE</span>
        </h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.activity-logs.index') }}">Actividades</a></li>
        <li class="breadcrumb-item active">Dashboard</li>
    </x-slot>

    <!-- Estadísticas en Tiempo Real -->
    <div class="row mb-4">
        <div class="col-lg-3 col-6">
            <div class="small-box bg-info">
                <div class="inner">
                    <h3 id="active-sessions-count">{{ $activeSessions->count() }}</h3>
                    <p>Sesiones Activas</p>
                </div>
                <div class="icon">
                    <i class="fas fa-users"></i>
                </div>
                <a href="{{ route('admin.activity-logs.active-sessions') }}" class="small-box-footer">
                    Ver detalles <i class="fas fa-arrow-circle-right"></i>
                </a>
            </div>
        </div>
        <div class="col-lg-3 col-6">
            <div class="small-box bg-success">
                <div class="inner">
                    <h3 id="recent-activities-count">{{ $recentActivities->count() }}</h3>
                    <p>Actividades (24h)</p>
                </div>
                <div class="icon">
                    <i class="fas fa-chart-line"></i>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-6">
            <div class="small-box bg-warning">
                <div class="inner">
                    <h3 id="security-events-count">{{ $securityEvents->count() }}</h3>
                    <p>Eventos de Seguridad</p>
                </div>
                <div class="icon">
                    <i class="fas fa-shield-alt"></i>
                </div>
                <a href="{{ route('admin.activity-logs.security-events') }}" class="small-box-footer">
                    Ver eventos <i class="fas fa-arrow-circle-right"></i>
                </a>
            </div>
        </div>
        <div class="col-lg-3 col-6">
            <div class="small-box bg-danger">
                <div class="inner">
                    <h3 id="top-users-count">{{ $topUsers->count() }}</h3>
                    <p>Usuarios Más Activos</p>
                </div>
                <div class="icon">
                    <i class="fas fa-user-friends"></i>
                </div>
            </div>
        </div>
    </div>

    <div class="row">
        <!-- Actividades Recientes -->
        <div class="col-lg-8">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-clock"></i> Actividades Recientes (Últimas 24 horas)
                    </h3>
                    <div class="card-tools">
                        <button type="button" class="btn btn-tool" id="refresh-activities">
                            <i class="fas fa-sync-alt"></i>
                        </button>
                    </div>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive" style="max-height: 400px;">
                        <table class="table table-striped table-sm">
                            <thead class="thead-dark sticky-top">
                                <tr>
                                    <th>Usuario</th>
                                    <th>Acción</th>
                                    <th>Módulo</th>
                                    <th>Tiempo</th>
                                </tr>
                            </thead>
                            <tbody id="recent-activities-tbody">
                                @foreach($recentActivities as $activity)
                                <tr>
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <img src="https://ui-avatars.com/api/?name={{ urlencode($activity->user->name ?? 'Usuario') }}&size=24&background=007bff&color=fff" 
                                                 class="img-circle mr-2" width="24" height="24">
                                            <span>{{ $activity->user->name ?? 'Usuario eliminado' }}</span>
                                        </div>
                                    </td>
                                    <td>
                                        <span class="badge badge-{{ $activity->action_type == 'create' ? 'success' : ($activity->action_type == 'update' ? 'warning' : ($activity->action_type == 'delete' ? 'danger' : 'info')) }}">
                                            {{ ucfirst($activity->action_type) }}
                                        </span>
                                    </td>
                                    <td>{{ $activity->module ?? $activity->entity_type }}</td>
                                    <td>
                                        <small class="text-muted">{{ $activity->created_at->diffForHumans() }}</small>
                                    </td>
                                </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <!-- Sesiones Activas -->
        <div class="col-lg-4">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-users"></i> Sesiones Activas
                    </h3>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive" style="max-height: 400px;">
                        <table class="table table-sm">
                            <tbody id="active-sessions-tbody">
                                @foreach($activeSessions as $session)
                                <tr>
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <div class="mr-2">
                                                @if($session->is_online)
                                                    <span class="badge badge-success badge-pill">●</span>
                                                @else
                                                    <span class="badge badge-secondary badge-pill">●</span>
                                                @endif
                                            </div>
                                            <div>
                                                <strong>{{ $session->user->name }}</strong>
                                                <br><small class="text-muted">{{ $session->ip_address }}</small>
                                                <br><small class="text-muted">
                                                    @if($session->device_type == 'mobile')
                                                        <i class="fas fa-mobile-alt"></i>
                                                    @elseif($session->device_type == 'tablet')
                                                        <i class="fas fa-tablet-alt"></i>
                                                    @else
                                                        <i class="fas fa-desktop"></i>
                                                    @endif
                                                    {{ $session->duration_formatted }}
                                                </small>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="row mt-4">
        <!-- Gráfico de Actividad por Hora -->
        <div class="col-lg-8">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-chart-bar"></i> Actividad por Hora (Últimas 24h)
                    </h3>
                </div>
                <div class="card-body">
                    <canvas id="hourlyActivityChart" height="100"></canvas>
                </div>
            </div>
        </div>

        <!-- Top Usuarios Más Activos -->
        <div class="col-lg-4">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-trophy"></i> Usuarios Más Activos (7 días)
                    </h3>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-sm">
                            <tbody>
                                @foreach($topUsers as $index => $userActivity)
                                <tr>
                                    <td>
                                        <span class="badge badge-{{ $index < 3 ? 'warning' : 'secondary' }}">
                                            #{{ $index + 1 }}
                                        </span>
                                    </td>
                                    <td>
                                        <strong>{{ $userActivity->user->name ?? 'Usuario eliminado' }}</strong>
                                        <br><small class="text-muted">{{ $userActivity->user->role->nombre ?? 'Sin rol' }}</small>
                                    </td>
                                    <td class="text-right">
                                        <span class="badge badge-primary">{{ $userActivity->activity_count }}</span>
                                    </td>
                                </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Eventos de Seguridad -->
    @if($securityEvents->count() > 0)
    <div class="row mt-4">
        <div class="col-12">
            <div class="card border-warning">
                <div class="card-header bg-warning">
                    <h3 class="card-title">
                        <i class="fas fa-exclamation-triangle"></i> Eventos de Seguridad No Resueltos
                    </h3>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th>Tipo</th>
                                    <th>Usuario</th>
                                    <th>Descripción</th>
                                    <th>Severidad</th>
                                    <th>Fecha</th>
                                    <th>Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($securityEvents as $event)
                                <tr>
                                    <td>
                                        <span class="badge badge-dark">{{ $event->event_type }}</span>
                                    </td>
                                    <td>{{ $event->user->name ?? 'N/A' }}</td>
                                    <td>{{ Str::limit($event->description, 50) }}</td>
                                    <td>
                                        <span class="badge badge-{{ $event->severity_color }}">
                                            <i class="{{ $event->severity_icon }}"></i> {{ ucfirst($event->severity) }}
                                        </span>
                                    </td>
                                    <td>{{ $event->created_at->diffForHumans() }}</td>
                                    <td>
                                        <button class="btn btn-sm btn-success resolve-event" data-event-id="{{ $event->id }}">
                                            <i class="fas fa-check"></i> Resolver
                                        </button>
                                    </td>
                                </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    @endif

    @push('styles')
    <style>
        .real-time-indicator {
            animation: pulse 2s infinite;
        }
        @keyframes pulse {
            0% { opacity: 1; }
            50% { opacity: 0.5; }
            100% { opacity: 1; }
        }
        .sticky-top {
            position: sticky;
            top: 0;
            z-index: 10;
        }
    </style>
    @endpush

    @push('scripts')
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script>
        $(document).ready(function() {
            // Configurar gráfico de actividad por hora
            const ctx = document.getElementById('hourlyActivityChart').getContext('2d');
            const hourlyData = @json($hourlyStats);
            
            // Preparar datos para el gráfico
            const hours = Array.from({length: 24}, (_, i) => i);
            const activityCounts = hours.map(hour => {
                const found = hourlyData.find(item => item.hour == hour);
                return found ? found.count : 0;
            });
            
            new Chart(ctx, {
                type: 'line',
                data: {
                    labels: hours.map(h => h + ':00'),
                    datasets: [{
                        label: 'Actividades',
                        data: activityCounts,
                        borderColor: 'rgb(75, 192, 192)',
                        backgroundColor: 'rgba(75, 192, 192, 0.2)',
                        tension: 0.1
                    }]
                },
                options: {
                    responsive: true,
                    scales: {
                        y: {
                            beginAtZero: true
                        }
                    }
                }
            });
            
            // Auto-refresh cada 30 segundos
            setInterval(function() {
                if (!document.hidden) {
                    location.reload();
                }
            }, 30000);
            
            // Resolver eventos de seguridad
            $('.resolve-event').on('click', function() {
                const eventId = $(this).data('event-id');
                
                Swal.fire({
                    title: '¿Resolver evento?',
                    text: 'Marcar este evento de seguridad como resuelto',
                    icon: 'question',
                    showCancelButton: true,
                    confirmButtonText: 'Sí, resolver',
                    cancelButtonText: 'Cancelar'
                }).then((result) => {
                    if (result.isConfirmed) {
                        $.post('{{ route("admin.activity-logs.resolve-security-event") }}', {
                            event_id: eventId,
                            _token: '{{ csrf_token() }}'
                        }).done(function() {
                            $(this).closest('tr').fadeOut();
                            Swal.fire('Resuelto', 'El evento ha sido marcado como resuelto', 'success');
                        }).fail(function() {
                            Swal.fire('Error', 'No se pudo resolver el evento', 'error');
                        });
                    }
                });
            });
        });
    </script>
    @endpush
</x-adminlte-layout>
