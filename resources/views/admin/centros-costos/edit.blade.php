<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">Editar Centro de Costo</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.centros-costos.index') }}">Centros de Costos</a></li>
        <li class="breadcrumb-item active">Editar</li>
    </x-slot>

    <div class="row">
        <div class="col-md-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Información del Centro de Costo</h3>
                </div>
                <div class="card-body">
                    <form method="POST" action="{{ route('admin.centros-costos.update', $centroCosto) }}">
                        @csrf
                        @method('PUT')

                        <div class="row">
                            <!-- Código del Centro de Costo -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="codigo_cent_costo">Código</label>
                                    <input id="codigo_cent_costo" class="form-control @error('codigo_cent_costo') is-invalid @enderror" 
                                           type="text" name="codigo_cent_costo" 
                                           value="{{ old('codigo_cent_costo', $centroCosto->codigo_cent_costo) }}" required autofocus>
                                    @error('codigo_cent_costo')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Nombre del Centro de Costo -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="nom_cent_costo">Nombre</label>
                                    <input id="nom_cent_costo" class="form-control @error('nom_cent_costo') is-invalid @enderror" 
                                           type="text" name="nom_cent_costo" 
                                           value="{{ old('nom_cent_costo', $centroCosto->nom_cent_costo) }}" required>
                                    @error('nom_cent_costo')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Estado -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="estado">Estado</label>
                                    <select id="estado" name="estado" class="form-control @error('estado') is-invalid @enderror">
                                        <option value="Activo" {{ old('estado', $centroCosto->estado) == 'Activo' ? 'selected' : '' }}>Activo</option>
                                        <option value="Inactivo" {{ old('estado', $centroCosto->estado) == 'Inactivo' ? 'selected' : '' }}>Inactivo</option>
                                    </select>
                                    @error('estado')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>
                        </div>

                        <div class="d-flex justify-content-end mt-4">
                            <a href="{{ route('admin.centros-costos.index') }}" class="btn btn-secondary mr-2">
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