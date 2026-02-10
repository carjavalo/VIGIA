<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">
            <i class="fas fa-shield-alt"></i> Eventos de Seguridad
            <span class="badge badge-danger ml-2">{{ $events->where('resolved', false)->count() }} sin resolver</span>
        </h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.activity-logs.dashboard') }}">Dashboard</a></li>
        <li class="breadcrumb-item"><a href="{{ route('admin.activity-logs.index') }}">Actividades</a></li>
        <li class="breadcrumb-item active">Eventos de Seguridad</li>
    </x-slot>

    <div class="row mb-3">
        <div class="col-lg-3 col-6">
            <div class="small-box bg-danger">
                <div class="inner">
                    <h3>{{ $events->where('severity', 'critical')->count() }}</h3>
                    <p>Críticos</p>
                </div>
                <div class="icon">
                    <i class="fas fa-skull-crossbones"></i>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-6">
            <div class="small-box bg-warning">
                <div class="inner">
                    <h3>{{ $events->where('severity', 'high')->count() }}</h3>
                    <p>Altos</p>
                </div>
                <div class="icon">
                    <i class="fas fa-exclamation-circle"></i>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-6">
            <div class="small-box bg-info">
                <div class="inner">
                    <h3>{{ $events->where('severity', 'medium')->count() }}</h3>
                    <p>Medios</p>
                </div>
                <div class="icon">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-6">
            <div class="small-box bg-success">
                <div class="inner">
                    <h3>{{ $events->where('severity', 'low')->count() }}</h3>
                    <p>Bajos</p>
                </div>
                <div class="icon">
                    <i class="fas fa-info-circle"></i>
                </div>
            </div>
        </div>
    </div>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-shield-alt"></i> Gestión de Eventos de Seguridad
                    </h3>
                    <div class="card-tools">
                        <div class="btn-group">
                            <button type="button" class="btn btn-sm btn-primary" id="filter-unresolved">
                                <i class="fas fa-filter"></i> Sin resolver
                            </button>
                            <button type="button" class="btn btn-sm btn-secondary" id="filter-all">
                                <i class="fas fa-list"></i> Todos
                            </button>
                        </div>
                    </div>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-striped table-hover" id="security-events-table">
                            <thead class="thead-dark">
                                <tr>
                                    <th><i class="fas fa-exclamation-triangle"></i> Severidad</th>
                                    <th><i class="fas fa-tag"></i> Tipo</th>
                                    <th><i class="fas fa-user"></i> Usuario</th>
                                    <th><i class="fas fa-info-circle"></i> Descripción</th>
                                    <th><i class="fas fa-globe"></i> IP / Ubicación</th>
                                    <th><i class="fas fa-clock"></i> Fecha</th>
                                    <th><i class="fas fa-check-circle"></i> Estado</th>
                                    <th><i class="fas fa-cogs"></i> Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($events as $event)
                                <tr class="event-row {{ $event->resolved ? 'resolved' : 'unresolved' }}" data-event-id="{{ $event->id }}">
                                    <td>
                                        <span class="badge badge-{{ $event->severity_color }} badge-lg">
                                            <i class="{{ $event->severity_icon }}"></i>
                                            {{ strtoupper($event->severity) }}
                                        </span>
                                    </td>
                                    <td>
                                        <span class="badge badge-dark">
                                            {{ str_replace('_', ' ', ucwords($event->event_type, '_')) }}
                                        </span>
                                    </td>
                                    <td>
                                        @if($event->user)
                                            <div class="d-flex align-items-center">
                                                <img src="https://ui-avatars.com/api/?name={{ urlencode($event->user->name) }}&size=32&background=007bff&color=fff" 
                                                     class="img-circle mr-2" width="32" height="32">
                                                <div>
                                                    <strong>{{ $event->user->name }}</strong>
                                                    <br><small class="text-muted">{{ $event->user->role->nombre ?? 'Sin rol' }}</small>
                                                </div>
                                            </div>
                                        @else
                                            <span class="text-muted">
                                                <i class="fas fa-user-slash"></i> Usuario desconocido
                                            </span>
                                        @endif
                                    </td>
                                    <td>
                                        <div class="event-description">
                                            <span title="{{ $event->description }}">
                                                {{ Str::limit($event->description, 60) }}
                                            </span>
                                            @if($event->event_data && count($event->event_data) > 0)
                                                <br><small class="text-muted">
                                                    <i class="fas fa-info-circle"></i> 
                                                    <a href="#" class="view-event-data" data-event-data="{{ json_encode($event->event_data) }}">
                                                        Ver datos adicionales
                                                    </a>
                                                </small>
                                            @endif
                                        </div>
                                    </td>
                                    <td>
                                        <div class="location-info">
                                            <strong>{{ $event->ip_address }}</strong>
                                            <br><small class="text-muted" title="{{ $event->user_agent }}">
                                                {{ Str::limit($event->user_agent, 30) }}
                                            </small>
                                        </div>
                                    </td>
                                    <td>
                                        <div class="timestamp">
                                            <strong>{{ $event->created_at->format('d/m/Y') }}</strong>
                                            <br><small class="text-muted">{{ $event->created_at->format('H:i:s') }}</small>
                                            <br><small class="text-muted">{{ $event->created_at->diffForHumans() }}</small>
                                        </div>
                                    </td>
                                    <td>
                                        @if($event->resolved)
                                            <span class="badge badge-success">
                                                <i class="fas fa-check"></i> Resuelto
                                            </span>
                                            @if($event->resolvedBy)
                                                <br><small class="text-muted">
                                                    Por: {{ $event->resolvedBy->name }}
                                                </small>
                                                <br><small class="text-muted">
                                                    {{ $event->resolved_at->diffForHumans() }}
                                                </small>
                                            @endif
                                        @else
                                            <span class="badge badge-warning">
                                                <i class="fas fa-clock"></i> Pendiente
                                            </span>
                                        @endif
                                    </td>
                                    <td>
                                        <div class="btn-group-vertical">
                                            @if(!$event->resolved)
                                                <button class="btn btn-sm btn-success resolve-event" 
                                                        data-event-id="{{ $event->id }}"
                                                        data-toggle="tooltip" 
                                                        title="Marcar como resuelto">
                                                    <i class="fas fa-check"></i>
                                                </button>
                                            @endif
                                            
                                            <button class="btn btn-sm btn-info view-event-details" 
                                                    data-event-id="{{ $event->id }}"
                                                    data-toggle="tooltip" 
                                                    title="Ver detalles completos">
                                                <i class="fas fa-eye"></i>
                                            </button>
                                            
                                            @if($event->user)
                                                <button class="btn btn-sm btn-secondary view-user-activities" 
                                                        data-user-id="{{ $event->user_id }}"
                                                        data-toggle="tooltip" 
                                                        title="Ver actividades del usuario">
                                                    <i class="fas fa-history"></i>
                                                </button>
                                            @endif
                                        </div>
                                    </td>
                                </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                </div>
                <div class="card-footer">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <small class="text-muted">
                                Mostrando {{ $events->firstItem() }} a {{ $events->lastItem() }} 
                                de {{ $events->total() }} eventos
                            </small>
                        </div>
                        <div>
                            {{ $events->links() }}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    @push('styles')
    <style>
        .badge-lg {
            font-size: 0.9em;
            padding: 0.5em 0.75em;
        }
        .event-row.resolved {
            opacity: 0.7;
        }
        .event-description {
            max-width: 250px;
        }
        .location-info, .timestamp {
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
            
            // Inicializar DataTable
            const table = $('#security-events-table').DataTable({
                responsive: true,
                autoWidth: false,
                language: {
                    url: '{{ asset('js/datatables/i18n/es-ES.json') }}',
                },
                order: [[5, 'desc']], // Ordenar por fecha descendente
                pageLength: 25,
                columnDefs: [
                    { orderable: false, targets: [7] }, // Acciones no ordenables
                ]
            });
            
            // Filtros
            $('#filter-unresolved').on('click', function() {
                table.column(6).search('Pendiente').draw();
                $(this).addClass('btn-primary').removeClass('btn-secondary');
                $('#filter-all').addClass('btn-secondary').removeClass('btn-primary');
            });
            
            $('#filter-all').on('click', function() {
                table.column(6).search('').draw();
                $(this).addClass('btn-primary').removeClass('btn-secondary');
                $('#filter-unresolved').addClass('btn-secondary').removeClass('btn-primary');
            });
            
            // Resolver evento
            $('.resolve-event').on('click', function() {
                const eventId = $(this).data('event-id');
                const row = $(this).closest('tr');
                
                Swal.fire({
                    title: '¿Resolver evento de seguridad?',
                    text: 'Marcar este evento como resuelto',
                    icon: 'question',
                    input: 'textarea',
                    inputLabel: 'Notas de resolución (opcional)',
                    inputPlaceholder: 'Escriba las acciones tomadas o comentarios...',
                    showCancelButton: true,
                    confirmButtonText: 'Sí, resolver',
                    cancelButtonText: 'Cancelar',
                    confirmButtonColor: '#28a745'
                }).then((result) => {
                    if (result.isConfirmed) {
                        $.post('{{ route("admin.activity-logs.resolve-security-event") }}', {
                            event_id: eventId,
                            notes: result.value,
                            _token: '{{ csrf_token() }}'
                        }).done(function() {
                            row.addClass('resolved');
                            row.find('.resolve-event').remove();
                            row.find('td:nth-child(7)').html(`
                                <span class="badge badge-success">
                                    <i class="fas fa-check"></i> Resuelto
                                </span>
                                <br><small class="text-muted">
                                    Por: {{ auth()->user()->name }}
                                </small>
                                <br><small class="text-muted">
                                    Ahora mismo
                                </small>
                            `);
                            Swal.fire('Resuelto', 'El evento ha sido marcado como resuelto', 'success');
                        }).fail(function() {
                            Swal.fire('Error', 'No se pudo resolver el evento', 'error');
                        });
                    }
                });
            });
            
            // Ver datos del evento
            $('.view-event-data').on('click', function(e) {
                e.preventDefault();
                const eventData = JSON.parse($(this).data('event-data'));
                
                let dataHtml = '<div class="text-left">';
                for (const [key, value] of Object.entries(eventData)) {
                    dataHtml += `<p><strong>${key}:</strong> ${JSON.stringify(value)}</p>`;
                }
                dataHtml += '</div>';
                
                Swal.fire({
                    title: 'Datos del Evento',
                    html: dataHtml,
                    width: 600,
                    showCloseButton: true,
                    showConfirmButton: false
                });
            });
            
            // Ver detalles del evento
            $('.view-event-details').on('click', function() {
                const eventId = $(this).data('event-id');
                
                Swal.fire({
                    title: 'Detalles del Evento',
                    html: `
                        <div class="text-left">
                            <p><strong>ID del Evento:</strong> ${eventId}</p>
                            <p>Cargando detalles completos...</p>
                        </div>
                    `,
                    width: 700,
                    showCloseButton: true,
                    showConfirmButton: false
                });
            });
            
            // Ver actividades del usuario
            $('.view-user-activities').on('click', function() {
                const userId = $(this).data('user-id');
                window.open(`{{ route('admin.activity-logs.index') }}?user_id=${userId}`, '_blank');
            });
        });
    </script>
    @endpush
</x-adminlte-layout>
