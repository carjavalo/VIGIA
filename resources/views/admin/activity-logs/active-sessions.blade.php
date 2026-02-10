<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">
            <i class="fas fa-users"></i> Sesiones Activas
            <span class="badge badge-success ml-2">{{ $sessions->count() }} activas</span>
        </h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.activity-logs.dashboard') }}">Dashboard</a></li>
        <li class="breadcrumb-item"><a href="{{ route('admin.activity-logs.index') }}">Actividades</a></li>
        <li class="breadcrumb-item active">Sesiones Activas</li>
    </x-slot>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-users"></i> Gestión de Sesiones Activas
                        <span class="real-time-indicator badge badge-success ml-2">TIEMPO REAL</span>
                    </h3>
                    <div class="card-tools">
                        <button type="button" class="btn btn-tool" id="refresh-sessions">
                            <i class="fas fa-sync-alt"></i>
                        </button>
                    </div>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-striped table-hover">
                            <thead class="thead-dark">
                                <tr>
                                    <th><i class="fas fa-user"></i> Usuario</th>
                                    <th><i class="fas fa-globe"></i> Ubicación</th>
                                    <th><i class="fas fa-desktop"></i> Dispositivo</th>
                                    <th><i class="fas fa-clock"></i> Duración</th>
                                    <th><i class="fas fa-heartbeat"></i> Estado</th>
                                    <th><i class="fas fa-cogs"></i> Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                @forelse($sessions as $session)
                                <tr id="session-{{ $session->id }}">
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <img src="https://ui-avatars.com/api/?name={{ urlencode($session->user->name) }}&size=40&background=007bff&color=fff" 
                                                 class="img-circle mr-3" width="40" height="40">
                                            <div>
                                                <strong>{{ $session->user->name }}</strong>
                                                <br><small class="text-muted">{{ $session->user->role->nombre ?? 'Sin rol' }}</small>
                                                <br><small class="text-muted">ID: {{ $session->user->id }}</small>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="location-info">
                                            <strong>{{ $session->ip_address }}</strong>
                                            @if($session->location)
                                                <br><small class="text-muted">
                                                    <i class="fas fa-map-marker-alt"></i> {{ $session->location }}
                                                </small>
                                            @endif
                                            <br><small class="text-muted" title="{{ $session->user_agent }}">
                                                {{ Str::limit($session->user_agent, 30) }}
                                            </small>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="device-info">
                                            <div class="mb-1">
                                                @if($session->device_type == 'mobile')
                                                    <i class="fas fa-mobile-alt text-success"></i>
                                                @elseif($session->device_type == 'tablet')
                                                    <i class="fas fa-tablet-alt text-info"></i>
                                                @else
                                                    <i class="fas fa-desktop text-primary"></i>
                                                @endif
                                                <strong>{{ ucfirst($session->device_type) }}</strong>
                                            </div>
                                            @if($session->browser)
                                                <small class="text-muted">
                                                    <i class="fab fa-chrome"></i> {{ $session->browser }}
                                                </small>
                                            @endif
                                            @if($session->platform)
                                                <br><small class="text-muted">
                                                    <i class="fas fa-laptop"></i> {{ $session->platform }}
                                                </small>
                                            @endif
                                        </div>
                                    </td>
                                    <td>
                                        <div class="duration-info">
                                            <strong>{{ $session->duration_formatted }}</strong>
                                            <br><small class="text-muted">
                                                Inicio: {{ $session->login_at->format('H:i:s') }}
                                            </small>
                                            <br><small class="text-muted">
                                                Última: {{ $session->last_activity->diffForHumans() }}
                                            </small>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="status-indicators">
                                            @if($session->is_online)
                                                <span class="badge badge-success">
                                                    <i class="fas fa-circle"></i> En línea
                                                </span>
                                            @else
                                                <span class="badge badge-warning">
                                                    <i class="fas fa-circle"></i> Inactivo
                                                </span>
                                            @endif
                                            
                                            @if($session->last_activity->diffInMinutes(now()) > 30)
                                                <br><span class="badge badge-secondary mt-1">
                                                    <i class="fas fa-clock"></i> Inactivo
                                                </span>
                                            @endif
                                            
                                            <br><small class="text-muted mt-1">
                                                Session: {{ Str::limit($session->session_id, 8) }}
                                            </small>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="btn-group-vertical">
                                            <button class="btn btn-sm btn-info view-session-details" 
                                                    data-session-id="{{ $session->id }}"
                                                    data-toggle="tooltip" 
                                                    title="Ver detalles de la sesión">
                                                <i class="fas fa-eye"></i>
                                            </button>
                                            
                                            @if($session->user_id !== auth()->id())
                                            <button class="btn btn-sm btn-warning force-logout" 
                                                    data-session-id="{{ $session->id }}"
                                                    data-user-name="{{ $session->user->name }}"
                                                    data-toggle="tooltip" 
                                                    title="Forzar cierre de sesión">
                                                <i class="fas fa-sign-out-alt"></i>
                                            </button>
                                            @endif
                                            
                                            <button class="btn btn-sm btn-secondary view-user-activities" 
                                                    data-user-id="{{ $session->user_id }}"
                                                    data-toggle="tooltip" 
                                                    title="Ver actividades del usuario">
                                                <i class="fas fa-history"></i>
                                            </button>
                                        </div>
                                    </td>
                                </tr>
                                @empty
                                <tr>
                                    <td colspan="6" class="text-center py-4">
                                        <div class="text-muted">
                                            <i class="fas fa-users fa-3x mb-3"></i>
                                            <h5>No hay sesiones activas</h5>
                                            <p>Actualmente no hay usuarios conectados al sistema.</p>
                                        </div>
                                    </td>
                                </tr>
                                @endforelse
                            </tbody>
                        </table>
                    </div>
                </div>
                @if($sessions->count() > 0)
                <div class="card-footer">
                    <div class="row">
                        <div class="col-sm-6">
                            <small class="text-muted">
                                Total de sesiones activas: <strong>{{ $sessions->count() }}</strong>
                            </small>
                        </div>
                        <div class="col-sm-6 text-right">
                            <small class="text-muted">
                                Última actualización: <span id="last-update">{{ now()->format('H:i:s') }}</span>
                            </small>
                        </div>
                    </div>
                </div>
                @endif
            </div>
        </div>
    </div>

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
        .location-info, .device-info, .duration-info, .status-indicators {
            min-width: 120px;
        }
        .table td {
            vertical-align: middle;
        }
    </style>
    @endpush

    @push('scripts')
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script>
        $(document).ready(function() {
            // Inicializar tooltips
            $('[data-toggle="tooltip"]').tooltip();
            
            // Auto-refresh cada 15 segundos
            setInterval(function() {
                if (!document.hidden) {
                    location.reload();
                }
            }, 15000);
            
            // Refresh manual
            $('#refresh-sessions').on('click', function() {
                $(this).find('i').addClass('fa-spin');
                location.reload();
            });
            
            // Forzar cierre de sesión
            $('.force-logout').on('click', function() {
                const sessionId = $(this).data('session-id');
                const userName = $(this).data('user-name');
                
                Swal.fire({
                    title: '¿Forzar cierre de sesión?',
                    text: `¿Está seguro de que desea cerrar la sesión de ${userName}?`,
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#d33',
                    cancelButtonColor: '#3085d6',
                    confirmButtonText: 'Sí, cerrar sesión',
                    cancelButtonText: 'Cancelar'
                }).then((result) => {
                    if (result.isConfirmed) {
                        $.post('{{ route("admin.activity-logs.force-logout") }}', {
                            session_id: sessionId,
                            _token: '{{ csrf_token() }}'
                        }).done(function() {
                            $(`#session-${sessionId}`).fadeOut();
                            Swal.fire('Sesión cerrada', 'La sesión ha sido cerrada exitosamente', 'success');
                        }).fail(function() {
                            Swal.fire('Error', 'No se pudo cerrar la sesión', 'error');
                        });
                    }
                });
            });
            
            // Ver actividades del usuario
            $('.view-user-activities').on('click', function() {
                const userId = $(this).data('user-id');
                window.open(`{{ route('admin.activity-logs.index') }}?user_id=${userId}`, '_blank');
            });
            
            // Ver detalles de la sesión
            $('.view-session-details').on('click', function() {
                const sessionId = $(this).data('session-id');
                
                Swal.fire({
                    title: 'Detalles de la Sesión',
                    html: `
                        <div class="text-left">
                            <p><strong>ID de Sesión:</strong> ${sessionId}</p>
                            <p><strong>Estado:</strong> Activa</p>
                            <p>Cargando más detalles...</p>
                        </div>
                    `,
                    width: 600,
                    showCloseButton: true,
                    showConfirmButton: false
                });
            });
            
            // Actualizar timestamp
            setInterval(function() {
                $('#last-update').text(new Date().toLocaleTimeString());
            }, 1000);
        });
    </script>
    @endpush
</x-adminlte-layout>
