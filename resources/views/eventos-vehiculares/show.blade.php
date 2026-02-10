<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Detalles del Evento Vehicular') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('dashboard') }}">Inicio</a></li>
        <li class="breadcrumb-item"><a href="{{ route('eventos-vehiculares.index') }}">Eventos Vehiculares</a></li>
        <li class="breadcrumb-item active">Evento #{{ $eventoVehicular->id }}</li>
    </x-slot>

    <div class="container-fluid">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                {{-- Información principal del evento --}}
                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-calendar-alt mr-2"></i>
                            Evento Vehicular #{{ $eventoVehicular->id }}
                        </h3>
                        <div class="card-tools">
                            <span class="badge badge-primary badge-lg">
                                {{ $eventoVehicular->placa_vehiculo }}
                            </span>
                        </div>
                    </div>
                    
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <h5 class="text-primary">
                                    <i class="fas fa-car mr-2"></i>Información del Vehículo
                                </h5>
                                @if($eventoVehicular->vehiculo)
                                    <dl class="row">
                                        <dt class="col-sm-4">Placa:</dt>
                                        <dd class="col-sm-8">
                                            @if($eventoVehicular->vehiculo)
                                                <a href="{{ route('admin.vehiculos.show', $eventoVehicular->vehiculo->id) }}"
                                                   class="text-primary font-weight-bold">
                                                    {{ $eventoVehicular->placa_vehiculo }}
                                                </a>
                                            @else
                                                <span class="text-muted">{{ $eventoVehicular->placa_vehiculo }}</span>
                                            @endif
                                        </dd>
                                        
                                        <dt class="col-sm-4">Marca:</dt>
                                        <dd class="col-sm-8">{{ $eventoVehicular->vehiculo->marca }}</dd>
                                        
                                        <dt class="col-sm-4">Modelo:</dt>
                                        <dd class="col-sm-8">{{ $eventoVehicular->vehiculo->modelo }}</dd>
                                        
                                        <dt class="col-sm-4">Estado:</dt>
                                        <dd class="col-sm-8">
                                            @php
                                                $estadoClass = match($eventoVehicular->vehiculo->estado) {
                                                    'Activo' => 'badge-success',
                                                    'Inactivo' => 'badge-danger',
                                                    'En Mantenimiento' => 'badge-warning',
                                                    default => 'badge-secondary'
                                                };
                                            @endphp
                                            <span class="badge {{ $estadoClass }}">
                                                {{ $eventoVehicular->vehiculo->estado }}
                                            </span>
                                        </dd>
                                        
                                        <dt class="col-sm-4">Combustible:</dt>
                                        <dd class="col-sm-8">{{ $eventoVehicular->vehiculo->combustible }}</dd>
                                        
                                        <dt class="col-sm-4">Tipo:</dt>
                                        <dd class="col-sm-8">{{ $eventoVehicular->vehiculo->tipo_vehiculo ?? 'No especificado' }}</dd>
                                    </dl>
                                @else
                                    <div class="alert alert-warning">
                                        <i class="fas fa-exclamation-triangle mr-2"></i>
                                        <strong>Información del vehículo no disponible</strong><br>
                                        El vehículo con placa <strong>{{ $eventoVehicular->placa_vehiculo }}</strong>
                                        no se encuentra en el sistema, ha sido eliminado o existe un problema de sincronización de datos.
                                        <br><small class="text-muted">
                                            Por favor, contacte al administrador del sistema si este problema persiste.
                                        </small>
                                    </div>
                                @endif
                            </div>
                            
                            <div class="col-md-6">
                                <h5 class="text-success">
                                    <i class="fas fa-clipboard-list mr-2"></i>Detalles del Procedimiento
                                </h5>
                                <dl class="row">
                                    <dt class="col-sm-5">Fecha y Hora:</dt>
                                    <dd class="col-sm-7">
                                        <span class="badge badge-info badge-lg">
                                            {{ $eventoVehicular->fecha_hora_formateada }}
                                        </span>
                                    </dd>
                                    
                                    <dt class="col-sm-5">Hace:</dt>
                                    <dd class="col-sm-7">
                                        @php
                                            $fechaProcedimiento = $eventoVehicular->fechahora_procedimiento;
                                            if ($fechaProcedimiento && !is_null($fechaProcedimiento)) {
                                                try {
                                                    $fechaCarbon = \Carbon\Carbon::parse($fechaProcedimiento)->setTimezone('America/Bogota');
                                                    echo $fechaCarbon->diffForHumans();
                                                } catch (Exception $e) {
                                                    echo '<span class="text-muted">Error en fecha</span>';
                                                }
                                            } else {
                                                echo '<span class="text-muted">No disponible</span>';
                                            }
                                        @endphp
                                    </dd>

                                    <dt class="col-sm-5">Día de la semana:</dt>
                                    <dd class="col-sm-7">
                                        @php
                                            $fechaProcedimiento = $eventoVehicular->fechahora_procedimiento;
                                            if ($fechaProcedimiento && !is_null($fechaProcedimiento)) {
                                                try {
                                                    $fechaCarbon = \Carbon\Carbon::parse($fechaProcedimiento)->setTimezone('America/Bogota');
                                                    echo $fechaCarbon->locale('es_CO')->dayName;
                                                } catch (Exception $e) {
                                                    echo '<span class="text-muted">Error en fecha</span>';
                                                }
                                            } else {
                                                echo '<span class="text-muted">No disponible</span>';
                                            }
                                        @endphp
                                    </dd>

                                    <dt class="col-sm-5">Zona horaria:</dt>
                                    <dd class="col-sm-7">
                                        <small class="text-muted">Colombia (UTC-5)</small>
                                    </dd>
                                </dl>
                                
                                <h6 class="text-muted mt-3">
                                    <i class="fas fa-sticky-note mr-2"></i>Observaciones:
                                </h6>
                                @if($eventoVehicular->observacion)
                                    <div class="card bg-light">
                                        <div class="card-body p-3">
                                            <p class="mb-0">{{ $eventoVehicular->observacion }}</p>
                                        </div>
                                    </div>
                                @else
                                    <p class="text-muted font-italic">Sin observaciones registradas.</p>
                                @endif
                            </div>
                        </div>
                    </div>
                    
                    <div class="card-footer">
                        <div class="row">
                            <div class="col-md-6">
                                <a href="{{ route('eventos-vehiculares.edit', ['eventos_vehiculare' => $eventoVehicular->id]) }}" class="btn btn-warning">
                                    <i class="fas fa-edit"></i> Editar Evento
                                </a>
                                <button type="button" class="btn btn-danger ml-2" onclick="eliminarEvento({{ $eventoVehicular->id }})">
                                    <i class="fas fa-trash"></i> Eliminar
                                </button>
                            </div>
                            <div class="col-md-6 text-right">
                                <a href="{{ route('eventos-vehiculares.index') }}" class="btn btn-outline-secondary">
                                    <i class="fas fa-arrow-left"></i> Volver a la Lista
                                </a>
                            </div>
                        </div>
                    </div>
                </div>

                {{-- Información de auditoría --}}
                <div class="card mt-3">
                    <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-history mr-2"></i>
                            Información de Auditoría
                        </h3>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <h6 class="text-primary">Registro Creado</h6>
                                <dl class="row">
                                    <dt class="col-sm-4">Fecha:</dt>
                                    <dd class="col-sm-8">
                                        @php
                                            $fechaCreacion = $eventoVehicular->created_at;
                                            if ($fechaCreacion && !is_null($fechaCreacion)) {
                                                try {
                                                    $fechaCarbon = \Carbon\Carbon::parse($fechaCreacion)->setTimezone('America/Bogota');
                                                    echo $fechaCarbon->format('d/m/Y');
                                                } catch (Exception $e) {
                                                    echo '<span class="text-muted">Error en fecha</span>';
                                                }
                                            } else {
                                                echo '<span class="text-muted">No disponible</span>';
                                            }
                                        @endphp
                                    </dd>

                                    <dt class="col-sm-4">Hora:</dt>
                                    <dd class="col-sm-8">
                                        @php
                                            $fechaCreacion = $eventoVehicular->created_at;
                                            if ($fechaCreacion && !is_null($fechaCreacion)) {
                                                try {
                                                    $fechaCarbon = \Carbon\Carbon::parse($fechaCreacion)->setTimezone('America/Bogota');
                                                    echo $fechaCarbon->format('H:i:s');
                                                } catch (Exception $e) {
                                                    echo '<span class="text-muted">Error en fecha</span>';
                                                }
                                            } else {
                                                echo '<span class="text-muted">No disponible</span>';
                                            }
                                        @endphp
                                    </dd>

                                    <dt class="col-sm-4">Hace:</dt>
                                    <dd class="col-sm-8">
                                        @php
                                            $fechaCreacion = $eventoVehicular->created_at;
                                            if ($fechaCreacion && !is_null($fechaCreacion)) {
                                                try {
                                                    $fechaCarbon = \Carbon\Carbon::parse($fechaCreacion)->setTimezone('America/Bogota');
                                                    echo $fechaCarbon->diffForHumans();
                                                } catch (Exception $e) {
                                                    echo '<span class="text-muted">Error en fecha</span>';
                                                }
                                            } else {
                                                echo '<span class="text-muted">No disponible</span>';
                                            }
                                        @endphp
                                    </dd>
                                </dl>
                            </div>
                            
                            <div class="col-md-6">
                                <h6 class="text-warning">Última Modificación</h6>
                                <dl class="row">
                                    <dt class="col-sm-4">Fecha:</dt>
                                    <dd class="col-sm-8">
                                        @php
                                            $fechaActualizacion = $eventoVehicular->updated_at;
                                            if ($fechaActualizacion && !is_null($fechaActualizacion)) {
                                                try {
                                                    $fechaCarbon = \Carbon\Carbon::parse($fechaActualizacion)->setTimezone('America/Bogota');
                                                    echo $fechaCarbon->format('d/m/Y');
                                                } catch (Exception $e) {
                                                    echo '<span class="text-muted">Error en fecha</span>';
                                                }
                                            } else {
                                                echo '<span class="text-muted">No disponible</span>';
                                            }
                                        @endphp
                                    </dd>

                                    <dt class="col-sm-4">Hora:</dt>
                                    <dd class="col-sm-8">
                                        @php
                                            $fechaActualizacion = $eventoVehicular->updated_at;
                                            if ($fechaActualizacion && !is_null($fechaActualizacion)) {
                                                try {
                                                    $fechaCarbon = \Carbon\Carbon::parse($fechaActualizacion)->setTimezone('America/Bogota');
                                                    echo $fechaCarbon->format('H:i:s');
                                                } catch (Exception $e) {
                                                    echo '<span class="text-muted">Error en fecha</span>';
                                                }
                                            } else {
                                                echo '<span class="text-muted">No disponible</span>';
                                            }
                                        @endphp
                                    </dd>

                                    <dt class="col-sm-4">Hace:</dt>
                                    <dd class="col-sm-8">
                                        @php
                                            $fechaActualizacion = $eventoVehicular->updated_at;
                                            if ($fechaActualizacion && !is_null($fechaActualizacion)) {
                                                try {
                                                    $fechaCarbon = \Carbon\Carbon::parse($fechaActualizacion)->setTimezone('America/Bogota');
                                                    echo $fechaCarbon->diffForHumans();
                                                } catch (Exception $e) {
                                                    echo '<span class="text-muted">Error en fecha</span>';
                                                }
                                            } else {
                                                echo '<span class="text-muted">No disponible</span>';
                                            }
                                        @endphp
                                    </dd>
                                </dl>
                            </div>
                        </div>
                        
                        @if($eventoVehicular->created_at && $eventoVehicular->updated_at && $eventoVehicular->created_at->ne($eventoVehicular->updated_at))
                        <div class="row mt-3">
                            <div class="col-12">
                                <div class="alert alert-info">
                                    <i class="fas fa-info-circle mr-2"></i>
                                    Este registro ha sido modificado después de su creación inicial.
                                </div>
                            </div>
                        </div>
                        @endif
                    </div>
                </div>

                {{-- Información adicional del vehículo (si existe) --}}
                @if($eventoVehicular->vehiculo)
                <div class="card mt-3">
                    <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-info-circle mr-2"></i>
                            Información Adicional del Vehículo
                        </h3>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <h6 class="text-primary">Documentación</h6>
                                <dl class="row">
                                    <dt class="col-sm-5">RTM Vence:</dt>
                                    <dd class="col-sm-7">
                                        @if($eventoVehicular->vehiculo->RTM_Vence)
                                            {{ $eventoVehicular->vehiculo->RTM_Vence->format('d/m/Y') }}
                                            @if($eventoVehicular->vehiculo->RTM_Vence->isPast())
                                                <span class="badge badge-danger ml-1">Vencido</span>
                                            @elseif($eventoVehicular->vehiculo->RTM_Vence->diffInDays() <= 30)
                                                <span class="badge badge-warning ml-1">Por vencer</span>
                                            @endif
                                        @else
                                            <span class="text-muted">No registrado</span>
                                        @endif
                                    </dd>
                                    
                                    <dt class="col-sm-5">SOAT Vence:</dt>
                                    <dd class="col-sm-7">
                                        @if($eventoVehicular->vehiculo->SOAT_Vence)
                                            {{ $eventoVehicular->vehiculo->SOAT_Vence->format('d/m/Y') }}
                                            @if($eventoVehicular->vehiculo->SOAT_Vence->isPast())
                                                <span class="badge badge-danger ml-1">Vencido</span>
                                            @elseif($eventoVehicular->vehiculo->SOAT_Vence->diffInDays() <= 30)
                                                <span class="badge badge-warning ml-1">Por vencer</span>
                                            @endif
                                        @else
                                            <span class="text-muted">No registrado</span>
                                        @endif
                                    </dd>
                                </dl>
                            </div>
                            
                            <div class="col-md-6">
                                <h6 class="text-success">Centro de Costo</h6>
                                <dl class="row">
                                    <dt class="col-sm-5">Código:</dt>
                                    <dd class="col-sm-7">{{ $eventoVehicular->vehiculo->serv_centro_costo ?? 'No asignado' }}</dd>
                                </dl>
                            </div>
                        </div>
                    </div>
                </div>
                @endif
            </div>
        </div>
    </div>

    @push('styles')
    <!-- SweetAlert2 CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
    
    <style>
        .badge-lg {
            font-size: 1rem;
            padding: 0.5rem 0.75rem;
        }
        
        dl.row dt {
            font-weight: 600;
            color: #495057;
        }
        
        dl.row dd {
            margin-bottom: 0.5rem;
        }
        
        .card-title {
            font-weight: 600;
        }
        
        .text-primary {
            color: #007bff !important;
        }
        
        .text-success {
            color: #28a745 !important;
        }
        
        .text-warning {
            color: #ffc107 !important;
        }
    </style>
    @endpush

    @push('scripts')
    <!-- SweetAlert2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    
    <script>
        // Función para eliminar evento
        function eliminarEvento(id) {
            Swal.fire({
                title: '¿Está seguro?',
                text: '¿Está seguro de eliminar este procedimiento? Esta acción no se puede deshacer.',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#d33',
                cancelButtonColor: '#6c757d',
                confirmButtonText: 'Sí, eliminar',
                cancelButtonText: 'Cancelar'
            }).then((result) => {
                if (result.isConfirmed) {
                    // Crear formulario para enviar DELETE
                    var form = document.createElement('form');
                    form.method = 'POST';
                    form.action = '{{ url("eventos-vehiculares") }}/' + id;
                    
                    var csrfToken = document.createElement('input');
                    csrfToken.type = 'hidden';
                    csrfToken.name = '_token';
                    csrfToken.value = '{{ csrf_token() }}';
                    
                    var methodField = document.createElement('input');
                    methodField.type = 'hidden';
                    methodField.name = '_method';
                    methodField.value = 'DELETE';
                    
                    form.appendChild(csrfToken);
                    form.appendChild(methodField);
                    document.body.appendChild(form);
                    form.submit();
                }
            });
        }
    </script>
    @endpush
</x-adminlte-layout>
