<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Nuevo Evento Vehicular') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('dashboard') }}">Inicio</a></li>
        <li class="breadcrumb-item"><a href="{{ route('eventos-vehiculares.index') }}">Eventos Vehiculares</a></li>
        <li class="breadcrumb-item active">Nuevo Evento</li>
    </x-slot>

    <div class="container-fluid">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-plus mr-2"></i>
                            Registrar Nuevo Evento Vehicular
                        </h3>
                    </div>

                    <form action="{{ route('eventos-vehiculares.store') }}" method="POST" id="evento-form">
                        @csrf
                        <div class="card-body">
                            @include('eventos-vehiculares._form')
                        </div>

                        <div class="card-footer">
                            <div class="row">
                                <div class="col-md-6">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="fas fa-save"></i> Registrar Evento
                                    </button>
                                    <button type="button" class="btn btn-secondary ml-2" onclick="limpiarFormulario()">
                                        <i class="fas fa-eraser"></i> Limpiar
                                    </button>
                                </div>
                                <div class="col-md-6 text-right">
                                    <a href="{{ route('eventos-vehiculares.index') }}" class="btn btn-outline-secondary">
                                        <i class="fas fa-arrow-left"></i> Volver a la Lista
                                    </a>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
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
    </style>
    @endpush

    @push('scripts')
    <!-- Select2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
    
    <script>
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
            
            // No establecer fecha por defecto para permitir programación libre
            // El usuario puede elegir fechas futuras para programación o fechas pasadas para registros históricos
            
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
                } else {
                    var fechaSeleccionada = new Date(fechaHora);
                    var ahora = new Date();

                    // Ajustar para zona horaria de Colombia (UTC-5)
                    var offsetColombia = -5 * 60; // UTC-5 en minutos
                    var offsetLocal = ahora.getTimezoneOffset();
                    var diferencia = offsetLocal - offsetColombia;
                    var ahoraColombia = new Date(ahora.getTime() + (diferencia * 60000));

                    if (fechaSeleccionada < ahoraColombia) {
                        errors.push('La fecha y hora debe ser actual o futura para programar el procedimiento (hora de Colombia).');
                        isValid = false;
                    }
                }
                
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
        
        function limpiarFormulario() {
            $('#placa_vehiculo').val(null).trigger('change');
            $('#observacion').val('');
            $('#character-counter').text('0/256 caracteres').removeClass('warning danger');

            // Limpiar fecha para permitir selección libre
            $('#fechahora_procedimiento').val('');
        }
    </script>
    @endpush
</x-adminlte-layout>
