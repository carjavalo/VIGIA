<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Administración de Insumos') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item active">Administración de Insumos</li>
    </x-slot>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Lista de Insumos</h3>
                    <div class="card-tools">
                        <button id="print-button" class="btn btn-info mr-2" data-toggle="tooltip" title="Imprimir tabla">
                            <i class="fas fa-print"></i> Imprimir
                        </button>
                        <button id="export-excel" class="btn btn-success mr-2" data-toggle="tooltip" title="Exportar a Excel">
                            <i class="fas fa-file-excel"></i> Exportar a Excel
                        </button>
                        @if(Auth::user()->role && Auth::user()->role->nombre !== 'Proveedor')
                            <a href="{{ route('admin.insumos.create') }}" class="btn btn-primary">
                                <i class="fas fa-plus mr-1"></i> Nuevo Insumo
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

                    @if(session('error'))
                        <div class="alert alert-danger alert-dismissible">
                            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">×</button>
                            <h5><i class="icon fas fa-ban"></i> ¡Error!</h5>
                            {{ session('error') }}
                        </div>
                    @endif

                    <div class="table-responsive">
                        <table id="insumos-table" class="table table-bordered table-striped dataTable">
                            <thead>
                                <tr>
                                    <th>{{ __('Código') }}</th>
                                    <th>{{ __('Nombre') }}</th>
                                    <th>{{ __('Tipo') }}</th>
                                    <th>{{ __('Marca') }}</th>
                                    <th>{{ __('Costo Unitario') }}</th>
                                    <th>{{ __('Estado') }}</th>
                                    @if(Auth::user()->role && Auth::user()->role->nombre !== 'Proveedor')
                                        <th style="width: 15%;">{{ __('Acciones') }}</th>
                                    @endif
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($insumos as $insumo)
                                    <tr>
                                        <td>{{ $insumo->codigo }}</td>
                                        <td>{{ $insumo->nombre }}</td>
                                        <td>{{ $insumo->tipo_insumo }}</td>
                                        <td>{{ $insumo->marca ?? 'N/A' }}</td>
                                        <td class="text-right">${{ number_format($insumo->costo_unitario, 0, ',', '.') }}</td>
                                        <td>
                                            <span class="badge {{ $insumo->estado == 'Activo' ? 'badge-success' : 'badge-danger' }}">
                                                {{ $insumo->estado }}
                                            </span>
                                        </td>
                                        @if(Auth::user()->role && Auth::user()->role->nombre !== 'Proveedor')
                                            <td>
                                                <div class="btn-group">
                                                    {{-- Botones Ver y Editar: Visibles para Operadores y Administradores --}}
                                                    <a href="{{ route('admin.insumos.show', $insumo) }}" class="btn btn-primary btn-sm">
                                                        <i class="fas fa-eye"></i>
                                                    </a>
                                                    <a href="{{ route('admin.insumos.edit', $insumo) }}" class="btn btn-info btn-sm">
                                                        <i class="fas fa-edit"></i>
                                                    </a>

                                                    {{-- Botón Eliminar: Solo visible para Administradores, OCULTO para Operadores --}}
                                                    @if(auth()->user()->role && auth()->user()->role->nombre !== 'Operador')
                                                        <form action="{{ route('admin.insumos.destroy', $insumo) }}" method="POST" class="d-inline" onsubmit="return confirm('¿Está seguro que desea eliminar este insumo?')">
                                                            @csrf
                                                            @method('DELETE')
                                                            <button type="submit" class="btn btn-danger btn-sm">
                                                                <i class="fas fa-trash"></i>
                                                            </button>
                                                        </form>
                                                    @endif
                                                </div>
                                            </td>
                                        @endif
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
    <script src="https://cdn.datatables.net/buttons/2.3.6/js/dataTables.buttons.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.3.6/js/buttons.html5.min.js"></script>
    <script>
        $(document).ready(function() {
            let columns = [
                { data: 'codigo', name: 'codigo' },
                { data: 'nombre', name: 'nombre' },
                { data: 'tipo_insumo', name: 'tipo_insumo' },
                { data: 'marca', name: 'marca' },
                { data: 'costo_unitario', name: 'costo_unitario', className: 'text-right', render: $.fn.dataTable.render.number('.', ',', 0, '$') },
                { data: 'estado', name: 'estado' },
            ];
            let columnDefs = [
                { responsivePriority: 1, targets: 0 },
                { responsivePriority: 2, targets: 1 }
            ];

            @if(Auth::user()->role && Auth::user()->role->nombre !== 'Proveedor')
                columns.push({ data: 'action', name: 'action', orderable: false, searchable: false, className: 'text-center' });
                columnDefs.push({ orderable: false, targets: 6 });
                columnDefs.push({ responsivePriority: 3, targets: 6 });
            @else
                 columnDefs.push({ responsivePriority: 3, targets: 5 });
            @endif

            const table = $('#insumos-table').DataTable({
                responsive: true,
                autoWidth: false,
                language: {
                    url: '{{ asset('js/datatables/i18n/es-ES.json') }}',
                },
                // Processing indicator removed as it's now server-side
                // Server-side processing can be added if needed later
                columns: columns,
                columnDefs: columnDefs,
                dom: 'Blfrtip',
                buttons: [
                    {
                        extend: 'excel',
                        text: 'Excel',
                        className: 'd-none',
                        title: 'Lista de Insumos - VIGIA',
                        filename: 'Insumos_VIGIA_' + new Date().toLocaleDateString('es').replace(/\//g, '-'),
                        exportOptions: {
                            columns: @if(Auth::user()->role && Auth::user()->role->nombre !== 'Proveedor')
                                     [0, 1, 2, 3, 4, 5]  // Excluir columna de acciones
                                   @else
                                     ':visible'
                                   @endif
                        }
                    }
                ],
                lengthMenu: [[10, 25, 50, -1], [10, 25, 50, "Todos"]],
                pageLength: 10,
                order: [[0, 'asc']] // Order by codigo by default
            });
            
            // Botón personalizado para exportar a Excel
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
            
            // Inicializar tooltips
            $('[data-toggle="tooltip"]').tooltip();
            
            // Función de impresión personalizada con animación
            $('#print-button').on('click', function() {
                // Mostrar efecto de carga
                Swal.fire({
                    title: 'Preparando impresión',
                    html: '<i class="fas fa-spinner fa-spin"></i> Generando vista de impresión...',
                    timerProgressBar: true,
                    showConfirmButton: false,
                    didOpen: () => {
                        // Crear una ventana de impresión personalizada después de un breve retraso
                        setTimeout(() => {
                            let printContents = `
                                <html>
                                <head>
                                    <title>Lista de Insumos - VIGIA</title>
                                    <style>
                                        body { font-family: Arial, sans-serif; }
                                        table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
                                        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
                                        th { background-color: #f2f2f2; }
                                        .header { text-align: center; margin-bottom: 20px; }
                                        .header h1 { margin-bottom: 5px; }
                                        .date { text-align: right; margin-bottom: 20px; }
                                        .footer { text-align: center; margin-top: 30px; font-size: 12px; }
                                        .text-right { text-align: right; }
                                        .badge { 
                                            padding: 3px 6px; 
                                            border-radius: 3px; 
                                            font-size: 12px;
                                        }
                                        .badge-success { background-color: #28a745; color: white; }
                                        .badge-danger { background-color: #dc3545; color: white; }
                                    </style>
                                </head>
                                <body>
                                    <div class="header">
                                        <h1>VIGIA - Lista de Insumos</h1>
                                        <p>Hospital Universitario del Valle</p>
                                    </div>
                                    <div class="date">Fecha: ${new Date().toLocaleDateString()}</div>
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>Código</th>
                                                <th>Nombre</th>
                                                <th>Tipo</th>
                                                <th>Marca</th>
                                                <th>Costo Unitario</th>
                                                <th>Estado</th>
                                            </tr>
                                        </thead>
                                        <tbody>`;
                            
                            // Obtener los datos de la tabla
                            @foreach($insumos as $insumo)
                                printContents += `
                                    <tr>
                                        <td>{{ $insumo->codigo }}</td>
                                        <td>{{ $insumo->nombre }}</td>
                                        <td>{{ $insumo->tipo_insumo }}</td>
                                        <td>{{ $insumo->marca ?? 'N/A' }}</td>
                                        <td class="text-right">${{ number_format($insumo->costo_unitario, 0, ',', '.') }}</td>
                                        <td>
                                            <span class="badge {{ $insumo->estado == 'Activo' ? 'badge-success' : 'badge-danger' }}">
                                                {{ $insumo->estado }}
                                            </span>
                                        </td>
                                    </tr>
                                `;
                            @endforeach
                            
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
                                // Agregar animación al imprimir
                                setTimeout(() => {
                                    printWindow.print();
                                    printWindow.close();
                                }, 500);
                            };
                        }, 800);
                    }
                });
            });
        });
    </script>
    @endpush
</x-adminlte-layout> 