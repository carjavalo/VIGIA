<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Administración de Vehículos') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item active">Administración de Vehículos</li>
    </x-slot>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Lista de Vehículos</h3>
                    @if(auth()->user()->role && auth()->user()->role->nombre != 'Proveedor')
                        <div class="card-tools">
                            <button type="button" class="btn btn-success mr-2" id="btnImprimir">
                                <i class="fas fa-print mr-1"></i> Imprimir
                            </button>
                            <button id="export-excel" class="btn btn-success mr-2" data-toggle="tooltip" title="Exportar a Excel">
                                <i class="fas fa-file-excel"></i> Exportar a Excel
                            </button>
                            <a href="{{ route('admin.vehiculos.create') }}" class="btn btn-primary">
                                <i class="fas fa-plus mr-1"></i> Nuevo Vehículo
                            </a>
                        </div>
                    @endif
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
                        <table id="vehiculos-table" class="table table-bordered table-striped dataTable">
                            <thead>
                                <tr>
                                    <th>{{ __('Placa') }}</th>
                                    <th>{{ __('Marca') }}</th>
                                    <th>{{ __('Tipo Vehículo') }}</th>
                                    <th>{{ __('Año') }}</th>
                                    <th>{{ __('RTM Vence') }}</th>
                                    <th>{{ __('SOAT Vence') }}</th>
                                    <th>{{ __('Centro Costo') }}</th>
                                    <th>{{ __('Estado') }}</th>
                                    <th>{{ __('Combustible') }}</th>
                                    <th style="width: 15%;">{{ __('Acciones') }}</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($vehiculos as $vehiculo)
                                    <tr>
                                        <td>{{ $vehiculo->placa }}</td>
                                        <td>{{ $vehiculo->marca }}</td>
                                        <td>{{ $vehiculo->tipo_vehiculo }}</td>
                                        <td>{{ $vehiculo->modelo }}</td>
                                        <td>{{ $vehiculo->RTM_Vence ? $vehiculo->RTM_Vence->format('d/m/Y') : '' }}</td>
                                        <td>{{ $vehiculo->SOAT_Vence ? $vehiculo->SOAT_Vence->format('d/m/Y') : '' }}</td>
                                        <td>{{ $vehiculo->centroCosto ? Str::limit($vehiculo->centroCosto->nom_cent_costo, 25) : '' }}</td>
                                        <td>
                                            <span class="badge {{ $vehiculo->estado == 'Activo' ? 'badge-success' : ($vehiculo->estado == 'Inactivo' ? 'badge-danger' : 'badge-warning') }}">
                                                {{ $vehiculo->estado }}
                                            </span>
                                        </td>
                                        <td>{{ $vehiculo->combustible }}</td>
                                        <td>
                                            <div class="btn-group">
                                                @if(auth()->user()->role && auth()->user()->role->nombre != 'Proveedor')
                                                    {{-- Botones Ver y Editar: Visibles para Operadores y Administradores --}}
                                                    <a href="{{ route('admin.vehiculos.show', $vehiculo) }}" class="btn btn-primary btn-sm">
                                                        <i class="fas fa-eye"></i>
                                                    </a>
                                                    <a href="{{ route('admin.vehiculos.edit', $vehiculo) }}" class="btn btn-info btn-sm">
                                                        <i class="fas fa-edit"></i>
                                                    </a>

                                                    {{-- Botón Eliminar: Solo visible para Administradores, OCULTO para Operadores --}}
                                                    @if(auth()->user()->role && auth()->user()->role->nombre !== 'Operador')
                                                        <form action="{{ route('admin.vehiculos.destroy', $vehiculo) }}" method="POST" class="d-inline" onsubmit="return confirm('¿Está seguro que desea eliminar este vehículo?')">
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

    <!-- Modal de Error al Eliminar (Versión Simple) -->
    <div class="modal" id="errorModal" tabindex="-1" role="dialog" aria-labelledby="errorModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header bg-warning">
                    <h5 class="modal-title" id="errorModalLabel">
                        <i class="fas fa-exclamation-triangle mr-2"></i>
                        <span id="errorTitleText">Error en la operación</span>
                    </h5>
                    <button type="button" class="close" id="closeModalBtn" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <p id="errorMessageText" class="mb-0">Ha ocurrido un error al procesar su solicitud.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-primary" id="closeModalButtonFooter">
                        <i class="fas fa-times mr-1"></i> Cerrar
                    </button>
                </div>
            </div>
        </div>
    </div>

    @push('scripts')
    <!-- Dependencias necesarias para exportación -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.10.1/jszip.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.3.6/js/dataTables.buttons.min.js"></script>
    <script src="https://cdn.datatables.net/buttons/2.3.6/js/buttons.html5.min.js"></script>
    <style>
        /* Estilos para asegurar que el modal sea visible y cliqueable */
        /* Eliminamos el backdrop o lo hacemos transparente */
        .modal-backdrop {
            display: none !important; /* No mostrar el backdrop */
        }
        
        #errorModal {
            z-index: 1050 !important;
            position: fixed;
            display: none;
            width: 100%;
            height: 100%;
            overflow-x: hidden;
            overflow-y: auto;
            outline: 0;
        }
        
        .modal.show {
            display: block !important;
        }
        
        .modal-content {
            box-shadow: 0 5px 15px rgba(0,0,0,.5);
            border: 1px solid rgba(0,0,0,.2);
        }
        
        /* Hacer el botón más obvio para clic */
        #closeModalButtonFooter {
            font-weight: bold;
            min-width: 120px;
        }
    </style>
    <style media="print">
        /* Ocultar columna de acciones y botones de DataTables al imprimir */
        #vehiculos-table th:last-child,
        #vehiculos-table td:last-child,
        .dt-buttons,
        .dataTables_filter,
        .dataTables_length,
        .dataTables_paginate,
        .card-tools {
            display: none !important;
        }
        
        /* Ajustar estilos para impresión */
        .card {
            border: none !important;
            box-shadow: none !important;
        }
        
        .card-header {
            background-color: white !important;
            border-bottom: 1px solid #000 !important;
        }
        
        body {
            font-size: 12pt;
        }
    </style>
    <script>
        $(document).ready(function() {
            // Mostrar modal de error si existe mensaje de error
            @if(session('error'))
            // Configurar el texto del modal
            $('#errorTitleText').text("{{ session('error_title') }}");
            $('#errorMessageText').text("{{ session('error_message') }}");
            
            // Mostrar el modal sin backdrop
            $('#errorModal').addClass('show').css('display', 'block');
            
            // Centrar el modal verticalmente
            var modalHeight = $('#errorModal .modal-dialog').outerHeight();
            var windowHeight = $(window).height();
            $('#errorModal .modal-dialog').css('margin-top', Math.max(0, (windowHeight - modalHeight) / 2));
            
            // Manejadores de eventos para cerrar el modal
            $('#closeModalBtn, #closeModalButtonFooter').on('click', function() {
                cerrarModalManualmente();
            });
            
            // También cerrar con la tecla ESC
            $(document).on('keyup', function(e) {
                if (e.key === "Escape") {
                    cerrarModalManualmente();
                }
            });
            @endif
            
            // Función para cerrar el modal manualmente
            function cerrarModalManualmente() {
                $('#errorModal').removeClass('show').css('display', 'none');
            }

            const table = $('#vehiculos-table').DataTable({
                responsive: true,
                autoWidth: false,
                processing: true,
                language: {
                    url: '{{ asset('js/datatables/i18n/es-ES.json') }}',
                    processing: "<span class='fa-stack fa-lg'><i class='fa fa-spinner fa-spin fa-stack-2x fa-fw'></i></span>&emsp;Procesando..."
                },
                columnDefs: [
                    { orderable: false, targets: 9 },
                    { responsivePriority: 1, targets: 0 },
                    { responsivePriority: 2, targets: 1 },
                    { responsivePriority: 3, targets: 9 }
                ],
                dom: 'Blfrtip',
                buttons: [
                    {
                        extend: 'excel',
                        text: 'Excel',
                        className: 'd-none',
                        title: 'Lista de Vehículos - VIGIA',
                        filename: 'Vehiculos_VIGIA_' + new Date().toLocaleDateString('es').replace(/\//g, '-'),
                        exportOptions: {
                            columns: [0, 1, 2, 3, 4, 5, 6, 7, 8]  // Excluir columna de acciones
                        }
                    }
                ],
                lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, "Todos"]],
                pageLength: 10,
                order: [[0, 'asc']]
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

            // Configuración del botón de imprimir
            $('#btnImprimir').on('click', function() {
                window.print();
            });
        });
    </script>
    @endpush
</x-adminlte-layout> 