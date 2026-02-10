<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Detalles del Usuario') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.users.index') }}">Administración de Usuarios</a></li>
        <li class="breadcrumb-item active">Detalles</li>
    </x-slot>

    <div class="row">
        <div class="col-md-12">
            <div class="card card-primary card-outline">
                <div class="card-header">
                    <h3 class="card-title">Información del Usuario: {{ $user->nombre }} {{ $user->apellido1 }}</h3>
                    <div class="card-tools">
                        <a href="{{ route('admin.users.edit', $user) }}" class="btn btn-info btn-sm mr-2">
                            <i class="fas fa-edit mr-1"></i> Editar
                        </a>
                        <a href="{{ route('admin.users.index') }}" class="btn btn-secondary btn-sm">
                            <i class="fas fa-arrow-left mr-1"></i> Volver
                        </a>
                    </div>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-6">
                            <p><strong>ID:</strong> {{ $user->id }}</p>
                            <p><strong>Nombre:</strong> {{ $user->nombre }}</p>
                            <p><strong>Primer Apellido:</strong> {{ $user->apellido1 }}</p>
                            <p><strong>Segundo Apellido:</strong> {{ $user->apellido2 ?? 'N/A' }}</p>
                            <p><strong>Número de Identificación:</strong> {{ $user->identification_number ?? 'N/A' }}</p>
                        </div>
                        <div class="col-md-6">
                            <p><strong>Email:</strong> {{ $user->email }}</p>
                            <p><strong>Contacto:</strong> {{ $user->contacto ?? 'N/A' }}</p>
                            <p><strong>Rol:</strong> 
                                @if($user->role)
                                    <span class="badge badge-info">{{ $user->role->nombre }}</span>
                                @else
                                    <span class="badge badge-secondary">Sin rol</span>
                                @endif
                            </p>
                            <p><strong>Estado:</strong> 
                                <span class="badge {{ $user->estado == 'Activo' ? 'badge-success' : 'badge-danger' }}">
                                    {{ $user->estado }}
                                </span>
                            </p>
                            <p><strong>Fecha de registro:</strong> {{ $user->created_at->format('d/m/Y H:i') }}</p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Historial de Inicios de Sesión (Últimos 5)</h3>
                </div>
                <div class="card-body p-0">
                    @php
                        $logins = $user->logins()->orderBy('login_time', 'desc')->take(5)->get();
                    @endphp

                    @if($logins->count())
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th>{{ __('Fecha y Hora') }}</th>
                                    <th>{{ __('Dirección IP') }}</th>
                                    <th>{{ __('Navegador') }}</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($logins as $login)
                                <tr>
                                    <td>{{ $login->login_time ? $login->login_time->format('d/m/Y H:i:s') : 'N/A' }}</td>
                                    <td>{{ $login->ip_address }}</td>
                                    <td>{{ Str::limit($login->user_agent, 70) }}</td>
                                </tr>
                                @endforeach
                            </tbody>
                        </table>
                    @else
                        <p class="text-center text-muted p-3">{{ __('No hay registros de inicios de sesión para este usuario.') }}</p>
                    @endif
                </div>
            </div>
        </div>
    </div>
</x-adminlte-layout> 