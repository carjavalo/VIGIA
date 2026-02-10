<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Editar Insumo') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.insumos.index') }}">Administración de Insumos</a></li>
        <li class="breadcrumb-item active">Editar</li>
    </x-slot>

    <div class="row">
        <div class="col-md-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Información del Insumo</h3>
                </div>
                <div class="card-body">
                    <form method="POST" action="{{ route('admin.insumos.update', $insumo) }}">
                        @csrf
                        @method('PUT')
                        <div class="row">
                            <!-- Código -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="codigo">{{ __('Código') }}</label>
                                    <input id="codigo" class="form-control @error('codigo') is-invalid @enderror" type="text" name="codigo" value="{{ old('codigo', $insumo->codigo) }}" required autofocus>
                                    @error('codigo')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Nombre -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="nombre">{{ __('Nombre') }}</label>
                                    <input id="nombre" class="form-control @error('nombre') is-invalid @enderror" type="text" name="nombre" value="{{ old('nombre', $insumo->nombre) }}" required>
                                    @error('nombre')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Tipo Insumo -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="tipo_insumo">{{ __('Tipo de Insumo') }}</label>
                                    <select id="tipo_insumo" name="tipo_insumo" class="form-control @error('tipo_insumo') is-invalid @enderror" required>
                                        <option value="">Seleccione un tipo</option>
                                        <option value="CONSUMO" {{ old('tipo_insumo', $insumo->tipo_insumo) == 'CONSUMO' ? 'selected' : '' }}>CONSUMO</option>
                                        <option value="MANO DE OBRA" {{ old('tipo_insumo', $insumo->tipo_insumo) == 'MANO DE OBRA' ? 'selected' : '' }}>MANO DE OBRA</option>
                                        <option value="REPUESTO" {{ old('tipo_insumo', $insumo->tipo_insumo) == 'REPUESTO' ? 'selected' : '' }}>REPUESTO</option>
                                        <option value="LUBRICANTE" {{ old('tipo_insumo', $insumo->tipo_insumo) == 'LUBRICANTE' ? 'selected' : '' }}>LUBRICANTE</option>
                                        <option value="COMBUSTIBLE" {{ old('tipo_insumo', $insumo->tipo_insumo) == 'COMBUSTIBLE' ? 'selected' : '' }}>COMBUSTIBLE</option>
                                    </select>
                                    @error('tipo_insumo')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Marca -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="marca">{{ __('Marca') }}</label>
                                    <input id="marca" class="form-control @error('marca') is-invalid @enderror" type="text" name="marca" value="{{ old('marca', $insumo->marca) }}">
                                    @error('marca')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Costo Unitario -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="costo_unitario">{{ __('Costo Unitario') }}</label>
                                    <input id="costo_unitario" class="form-control @error('costo_unitario') is-invalid @enderror" type="number" name="costo_unitario" value="{{ old('costo_unitario', $insumo->costo_unitario) }}" required step="0.01" min="0">
                                    @error('costo_unitario')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Estado -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="estado">{{ __('Estado') }}</label>
                                    <select id="estado" name="estado" class="form-control @error('estado') is-invalid @enderror">
                                        <option value="Activo" {{ old('estado', $insumo->estado) == 'Activo' ? 'selected' : '' }}>Activo</option>
                                        <option value="Inactivo" {{ old('estado', $insumo->estado) == 'Inactivo' ? 'selected' : '' }}>Inactivo</option>
                                    </select>
                                    @error('estado')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>
                            
                            <!-- Descripción -->
                            <div class="col-md-12">
                                <div class="form-group">
                                    <label for="descripcion">{{ __('Descripción') }}</label>
                                    <textarea id="descripcion" name="descripcion" class="form-control @error('descripcion') is-invalid @enderror" rows="3">{{ old('descripcion', $insumo->descripcion) }}</textarea>
                                    @error('descripcion')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>
                        </div>

                        <div class="d-flex justify-content-end mt-4">
                            <a href="{{ route('admin.insumos.index') }}" class="btn btn-secondary mr-2">
                                <i class="fas fa-times mr-1"></i> Cancelar
                            </a>
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save mr-1"></i> Actualizar
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</x-adminlte-layout> 