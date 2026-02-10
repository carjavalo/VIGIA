<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">Centros de Costos</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item active">Centros de Costos</li>
    </x-slot>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Administración de Centros de Costos</h3>
                    <div class="card-tools">
                        <button id="print-button" class="btn btn-info mr-2" data-toggle="tooltip" title="Imprimir tabla">
                            <i class="fas fa-print"></i> Imprimir
                        </button>
                        <button id="export-excel" class="btn btn-success mr-2" data-toggle="tooltip" title="Exportar a Excel">
                            <i class="fas fa-file-excel"></i> Exportar a Excel
                        </button>
                        <a href="{{ route('admin.centros-costos.create') }}" class="btn btn-primary">
                            <i class="fas fa-plus mr-1"></i> Nuevo Centro de Costo
                        </a>
                    </div>
                </div>
                <div class="card-body">
                    @if (session('status'))
                        <div class="alert alert-success alert-dismissible">
                            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">×</button>
                            <h5><i class="icon fas fa-check"></i> ¡Éxito!</h5>
                            {{ session('status') }}
                        </div>
                    @endif

                    @if (session('error'))
                        <div class="alert alert-danger alert-dismissible">
                            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">×</button>
                            <h5><i class="icon fas fa-ban"></i> ¡Error!</h5>
                            {{ session('error') }}
                        </div>
                    @endif

                    <div class="mb-4">
                        <span class="text-secondary">Total registros en la base de datos: {{ count($centrosCostos) }}</span>
                    </div>

                    <div class="table-responsive">
                        <table id="tabla-centros-costos" class="table table-bordered table-striped dataTable">
                            <thead>
                                <tr>
                                    <th>Códigos</th>
                                    <th>Nombre</th>
                                    <th>Estado</th>
                                    <th>Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($centrosCostos as $centroCosto)
                                    <tr>
                                        <td>{{ $centroCosto->codigo_cent_costo }}</td>
                                        <td>{{ $centroCosto->nom_cent_costo }}</td>
                                        <td>
                                            <span class="badge {{ $centroCosto->estado == 'Activo' ? 'badge-success' : 'badge-danger' }}">
                                                {{ $centroCosto->estado }}
                                            </span>
                                        </td>
                                        <td>
                                            <div class="btn-group">
                                                <a href="{{ route('admin.centros-costos.edit', $centroCosto) }}" class="btn btn-info btn-sm">
                                                    <i class="fas fa-edit"></i> Editar
                                                </a>
                                                <form action="{{ route('admin.centros-costos.destroy', $centroCosto) }}" method="POST" class="d-inline" onsubmit="return confirm('¿Está seguro que desea eliminar este centro de costo?');">
                                                    @csrf
                                                    @method('DELETE')
                                                    <button type="submit" class="btn btn-danger btn-sm">
                                                        <i class="fas fa-trash"></i> Eliminar
                                                    </button>
                                                </form>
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
    <script src="https://cdn.datatables.net/buttons/2.3.6/js/dataTables.buttons.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.3.6/js/buttons.html5.min.js"></script>
    <script>
        $(document).ready(function() {
            const table = $('#tabla-centros-costos').DataTable({
                // Opciones para mostrar todos los registros
                lengthMenu: [
                    [10, 25, 50, 100, -1],
                    [10, 25, 50, 100, 'Todos']
                ],
                pageLength: 10, // Mostrar 10 por defecto
                
                // Habilitar todas las características
                paging: true,           // Paginación
                searching: true,        // Búsqueda
                ordering: true,         // Ordenamiento
                info: true,             // Información
                
                // Botones de exportación
                dom: 'Blfrtip',
                buttons: [
                    {
                        extend: 'excel',
                        text: 'Excel',
                        className: 'd-none',
                        title: 'Centros de Costos - VIGIA',
                        filename: 'CentrosCostos_VIGIA_' + new Date().toLocaleDateString('es').replace(/\//g, '-'),
                        exportOptions: {
                            columns: [0, 1, 2]  // Excluir columna de acciones
                        }
                    }
                ],
                
                // Idioma español
                language: {
                    "sProcessing":     "Procesando...",
                    "sLengthMenu":     "Mostrar _MENU_ registros",
                    "sZeroRecords":    "No se encontraron resultados",
                    "sEmptyTable":     "Ningún dato disponible en esta tabla",
                    "sInfo":           "Mostrando registros del _START_ al _END_ de un total de _TOTAL_ registros",
                    "sInfoEmpty":      "Mostrando registros del 0 al 0 de un total de 0 registros",
                    "sInfoFiltered":   "(filtrado de un total de _MAX_ registros)",
                    "sInfoPostFix":    "",
                    "sSearch":         "Buscar:",
                    "sUrl":            "",
                    "sInfoThousands":  ",",
                    "sLoadingRecords": "Cargando...",
                    "oPaginate": {
                        "sFirst":    "Primero",
                        "sLast":     "Último",
                        "sNext":     "Siguiente",
                        "sPrevious": "Anterior"
                    },
                    "oAria": {
                        "sSortAscending":  ": Activar para ordenar la columna de manera ascendente",
                        "sSortDescending": ": Activar para ordenar la columna de manera descendente"
                    },
                    "buttons": {
                        "copy": "Copiar",
                        "colvis": "Visibilidad",
                        "collection": "Colección",
                        "colvisRestore": "Restaurar visibilidad",
                        "copyKeys": "Presione ctrl o u2318 + C para copiar los datos de la tabla al portapapeles del sistema.",
                        "copySuccess": {
                            "1": "Copiada 1 fila al portapapeles",
                            "_": "Copiadas %ds fila al portapapeles"
                        },
                        "copyTitle": "Copiar al portapapeles",
                        "csv": "CSV",
                        "excel": "Excel",
                        "pageLength": {
                            "-1": "Mostrar todas las filas",
                            "_": "Mostrar %d filas"
                        },
                        "pdf": "PDF",
                        "print": "Imprimir",
                        "renameState": "Cambiar nombre",
                        "updateState": "Actualizar",
                        "createState": "Crear Estado",
                        "removeAllStates": "Remover Estados",
                        "removeState": "Remover",
                        "savedStates": "Estados Guardados",
                        "stateRestore": "Estado %d"
                    }
                },
                
                // Columna de acciones no ordenable
                columnDefs: [
                    { orderable: false, targets: 3 }
                ],
                
                // Callback al inicializar
                initComplete: function(settings, json) {
                    console.log("DataTable inicializada con " + this.api().rows().count() + " registros.");
                }
            });
            
            // Inicializar tooltips
            $('[data-toggle="tooltip"]').tooltip();
            
            // Efecto de hover para el botón de impresión
            $('#print-button').hover(
                function() { $(this).addClass('animate__animated animate__pulse'); },
                function() { $(this).removeClass('animate__animated animate__pulse'); }
            );
            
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
            
            // Función de impresión personalizada con animación
            $('#print-button').on('click', function() {
                // Mostrar efecto de carga
                Swal.fire({
                    title: 'Preparando impresión',
                    html: '<div class="d-flex justify-content-center">' +
                          '<div class="spinner-border text-primary" role="status">' +
                          '<span class="sr-only">Generando...</span>' +
                          '</div></div>' +
                          '<p class="mt-2">Generando vista de impresión...</p>',
                    showConfirmButton: false,
                    allowOutsideClick: false,
                    didOpen: () => {
                        // Crear una ventana de impresión personalizada con animación
                        setTimeout(() => {
                            // Generar contenido de impresión
                            let printContents = `
                                <html>
                                <head>
                                    <title>Centros de Costos - VIGIA</title>
                                    <style>
                                        @keyframes fadeIn {
                                            from { opacity: 0; }
                                            to { opacity: 1; }
                                        }
                                        body { 
                                            font-family: Arial, sans-serif; 
                                            animation: fadeIn 0.5s ease-in;
                                        }
                                        table { 
                                            width: 100%; 
                                            border-collapse: collapse; 
                                            margin-bottom: 20px; 
                                        }
                                        th, td { 
                                            border: 1px solid #ddd; 
                                            padding: 10px; 
                                            text-align: left; 
                                        }
                                        th { 
                                            background-color: #3c8dbc; 
                                            color: white; 
                                        }
                                        tr:nth-child(even) {
                                            background-color: #f2f2f2;
                                        }
                                        .header { 
                                            text-align: center; 
                                            margin-bottom: 30px; 
                                            border-bottom: 2px solid #3c8dbc;
                                            padding-bottom: 10px;
                                        }
                                        .header h1 { 
                                            margin-bottom: 5px; 
                                            color: #3c8dbc;
                                        }
                                        .date { 
                                            text-align: right; 
                                            margin-bottom: 20px; 
                                            font-style: italic;
                                        }
                                        .footer { 
                                            text-align: center; 
                                            margin-top: 30px; 
                                            font-size: 12px;
                                            border-top: 1px solid #ddd;
                                            padding-top: 10px;
                                        }
                                        .badge { 
                                            padding: 5px 10px; 
                                            border-radius: 4px; 
                                            font-size: 12px;
                                            display: inline-block;
                                            font-weight: bold;
                                        }
                                        .badge-success { background-color: #28a745; color: white; }
                                        .badge-danger { background-color: #dc3545; color: white; }
                                    </style>
                                </head>
                                <body>
                                    <div class="header">
                                        <h1>VIGIA - Centros de Costos</h1>
                                        <p>Hospital Universitario del Valle</p>
                                    </div>
                                    <div class="date">Fecha de generación: ${new Date().toLocaleDateString()} ${new Date().toLocaleTimeString()}</div>
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>Códigos</th>
                                                <th>Nombre</th>
                                                <th>Estado</th>
                                            </tr>
                                        </thead>
                                        <tbody>`;
                            
                            // Obtener los datos de la tabla filtrados
                            const table = $('#tabla-centros-costos').DataTable();
                            table.rows({ search: 'applied' }).every(function(rowIdx, tableLoop, rowLoop) {
                                const data = this.data();
                                if (data) {
                                    printContents += '<tr>';
                                    for (let i = 0; i < 3; i++) {  // Solo las 3 primeras columnas, excluimos acciones
                                        printContents += `<td>${data[i]}</td>`;
                                    }
                                    printContents += '</tr>';
                                }
                            });
                            
                            printContents += `
                                        </tbody>
                                    </table>
                                    <div class="footer">
                                        <p>Total de registros: ${table.rows({ search: 'applied' }).count()}</p>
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
                                
                                // Mostrar un efecto antes de imprimir
                                setTimeout(() => {
                                    printWindow.focus();
                                    printWindow.print();
                                    printWindow.onafterprint = function() {
                                        printWindow.close();
                                        // Mostrar mensaje de éxito
                                        Swal.fire({
                                            title: '¡Completado!',
                                            text: 'Documento generado correctamente',
                                            icon: 'success',
                                            timer: 2000,
                                            showConfirmButton: false
                                        });
                                    };
                                }, 500);
                            };
                        }, 1000);
                    }
                });
            });
        });
    </script>
    @endpush
</x-adminlte-layout> 