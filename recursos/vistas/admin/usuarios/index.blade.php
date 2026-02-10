<x-app-layout>
    <x-slot name="header">
        <div class="flex justify-between items-center">
            <h2 class="font-semibold text-xl text-gray-800 leading-tight">
                {{ __('Administración de Usuarios') }}
            </h2>
        </div>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg">
                <div class="p-6 text-gray-900">
                    
                    @if(session('success'))
                        <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded relative mb-4" role="alert">
                            <span class="block sm:inline">{{ session('success') }}</span>
                        </div>
                    @endif

                    <div class="mb-4">
                        @if(auth()->user()->role && auth()->user()->role->nombre != 'Proveedor')
                        <a href="{{ route('admin.users.create') }}" class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">
                            <i class="fas fa-plus mr-2"></i>{{ __('Nuevo Usuario') }}
                        </a>
                        @endif
                    </div>

                    <div class="overflow-x-auto">
                        <table id="users-table" class="display responsive nowrap w-full">
                            <thead>
                                <tr>
                                    <th>{{ __('Nombre') }}</th>
                                    <th>{{ __('Apellido') }}</th>
                                    <th>{{ __('Apellido') }}</th>
                                    <th>{{ __('Identificación') }}</th>
                                    <th>{{ __('Correo') }}</th>
                                    <th>{{ __('Contacto') }}</th>
                                    <th>{{ __('Rol') }}</th>
                                    <th>{{ __('Estado') }}</th>
                                    <th>{{ __('Fecha de Registro') }}</th>
                                    <th>{{ __('Acciones') }}</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($users as $user)
                                    <tr>
                                        <td>{{ $user->nombre }}</td>
                                        <td>{{ $user->apellido1 }}</td>
                                        <td>{{ $user->apellido2 }}</td>
                                        <td>{{ $user->identification_number ?? 'No asignado' }}</td>
                                        <td>{{ $user->email }}</td>
                                        <td>{{ $user->contacto ?? 'No asignado' }}</td>
                                        <td>
                                            @if($user->role)
                                                <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-blue-100 text-blue-800">
                                                    {{ $user->role->nombre }}
                                                </span>
                                            @else
                                                <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-gray-100 text-gray-800">
                                                    Sin rol
                                                </span>
                                            @endif
                                        </td>
                                        <td>
                                            @if($user->estado == 'Activo')
                                                <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-green-100 text-green-800">
                                                    {{ $user->estado }}
                                                </span>
                                            @else
                                                <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-red-100 text-red-800">
                                                    {{ $user->estado }}
                                                </span>
                                            @endif
                                        </td>
                                        <td>{{ $user->created_at ? $user->created_at->format('d/m/Y H:i') : 'No disponible' }}</td>
                                        <td>
                                            <div class="flex space-x-2">
                                                @if(auth()->user()->role && auth()->user()->role->nombre != 'Proveedor')
                                                <a href="{{ route('admin.users.show', $user) }}" class="bg-blue-500 hover:bg-blue-700 text-white text-xs py-1 px-2 rounded">
                                                    {{ __('Ver') }}
                                                </a>
                                                <a href="{{ route('admin.users.edit', $user) }}" class="bg-indigo-500 hover:bg-indigo-700 text-white text-xs py-1 px-2 rounded">
                                                    {{ __('Editar') }}
                                                </a>
                                                <form action="{{ route('admin.users.destroy', $user) }}" method="POST" class="inline-block">
                                                    @csrf
                                                    @method('DELETE')
                                                    <button type="submit" class="bg-orange-500 hover:bg-orange-700 text-white text-xs py-1 px-2 rounded" onclick="return confirm('¿Estás seguro que deseas eliminar este usuario?')">
                                                        {{ __('Eliminar') }}
                                                    </button>
                                                </form>
                                                @endif
                                            </div>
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

    @push('styles')
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.4/css/jquery.dataTables.min.css">
    <link rel="stylesheet" href="https://cdn.datatables.net/responsive/2.4.1/css/responsive.dataTables.min.css">
    <style>
        .dataTables_wrapper .dataTables_filter input {
            padding: 0.375rem 0.75rem;
            font-size: 0.875rem;
            line-height: 1.5;
            color: #495057;
            background-color: #fff;
            background-clip: padding-box;
            border: 1px solid #ced4da;
            border-radius: 0.25rem;
            transition: border-color 0.15s ease-in-out, box-shadow 0.15s ease-in-out;
        }
        
        .dataTables_wrapper .dataTables_length select {
            padding: 0.375rem 1.75rem 0.375rem 0.75rem;
            font-size: 0.875rem;
            font-weight: 400;
            line-height: 1.5;
            color: #495057;
            background-color: #fff;
            border: 1px solid #ced4da;
            border-radius: 0.25rem;
            transition: background-color 0.15s ease-in-out, border-color 0.15s ease-in-out, box-shadow 0.15s ease-in-out;
        }
    </style>
    @endpush

    @push('scripts')
    <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/responsive/2.4.1/js/dataTables.responsive.min.js"></script>
    <script>
        $(document).ready(function() {
            $('#users-table').DataTable({
                responsive: true,
                language: {
                    url: '//cdn.datatables.net/plug-ins/1.13.4/i18n/es-ES.json',
                },
                columnDefs: [
                    { orderable: false, targets: 9 },
                    { responsivePriority: 1, targets: 0 },
                    { responsivePriority: 2, targets: 1 },
                    { responsivePriority: 3, targets: 9 }
                ],
                dom: '<"flex flex-col md:flex-row justify-between"lf>rtip',
                lengthMenu: [[10, 25, 50, -1], [10, 25, 50, "Todos"]],
                pageLength: 10,
                order: [[0, 'desc']]
            });
        });
    </script>
    @endpush
</x-app-layout> 