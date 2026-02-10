<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Editar Evento Vehicular') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('dashboard') }}">Inicio</a></li>
        <li class="breadcrumb-item"><a href="{{ route('eventos-vehiculares.index') }}">Eventos Vehiculares</a></li>
        <li class="breadcrumb-item active">Editar Evento #{{ $eventoVehicular->id }}</li>
    </x-slot>

    <div class="container-fluid">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                @if(!isset($eventoVehicular) || !$eventoVehicular->id)
                    <div class="alert alert-danger">
                        <h4><i class="fas fa-exclamation-triangle"></i> Error</h4>
                        <p>No se pudo cargar la información del evento vehicular. El ID no es válido.</p>
                        <a href="{{ route('eventos-vehiculares.index') }}" class="btn btn-primary">
                            <i class="fas fa-arrow-left"></i> Volver a la Lista
                        </a>
                    </div>
                @else
                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-edit mr-2"></i>
                            Editar Evento Vehicular #{{ $eventoVehicular->id }}
                        </h3>
                        <div class="card-tools">
                            <span class="badge badge-info">
                                {{ $eventoVehicular->placa_vehiculo }}
                            </span>
                        </div>
                    </div>

                    <form action="{{ route('eventos-vehiculares.update', ['eventos_vehiculare' => $eventoVehicular->id]) }}" method="POST" id="evento-form">
                        @csrf
                        @method('PUT')
                        
                        <div class="card-body">
                            @include('eventos-vehiculares._form')
                        </div>

                        <div class="card-footer">
                            <div class="row">
                                <div class="col-md-6">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="fas fa-save"></i> Actualizar Evento
                                    </button>
                                    <button type="button" class="btn btn-warning ml-2" onclick="restaurarValores()">
                                        <i class="fas fa-undo"></i> Restaurar
                                    </button>
                                </div>
                                <div class="col-md-6 text-right">
                                    <a href="{{ route('eventos-vehiculares.show', ['eventos_vehiculare' => $eventoVehicular->id]) }}" class="btn btn-info mr-2">
                                        <i class="fas fa-eye"></i> Ver Detalles
                                    </a>
                                    <a href="{{ route('eventos-vehiculares.index') }}" class="btn btn-outline-secondary">
                                        <i class="fas fa-arrow-left"></i> Volver a la Lista
                                    </a>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>

                {{-- Historial de cambios (si se implementa en el futuro) --}}
                <div class="card mt-3">
                    <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-history mr-2"></i>
                            Información del Registro
                        </h3>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <dl class="row">
                                    <dt class="col-sm-5">Fecha de Creación:</dt>
                                    <dd class="col-sm-7">
                                        @php
                                            $fechaCreacion = $eventoVehicular->created_at;
                                            if ($fechaCreacion && !is_null($fechaCreacion)) {
                                                try {
                                                    $fechaCarbon = \Carbon\Carbon::parse($fechaCreacion)->setTimezone('America/Bogota');
                                                    echo $fechaCarbon->format('d/m/Y H:i:s');
                                                } catch (Exception $e) {
                                                    echo '<span class="text-muted">Error en fecha</span>';
                                                }
                                            } else {
                                                echo '<span class="text-muted">No disponible</span>';
                                            }
                                        @endphp
                                    </dd>

                                    <dt class="col-sm-5">Última Modificación:</dt>
                                    <dd class="col-sm-7">
                                        @php
                                            $fechaActualizacion = $eventoVehicular->updated_at;
                                            if ($fechaActualizacion && !is_null($fechaActualizacion)) {
                                                try {
                                                    $fechaCarbon = \Carbon\Carbon::parse($fechaActualizacion)->setTimezone('America/Bogota');
                                                    echo $fechaCarbon->format('d/m/Y H:i:s');
                                                } catch (Exception $e) {
                                                    echo '<span class="text-muted">Error en fecha</span>';
                                                }
                                            } else {
                                                echo '<span class="text-muted">No disponible</span>';
                                            }
                                        @endphp
                                    </dd>
                                    
                                    <dt class="col-sm-5">ID del Evento:</dt>
                                    <dd class="col-sm-7">#{{ $eventoVehicular->id }}</dd>
                                </dl>
                            </div>
                            <div class="col-md-6">
                                @if($eventoVehicular->vehiculo)
                                <dl class="row">
                                    <dt class="col-sm-5">Vehículo:</dt>
                                    <dd class="col-sm-7">{{ $eventoVehicular->vehiculo->marca }} {{ $eventoVehicular->vehiculo->modelo }}</dd>
                                    
                                    <dt class="col-sm-5">Estado Actual:</dt>
                                    <dd class="col-sm-7">
                                        @php
                                            $estadoClass = match($eventoVehicular->vehiculo->estado) {
                                                'Activo' => 'badge-success',
                                                'Inactivo' => 'badge-danger',
                                                'En Mantenimiento' => 'badge-warning',
                                                default => 'badge-secondary'
                                            };
                                        @endphp
                                        <span class="badge {{ $estadoClass }}">{{ $eventoVehicular->vehiculo->estado }}</span>
                                    </dd>
                                    
                                    <dt class="col-sm-5">Combustible:</dt>
                                    <dd class="col-sm-7">{{ $eventoVehicular->vehiculo->combustible }}</dd>
                                </dl>
                                @endif
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        @endif
    </div>

    @push('styles')
    <!-- Select2 CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@ttskch/select2-bootstrap4-theme@x.x.x/dist/select2-bootstrap4.min.css">
    
    <style>
        .select2-container--bootstrap4 .select2-selection {
            height: calc(2.25rem + 2px);
        }
        
        .character-counter {
            font-size: 0.875rem;
            color: #6c757d;
            text-align: right;
            margin-top: 0.25rem;
        }
        
        .character-counter.warning {
            color: #ffc107;
        }
        
        .character-counter.danger {
            color: #dc3545;
        }
        
        .form-group.required label::after {
            content: " *";
            color: #dc3545;
        }
        
        .card-tools .badge {
            font-size: 0.875rem;
        }
        
        dl.row dt {
            font-weight: 600;
        }
        
        dl.row dd {
            margin-bottom: 0.5rem;
        }
    </style>
    @endpush

    @push('scripts')
    <!-- Select2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
    
    <script>
        // Valores originales para restaurar
        var valoresOriginales = {
            placa_vehiculo: '{{ $eventoVehicular->placa_vehiculo }}',
            fechahora_procedimiento: '@php
                $fechaProcedimiento = $eventoVehicular->fechahora_procedimiento;
                if ($fechaProcedimiento && !is_null($fechaProcedimiento)) {
                    try {
                        $fechaCarbon = \Carbon\Carbon::parse($fechaProcedimiento)->setTimezone('America/Bogota');
                        echo $fechaCarbon->format('Y-m-d\TH:i');
                    } catch (Exception $e) {
                        echo '';
                    }
                } else {
                    echo '';
                }
            @endphp',
            observacion: {!! json_encode($eventoVehicular->observacion) !!}
        };
        
        $(document).ready(function() {
            // Inicializar Select2 para vehículos con búsqueda AJAX
            $('#placa_vehiculo').select2({
                theme: 'bootstrap4',
                placeholder: 'Buscar vehículo por placa...',
                allowClear: true,
                ajax: {
                    url: '{{ route("vehiculos.search") }}',
                    dataType: 'json',
                    delay: 300,
                    data: function (params) {
                        return {
                            q: params.term
                        };
                    },
                    processResults: function (data) {
                        return {
                            results: data.results
                        };
                    },
                    cache: true
                },
                minimumInputLength: 1
            });
            
            // Contador de caracteres para observaciones
            $('#observacion').on('input', function() {
                var length = $(this).val().length;
                var maxLength = 256;
                var remaining = maxLength - length;
                var counter = $('#character-counter');
                
                counter.text(length + '/' + maxLength + ' caracteres');
                
                if (remaining < 50) {
                    counter.removeClass('warning danger').addClass('warning');
                }
                if (remaining < 20) {
                    counter.removeClass('warning').addClass('danger');
                }
                if (remaining >= 50) {
                    counter.removeClass('warning danger');
                }
            });
            
            // Trigger inicial del contador
            $('#observacion').trigger('input');
            
            // Validación del formulario
            $('#evento-form').on('submit', function(e) {
                var isValid = true;
                var errors = [];
                
                // Validar placa de vehículo
                if (!$('#placa_vehiculo').val()) {
                    errors.push('Debe seleccionar un vehículo.');
                    isValid = false;
                }
                
                // Validar fecha y hora
                var fechaHora = $('#fechahora_procedimiento').val();
                if (!fechaHora) {
                    errors.push('La fecha y hora del procedimiento es obligatoria.');
                    isValid = false;
                }
                // Nota: En edición permitimos cualquier fecha para corregir registros históricos
                
                // Validar longitud de observaciones
                var observacion = $('#observacion').val();
                if (observacion && observacion.length > 256) {
                    errors.push('Las observaciones no pueden exceder 256 caracteres.');
                    isValid = false;
                }
                
                if (!isValid) {
                    e.preventDefault();
                    alert('Por favor corrija los siguientes errores:\n\n' + errors.join('\n'));
                }
            });
        });
        
        function restaurarValores() {
            // Restaurar valores originales
            $('#placa_vehiculo').val(valoresOriginales.placa_vehiculo).trigger('change');
            $('#fechahora_procedimiento').val(valoresOriginales.fechahora_procedimiento);
            $('#observacion').val(valoresOriginales.observacion).trigger('input');
            
            // Mostrar mensaje de confirmación
            alert('Los valores han sido restaurados a su estado original.');
        }
    </script>
    @endpush
</x-adminlte-layout>
