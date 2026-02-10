<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Editar Usuario') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.users.index') }}">Administración de Usuarios</a></li>
        <li class="breadcrumb-item active">Editar</li>
    </x-slot>

    <div class="row">
        <div class="col-md-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Información del Usuario</h3>
                </div>
                <div class="card-body">
                    <form method="POST" action="{{ route('admin.users.update', $user) }}">
                        @csrf
                        @method('PUT')
                        <div class="row">
                            <!-- Nombre -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="nombre">{{ __('Nombre') }}</label>
                                    <input id="nombre" class="form-control @error('nombre') is-invalid @enderror" type="text" name="nombre" value="{{ old('nombre', $user->nombre) }}" required autofocus autocomplete="nombre">
                                    @error('nombre')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Apellido1 -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="apellido1">{{ __('Primer Apellido') }}</label>
                                    <input id="apellido1" class="form-control @error('apellido1') is-invalid @enderror" type="text" name="apellido1" value="{{ old('apellido1', $user->apellido1) }}" required autocomplete="apellido1">
                                    @error('apellido1')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Apellido2 -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="apellido2">{{ __('Segundo Apellido') }}</label>
                                    <input id="apellido2" class="form-control @error('apellido2') is-invalid @enderror" type="text" name="apellido2" value="{{ old('apellido2', $user->apellido2) }}" autocomplete="apellido2">
                                    @error('apellido2')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Rol -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="role_id">{{ __('Rol') }}</label>
                                    <select id="role_id" name="role_id" class="form-control @error('role_id') is-invalid @enderror">
                                        <option value="">Seleccione un rol</option>
                                        @foreach ($roles as $role)
                                            <option value="{{ $role->id }}" {{ (old('role_id', $user->role_id) == $role->id) ? 'selected' : '' }}>
                                                {{ $role->nombre }}
                                            </option>
                                        @endforeach
                                    </select>
                                    @error('role_id')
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
                                        <option value="Activo" {{ old('estado', $user->estado) == 'Activo' ? 'selected' : '' }}>Activo</option>
                                        <option value="Inactivo" {{ old('estado', $user->estado) == 'Inactivo' ? 'selected' : '' }}>Inactivo</option>
                                    </select>
                                    @error('estado')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Identification Number -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="identification_number">{{ __('Número de Identificación') }}</label>
                                    <input id="identification_number" class="form-control @error('identification_number') is-invalid @enderror" type="text" name="identification_number" value="{{ old('identification_number', $user->identification_number) }}">
                                    @error('identification_number')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Email Address -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="email">{{ __('Email') }}</label>
                                    <input id="email" class="form-control @error('email') is-invalid @enderror" type="email" name="email" value="{{ old('email', $user->email) }}" required autocomplete="username">
                                    @error('email')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Contacto -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="contacto">{{ __('Contacto') }}</label>
                                    <input id="contacto" class="form-control @error('contacto') is-invalid @enderror" type="text" name="contacto" value="{{ old('contacto', $user->contacto) }}" placeholder="Número de celular">
                                    @error('contacto')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Password -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="password">{{ __('Nueva Contraseña (opcional)') }}</label>
                                    <input id="password" class="form-control @error('password') is-invalid @enderror" type="password" name="password" autocomplete="new-password">
                                    @error('password')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Confirm Password -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="password_confirmation">{{ __('Confirmar Nueva Contraseña') }}</label>
                                    <input id="password_confirmation" class="form-control @error('password_confirmation') is-invalid @enderror" type="password" name="password_confirmation" autocomplete="new-password">
                                    @error('password_confirmation')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>
                        </div>

                        <div class="d-flex justify-content-end mt-4">
                            <a href="{{ route('admin.users.index') }}" class="btn btn-secondary mr-2">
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