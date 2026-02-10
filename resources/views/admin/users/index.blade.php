<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Administración de Usuarios') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item active">Administración de Usuarios</li>
    </x-slot>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Lista de Usuarios</h3>
                    <div class="card-tools">
                        <button id="print-button" class="btn btn-info mr-2" data-toggle="tooltip" title="Imprimir tabla">
                            <i class="fas fa-print"></i> Imprimir
                        </button>
                        <button id="export-excel" class="btn btn-success mr-2" data-toggle="tooltip" title="Exportar a Excel">
                            <i class="fas fa-file-excel"></i> Exportar a Excel
                        </button>
                        {{-- Botón "Nuevo Usuario" solo visible para Administradores --}}
                        @if(auth()->user()->role && auth()->user()->role->nombre === 'Administrador')
                            <a href="{{ route('admin.users.create') }}" class="btn btn-primary">
                                <i class="fas fa-plus mr-1"></i> Nuevo Usuario
                            </a>
                        @endif
                    </div>
                </div>
                <div class="card-body">
                    @if(session('success'))
                        <div class="alert alert-success alert-dismissible">
                            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">×</button>
                            <h5><i class="icon fas fa-check"></i> ¡Éxito!</h5>
                            {{ session('success') }}
                        </div>
                    @endif

                    <div class="table-responsive">
                        <table id="users-table" class="table table-bordered table-striped dataTable">
                            <thead>
                                <tr>
                                    <th>{{ __('Nombre') }}</th>
                                    <th>{{ __('1er Apellido') }}</th>
                                    <th>{{ __('2do Apellido') }}</th>
                                    <th>{{ __('Identificación') }}</th>
                                    <th>{{ __('Correo') }}</th>
                                    <th>{{ __('Contacto') }}</th>
                                    <th>{{ __('Rol') }}</th>
                                    <th>{{ __('Estado') }}</th>
                                    <th>{{ __('Fecha Registro') }}</th>
                                    <th style="width: 15%;">{{ __('Acciones') }}</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($users as $user)
                                    <tr>
                                        <td>{{ $user->nombre }}</td>
                                        <td>{{ $user->apellido1 }}</td>
                                        <td>{{ $user->apellido2 ?? 'N/A' }}</td>
                                        <td>{{ $user->identification_number ?? 'N/A' }}</td>
                                        <td>{{ $user->email }}</td>
                                        <td>{{ $user->contacto ?? 'N/A' }}</td>
                                        <td>
                                            @if($user->role)
                                                <span class="badge badge-info">{{ $user->role->nombre }}</span>
                                            @else
                                                <span class="badge badge-secondary">Sin rol</span>
                                            @endif
                                        </td>
                                        <td>
                                            <span class="badge {{ $user->estado == 'Activo' ? 'badge-success' : 'badge-danger' }}">
                                                {{ $user->estado }}
                                            </span>
                                        </td>
                                        <td>{{ $user->created_at ? $user->created_at->format('d/m/Y') : 'N/A' }}</td>
                                        <td>
                                            <div class="btn-group">
                                                @if(auth()->user()->role && auth()->user()->role->nombre === 'Administrador')
                                                    {{-- Administradores tienen acceso completo --}}
                                                    <a href="{{ route('admin.users.show', $user) }}" class="btn btn-primary btn-sm">
                                                        <i class="fas fa-eye"></i>
                                                    </a>
                                                    <a href="{{ route('admin.users.edit', $user) }}" class="btn btn-info btn-sm">
                                                        <i class="fas fa-edit"></i>
                                                    </a>
                                                    <form action="{{ route('admin.users.destroy', $user) }}" method="POST" class="d-inline" onsubmit="return confirm('¿Estás seguro que deseas eliminar este usuario?')">
                                                        @csrf
                                                        @method('DELETE')
                                                        <button type="submit" class="btn btn-danger btn-sm">
                                                            <i class="fas fa-trash"></i>
                                                        </button>
                                                    </form>
                                                @elseif(auth()->user()->role && auth()->user()->role->nombre === 'Operador')
                                                    {{-- Operadores tienen acceso limitado según especificaciones --}}

                                                    {{-- Botón VER: Visible para Operadores y Proveedores, OCULTO para Administradores --}}
                                                    @if($user->role && in_array($user->role->nombre, ['Operador', 'Proveedor']))
                                                        <a href="{{ route('admin.users.show', $user) }}" class="btn btn-primary btn-sm">
                                                            <i class="fas fa-eye"></i>
                                                        </a>
                                                    @endif

                                                    {{-- Botón EDITAR: Visible para su propio registro y Proveedores, OCULTO para otros Operadores y Administradores --}}
                                                    @if($user->id == auth()->user()->id || ($user->role && $user->role->nombre === 'Proveedor'))
                                                        <a href="{{ route('admin.users.edit', $user) }}" class="btn btn-info btn-sm">
                                                            <i class="fas fa-edit"></i>
                                                        </a>
                                                    @endif

                                                    {{-- Botón ELIMINAR: SOLO visible para Proveedores (no su propio registro, no otros Operadores, no Administradores) --}}
                                                    @if($user->role && $user->role->nombre === 'Proveedor' && $user->id != auth()->user()->id)
                                                        <form action="{{ route('admin.users.destroy', $user) }}" method="POST" class="d-inline" onsubmit="return confirm('¿Estás seguro que deseas eliminar este usuario?')">
                                                            @csrf
                                                            @method('DELETE')
                                                            <button type="submit" class="btn btn-danger btn-sm">
                                                                <i class="fas fa-trash"></i>
                                                            </button>
                                                        </form>
                                                    @endif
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

    @push('scripts')
    <!-- Dependencias necesarias para exportación -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.10.1/jszip.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.70/pdfmake.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.70/vfs_fonts.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.3.6/js/dataTables.buttons.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.3.6/js/buttons.html5.min.js"></script>
    <script>
        $(document).ready(function() {
            // Inicializar DataTable con configuración de botones
            const table = $('#users-table').DataTable({
                responsive: true,
                autoWidth: false,
                language: {
                    url: '{{ asset('js/datatables/i18n/es-ES.json') }}',
                },
                columnDefs: [
                    { orderable: false, targets: 9 },
                    { responsivePriority: 1, targets: 0 },
                    { responsivePriority: 2, targets: 4 },
                    { responsivePriority: 3, targets: 9 }
                ],
                dom: 'Blfrtip',
                buttons: [
                    {
                        extend: 'excel',
                        text: 'Excel',
                        className: 'd-none',
                        title: 'Lista de Usuarios - VIGIA',
                        filename: 'Usuarios_VIGIA_' + new Date().toLocaleDateString('es').replace(/\//g, '-'),
                        exportOptions: {
                            columns: [0, 1, 2, 3, 4, 5, 6, 7, 8]  // Excluir columna de acciones
                        }
                    }
                ],
                lengthMenu: [[10, 25, 50, -1], [10, 25, 50, "Todos"]],
                pageLength: 10,
                order: [[0, 'asc']] // Ordenar por nombre por defecto
            });

            // Inicializar tooltips
            $('[data-toggle="tooltip"]').tooltip();
            
            // Configurar botón de exportación a Excel
            $('#export-excel').on('click', function() {
                // Mostrar loader
                Swal.fire({
                    title: 'Exportando datos',
                    html: '<i class="fas fa-spinner fa-spin"></i> Preparando archivo Excel...',
                    showConfirmButton: false,
                    allowOutsideClick: false
                });
                
                // Activar el botón de exportación de DataTables
                setTimeout(function() {
                    table.button(0).trigger();
                    Swal.close();
                }, 100);
            });
            
            // Función de impresión personalizada con animación
            $('#print-button').on('click', function() {
                // Mostrar efecto de carga
                Swal.fire({
                    title: 'Preparando impresión',
                    html: 'Generando vista de impresión...',
                    timerProgressBar: true,
                    didOpen: () => {
                        Swal.showLoading();
                        
                        // Crear una ventana de impresión personalizada después de un breve retraso
                        setTimeout(() => {
                            // Obtener los datos actuales de la tabla (respetando filtros y ordenamiento)
                            const filteredData = table.rows({ search: 'applied' }).data();
                            
                            // Crear contenido para imprimir
                            let printContents = `
                                <html>
                                <head>
                                    <title>Lista de Usuarios - VIGIA</title>
                                    <style>
                                        body { font-family: Arial, sans-serif; }
                                        table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
                                        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
                                        th { background-color: #f2f2f2; }
                                        .header { text-align: center; margin-bottom: 20px; }
                                        .header h1 { margin-bottom: 5px; }
                                        .date { text-align: right; margin-bottom: 20px; }
                                        .footer { text-align: center; margin-top: 30px; font-size: 12px; }
                                    </style>
                                </head>
                                <body>
                                    <div class="header">
                                        <h1>VIGIA - Lista de Usuarios</h1>
                                        <p>Hospital Universitario del Valle</p>
                                    </div>
                                    <div class="date">Fecha: ${new Date().toLocaleDateString()}</div>
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>Nombre</th>
                                                <th>1er Apellido</th>
                                                <th>2do Apellido</th>
                                                <th>Identificación</th>
                                                <th>Correo</th>
                                                <th>Contacto</th>
                                                <th>Rol</th>
                                                <th>Estado</th>
                                                <th>Fecha Registro</th>
                                            </tr>
                                        </thead>
                                        <tbody>`;
                            
                            // Recorrer las filas filtradas y añadirlas al contenido
                            table.rows({ search: 'applied' }).every(function() {
                                const data = this.data();
                                printContents += '<tr>';
                                // Añadir solo las columnas visibles excepto la de acciones
                                for (let i = 0; i < data.length - 1; i++) {
                                    printContents += `<td>${data[i]}</td>`;
                                }
                                printContents += '</tr>';
                            });
                            
                            printContents += `
                                        </tbody>
                                    </table>
                                    <div class="footer">
                                        <p>Documento generado desde el sistema VIGIA el ${new Date().toLocaleString()}</p>
                                    </div>
                                </body>
                                </html>
                            `;
                            
                            // Crear la ventana de impresión
                            const printWindow = window.open('', '_blank');
                            printWindow.document.write(printContents);
                            printWindow.document.close();
                            
                            // Esperar a que se carguen los estilos
                            printWindow.onload = function() {
                                Swal.close();
                                printWindow.focus();
                                printWindow.print();
                                printWindow.close();
                            };
                        }, 1000);
                    }
                });
            });
        });
    </script>
    @endpush
</x-adminlte-layout> 