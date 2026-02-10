<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Historial de Inicios de Sesión') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item active">Historial de Inicios de Sesión</li>
    </x-slot>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">{{ __('Tus inicios de sesión recientes') }}</h3>
                </div>
                <div class="card-body">
                    @if($logins->count() > 0)
                        <div class="table-responsive">
                            <table class="table table-bordered table-hover">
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
                                        <td>{{ $login->login_time->format('d/m/Y H:i:s') }}</td>
                                        <td>{{ $login->ip_address }}</td>
                                        <td>{{ $login->user_agent }}</td>
                                    </tr>
                                    @endforeach
                                </tbody>
                            </table>
                        </div>
                        <div class="mt-4 d-flex justify-content-center">
                            {{ $logins->links() }}
                        </div>
                    @else
                        <p class="text-center text-muted">{{ __('No hay registros de inicios de sesión.') }}</p>
                    @endif
                </div>
            </div>
        </div>
    </div>
</x-adminlte-layout> 