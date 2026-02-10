<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Accesos Generales') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item active">Accesos Generales</li>
    </x-slot>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Historial de Inicios de Sesión de Todos los Usuarios</h3>
                </div>
                <div class="card-body">
                    @if(session('status'))
                        <div class="alert alert-success alert-dismissible">
                            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">×</button>
                            <h5><i class="icon fas fa-check"></i> ¡Éxito!</h5>
                            {{ session('status') }}
                        </div>
                    @endif

                    <div class="table-responsive">
                        <table id="access-logs-table" class="table table-bordered table-striped dataTable">
                            <thead>
                                <tr>
                                    <th>{{ __('Usuario') }}</th>
                                    <th>{{ __('Rol') }}</th>
                                    <th>{{ __('Fecha y Hora') }}</th>
                                    <th>{{ __('Dirección IP') }}</th>
                                    <th>{{ __('Dispositivo') }}</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($logins as $login)
                                    <tr>
                                        <td>
                                            {{ $login->user->name ?? __('Usuario eliminado') }}
                                        </td>
                                        <td>
                                            @if($login->user && $login->user->role)
                                                <span class="badge badge-info">{{ $login->user->role->nombre }}</span>
                                            @else
                                                <span class="badge badge-secondary">{{ __('Sin rol') }}</span>
                                            @endif
                                        </td>
                                        <td>{{ $login->login_time->format('d/m/Y H:i:s') }}</td>
                                        <td>{{ $login->ip_address }}</td>
                                        <td>
                                            <span class="text-sm" title="{{ $login->user_agent }}">
                                                {{ Str::limit($login->user_agent, 60) }}
                                            </span>
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    @push('scripts')
    <script>
        $(document).ready(function() {
            $('#access-logs-table').DataTable({
                responsive: true,
                autoWidth: false,
                language: {
                    url: '{{ asset('js/datatables/i18n/es-ES.json') }}',
                },
                columnDefs: [
                    { responsivePriority: 1, targets: 0 },
                    { responsivePriority: 2, targets: 2 }
                ],
                dom: 'Blfrtip',
                buttons: [
                    'excel', 'pdf'
                ],
                lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, "Todos"]],
                pageLength: 10,
                order: [[2, 'desc']]
            });
        });
    </script>
    @endpush
</x-adminlte-layout> 