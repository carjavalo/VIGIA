{{-- Formulario reutilizable para crear y editar eventos vehiculares --}}

<div class="row">
    <div class="col-md-12">
        {{-- Campo Placa Vehículo --}}
        <div class="form-group required">
            <label for="placa_vehiculo">Vehículo</label>
            <select name="placa_vehiculo" id="placa_vehiculo" class="form-control @error('placa_vehiculo') is-invalid @enderror">
                @if(isset($eventoVehicular) && $eventoVehicular->vehiculo)
                    <option value="{{ $eventoVehicular->placa_vehiculo }}" selected>
                        {{ $eventoVehicular->placa_vehiculo }} - {{ $eventoVehicular->vehiculo->marca }} {{ $eventoVehicular->vehiculo->modelo }} ({{ $eventoVehicular->vehiculo->estado }})
                    </option>
                @endif
            </select>
            @error('placa_vehiculo')
                <div class="invalid-feedback">{{ $message }}</div>
            @enderror
            <small class="form-text text-muted">
                Busque y seleccione el vehículo por placa, marca o modelo. Solo se muestran vehículos activos.
            </small>
        </div>
    </div>
</div>

<div class="row">
    <div class="col-md-6">
        {{-- Campo Fecha y Hora del Procedimiento --}}
        <div class="form-group required">
            <label for="fechahora_procedimiento">Fecha y Hora del Procedimiento</label>
            <input type="datetime-local"
                   name="fechahora_procedimiento"
                   id="fechahora_procedimiento"
                   class="form-control @error('fechahora_procedimiento') is-invalid @enderror"
                   value="@php
                       $valorFecha = old('fechahora_procedimiento');
                       if (!$valorFecha && isset($eventoVehicular) && $eventoVehicular->fechahora_procedimiento) {
                           try {
                               $fechaCarbon = \Carbon\Carbon::parse($eventoVehicular->fechahora_procedimiento)->setTimezone('America/Bogota');
                               $valorFecha = $fechaCarbon->format('Y-m-d\TH:i');
                           } catch (Exception $e) {
                               $valorFecha = '';
                           }
                       }
                       echo $valorFecha ?: '';
                   @endphp"
                   @if(!isset($eventoVehicular)) min="{{ now('America/Bogota')->format('Y-m-d\TH:i') }}" @endif>
            @error('fechahora_procedimiento')
                <div class="invalid-feedback">{{ $message }}</div>
            @enderror
            <small class="form-text text-muted">
                Seleccione la fecha y hora para realizar el procedimiento (hora de Colombia - UTC-5). Puede programar procedimientos futuros para planificación de mantenimiento.
            </small>
        </div>
    </div>
    
    <div class="col-md-6">
        {{-- Información del vehículo seleccionado (solo en edición) --}}
        @if(isset($eventoVehicular) && $eventoVehicular->vehiculo)
        <div class="form-group">
            <label>Información del Vehículo</label>
            <div class="card bg-light">
                <div class="card-body p-3">
                    <div class="row">
                        <div class="col-6">
                            <strong>Marca:</strong> {{ $eventoVehicular->vehiculo->marca }}<br>
                            <strong>Modelo:</strong> {{ $eventoVehicular->vehiculo->modelo }}
                        </div>
                        <div class="col-6">
                            <strong>Estado:</strong> 
                            @php
                                $estadoClass = match($eventoVehicular->vehiculo->estado) {
                                    'Activo' => 'badge-success',
                                    'Inactivo' => 'badge-danger',
                                    'En Mantenimiento' => 'badge-warning',
                                    default => 'badge-secondary'
                                };
                            @endphp
                            <span class="badge {{ $estadoClass }}">{{ $eventoVehicular->vehiculo->estado }}</span><br>
                            <strong>Combustible:</strong> {{ $eventoVehicular->vehiculo->combustible }}
                        </div>
                    </div>
                </div>
            </div>
        </div>
        @endif
    </div>
</div>

<div class="row">
    <div class="col-md-12">
        {{-- Campo Observaciones --}}
        <div class="form-group">
            <label for="observacion">Observaciones del Procedimiento</label>
            <textarea name="observacion" 
                      id="observacion" 
                      class="form-control @error('observacion') is-invalid @enderror" 
                      rows="4" 
                      maxlength="256"
                      placeholder="Describa el procedimiento realizado...">{{ old('observacion', isset($eventoVehicular) ? $eventoVehicular->observacion : '') }}</textarea>
            @error('observacion')
                <div class="invalid-feedback">{{ $message }}</div>
            @enderror
            <div id="character-counter" class="character-counter">
                {{ strlen(old('observacion', isset($eventoVehicular) ? $eventoVehicular->observacion : '')) }}/256 caracteres
            </div>
            <small class="form-text text-muted">
                Proporcione detalles sobre el procedimiento realizado, mantenimiento, reparación, inspección, etc.
            </small>
        </div>
    </div>
</div>

{{-- Información adicional para el formulario de edición --}}
@if(isset($eventoVehicular))
<div class="row">
    <div class="col-md-12">
        <div class="card bg-info">
            <div class="card-body p-3">
                <h6 class="card-title mb-2">
                    <i class="fas fa-info-circle"></i> Información del Registro
                </h6>
                <div class="row">
                    <div class="col-md-6">
                        <small>
                            <strong>Creado:</strong>
                            @if($eventoVehicular->created_at)
                                {{ \App\Helpers\ColombianDateHelper::formatDateTime($eventoVehicular->created_at) }}
                            @else
                                <span class="text-muted">No disponible</span>
                            @endif
                            <br>
                            <strong>ID del Evento:</strong> #{{ $eventoVehicular->id }}
                        </small>
                    </div>
                    <div class="col-md-6">
                        <small>
                            <strong>Última modificación:</strong>
                            @if($eventoVehicular->updated_at)
                                {{ \App\Helpers\ColombianDateHelper::formatDateTime($eventoVehicular->updated_at) }}
                            @else
                                <span class="text-muted">No disponible</span>
                            @endif
                        </small>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endif

{{-- Alertas de validación general --}}
@if($errors->any())
<div class="row mt-3">
    <div class="col-md-12">
        <div class="alert alert-danger">
            <h6><i class="fas fa-exclamation-triangle"></i> Por favor corrija los siguientes errores:</h6>
            <ul class="mb-0">
                @foreach($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    </div>
</div>
@endif

{{-- Mensajes de ayuda --}}
<div class="row mt-3">
    <div class="col-md-12">
        <div class="alert alert-info">
            <h6><i class="fas fa-lightbulb"></i> Consejos para el registro:</h6>
            <ul class="mb-0">
                <li><strong>Vehículo:</strong> Use la búsqueda para encontrar rápidamente el vehículo por placa, marca o modelo.</li>
                <li><strong>Fecha y Hora:</strong> Puede programar procedimientos futuros para planificación de mantenimiento preventivo o registrar procedimientos ya realizados.</li>
                <li><strong>Observaciones:</strong> Incluya detalles relevantes como tipo de procedimiento, resultados, recomendaciones, etc.</li>
                <li><strong>Programación:</strong> Use fechas futuras para planificar mantenimientos y fechas pasadas para registrar procedimientos completados.</li>
                <li><strong>Validación:</strong> Todos los campos marcados con (*) son obligatorios.</li>
            </ul>
        </div>
    </div>
</div>
