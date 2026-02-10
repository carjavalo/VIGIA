<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Eventos Vehiculares') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('dashboard') }}">Inicio</a></li>
        <li class="breadcrumb-item active">Eventos Vehiculares</li>
    </x-slot>

    <div class="container-fluid">
        <div class="row">
            <div class="col-12">
                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">
                            <i class="fas fa-calendar-alt mr-2"></i>
                            Gestión de Eventos Vehiculares
                        </h3>
                        <div class="card-tools">
                            <a href="{{ route('eventos-vehiculares.create') }}" class="btn btn-primary btn-sm">
                                <i class="fas fa-plus"></i> Nuevo Evento
                            </a>
                            <button type="button" class="btn btn-success btn-sm" id="exportar-excel">
                                <i class="fas fa-file-excel"></i> Exportar Excel
                            </button>
                        </div>
                    </div>

                    <div class="card-body">
                        <!-- Filtros -->
                        <div class="row mb-3">
                            <div class="col-md-3">
                                <label for="filtro-placa">Vehículo:</label>
                                <select id="filtro-placa" class="form-control select2" style="width: 100%;">
                                    <option value="">Todos los vehículos</option>
                                    @foreach($vehiculos as $vehiculo)
                                        <option value="{{ $vehiculo->placa }}" 
                                                {{ $filtros['placa'] == $vehiculo->placa ? 'selected' : '' }}>
                                            {{ $vehiculo->placa }} - {{ $vehiculo->marca }} {{ $vehiculo->modelo }}
                                        </option>
                                    @endforeach
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label for="filtro-fecha-inicio">Fecha Inicio:</label>
                                <input type="date" id="filtro-fecha-inicio" class="form-control" 
                                       value="{{ $filtros['fecha_inicio'] }}">
                            </div>
                            <div class="col-md-3">
                                <label for="filtro-fecha-fin">Fecha Fin:</label>
                                <input type="date" id="filtro-fecha-fin" class="form-control" 
                                       value="{{ $filtros['fecha_fin'] }}">
                            </div>
                            <div class="col-md-3">
                                <label for="filtro-observacion">Observaciones:</label>
                                <input type="text" id="filtro-observacion" class="form-control" 
                                       placeholder="Buscar en observaciones..." 
                                       value="{{ $filtros['observacion'] }}">
                            </div>
                        </div>

                        <div class="row mb-3">
                            <div class="col-12">
                                <button type="button" class="btn btn-info btn-sm" id="aplicar-filtros">
                                    <i class="fas fa-search"></i> Aplicar Filtros
                                </button>
                                <button type="button" class="btn btn-secondary btn-sm" id="limpiar-filtros">
                                    <i class="fas fa-times"></i> Limpiar Filtros
                                </button>
                            </div>
                        </div>

                        <!-- Tabla de eventos -->
                        <div class="table-responsive">
                            <table id="eventos-table" class="table table-bordered table-striped dataTable">
                                <thead>
                                    <tr>
                                        <th style="width: 120px;">Placa</th>
                                        <th style="width: 200px;">Vehículo</th>
                                        <th style="width: 100px;">Estado</th>
                                        <th style="width: 150px;">Fecha/Hora</th>
                                        <th>Observaciones</th>
                                        <th style="width: 120px; text-align: center;">Acciones</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @foreach($eventos as $evento)
                                    <tr>
                                        <td>
                                            @if($evento->vehiculo)
                                                <a href="{{ route('admin.vehiculos.show', $evento->vehiculo) }}"
                                                   class="text-primary font-weight-bold">
                                                    {{ $evento->placa_vehiculo }}
                                                </a>
                                            @else
                                                <span class="text-muted">{{ $evento->placa_vehiculo }}</span>
                                            @endif
                                        </td>
                                        <td>
                                            @if($evento->vehiculo)
                                                {{ $evento->vehiculo->marca }} {{ $evento->vehiculo->modelo }}
                                            @else
                                                <span class="text-muted">Vehículo no encontrado</span>
                                            @endif
                                        </td>
                                        <td>
                                            @if($evento->vehiculo)
                                                @php
                                                    $estadoClass = match($evento->vehiculo->estado) {
                                                        'Activo' => 'badge-success',
                                                        'Inactivo' => 'badge-danger',
                                                        'En Mantenimiento' => 'badge-warning',
                                                        default => 'badge-secondary'
                                                    };
                                                @endphp
                                                <span class="badge {{ $estadoClass }}">
                                                    {{ $evento->vehiculo->estado }}
                                                </span>
                                            @else
                                                <span class="badge badge-secondary">N/A</span>
                                            @endif
                                        </td>
                                        <td>{{ $evento->fecha_hora_formateada }}</td>
                                        <td>
                                            <span data-toggle="tooltip" title="{{ $evento->observacion }}">
                                                {{ $evento->observacion_truncada }}
                                            </span>
                                        </td>
                                        <td class="text-center">
                                            <div class="btn-group" role="group">
                                                <a href="{{ route('eventos-vehiculares.show', ['eventos_vehiculare' => $evento->id]) }}"
                                                   class="btn btn-info btn-sm" title="Ver detalles">
                                                    <i class="fas fa-eye"></i>
                                                </a>
                                                <a href="{{ route('eventos-vehiculares.edit', ['eventos_vehiculare' => $evento->id]) }}"
                                                   class="btn btn-warning btn-sm" title="Editar">
                                                    <i class="fas fa-edit"></i>
                                                </a>
                                                <button type="button" class="btn btn-danger btn-sm"
                                                        onclick="eliminarEvento({{ $evento->id }})" title="Eliminar">
                                                    <i class="fas fa-trash"></i>
                                                </button>
                                            </div>
                                        </td>
                                    </tr>
                                    @endforeach
                                </tbody>
                            </table>
                        </div>

                        <!-- Paginación -->
                        <div class="row mt-3">
                            <div class="col-sm-12 col-md-5">
                                <div class="dataTables_info">
                                    Mostrando {{ $eventos->firstItem() ?? 0 }} a {{ $eventos->lastItem() ?? 0 }} 
                                    de {{ $eventos->total() }} registros
                                </div>
                            </div>
                            <div class="col-sm-12 col-md-7">
                                {{ $eventos->appends(request()->query())->links() }}
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    @push('styles')
    <!-- Select2 CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@ttskch/select2-bootstrap4-theme@x.x.x/dist/select2-bootstrap4.min.css">
    
    <!-- DataTables CSS -->
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.7/css/dataTables.bootstrap4.min.css">
    
    <!-- SweetAlert2 CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
    
    <style>
        .table th {
            background-color: #f8f9fa;
            border-top: 1px solid #dee2e6;
        }
        
        .btn-group .btn {
            margin-right: 2px;
        }
        
        .btn-group .btn:last-child {
            margin-right: 0;
        }
        
        .select2-container--bootstrap4 .select2-selection {
            height: calc(2.25rem + 2px);
        }
        
        .dataTables_wrapper .dataTables_paginate .paginate_button {
            padding: 0.375rem 0.75rem;
        }
        
        .badge {
            font-size: 0.875em;
        }
        
        .tooltip-inner {
            max-width: 300px;
            text-align: left;
        }
    </style>
    @endpush

    @push('scripts')
    <!-- Select2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
    
    <!-- DataTables JS -->
    <script src="https://cdn.datatables.net/1.13.7/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.7/js/dataTables.bootstrap4.min.js"></script>
    
    <!-- SweetAlert2 JS -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    
    <!-- SheetJS para exportar Excel -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>
    
    <script>
        $(document).ready(function() {
            // Inicializar Select2
            $('.select2').select2({
                theme: 'bootstrap4',
                placeholder: 'Seleccionar...',
                allowClear: true
            });
            
            // Inicializar tooltips
            $('[data-toggle="tooltip"]').tooltip();
            
            // Inicializar DataTable
            var table = $('#eventos-table').DataTable({
                "paging": false,
                "lengthChange": false,
                "searching": false,
                "ordering": true,
                "info": false,
                "autoWidth": false,
                "responsive": true,
                "language": {
                    "url": "{{ asset('js/datatables/i18n/es-ES.json') }}"
                },
                "columnDefs": [
                    { "orderable": false, "targets": [5] }, // Columna de acciones no ordenable (ahora índice 5)
                    { "className": "text-center", "targets": [5] } // Centrar acciones (ahora índice 5)
                ]
            });
            
            // Aplicar filtros
            $('#aplicar-filtros').click(function() {
                var params = new URLSearchParams();
                
                var placa = $('#filtro-placa').val();
                var fechaInicio = $('#filtro-fecha-inicio').val();
                var fechaFin = $('#filtro-fecha-fin').val();
                var observacion = $('#filtro-observacion').val();
                
                if (placa) params.append('placa', placa);
                if (fechaInicio) params.append('fecha_inicio', fechaInicio);
                if (fechaFin) params.append('fecha_fin', fechaFin);
                if (observacion) params.append('observacion', observacion);
                
                window.location.href = '{{ route("eventos-vehiculares.index") }}?' + params.toString();
            });
            
            // Limpiar filtros
            $('#limpiar-filtros').click(function() {
                window.location.href = '{{ route("eventos-vehiculares.index") }}';
            });
            
            // Exportar a Excel
            $('#exportar-excel').click(function() {
                exportarExcel();
            });
        });
        
        // Función para eliminar evento
        function eliminarEvento(id) {
            console.log('Iniciando eliminación del evento ID:', id);

            Swal.fire({
                title: '¿Está seguro?',
                text: '¿Está seguro de eliminar este procedimiento? Esta acción no se puede deshacer.',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#d33',
                cancelButtonColor: '#6c757d',
                confirmButtonText: 'Sí, eliminar',
                cancelButtonText: 'Cancelar'
            }).then((result) => {
                if (result.isConfirmed) {
                    console.log('Usuario confirmó eliminación');

                    // Mostrar loading
                    Swal.fire({
                        title: 'Eliminando...',
                        text: 'Por favor espere mientras se elimina el registro.',
                        allowOutsideClick: false,
                        allowEscapeKey: false,
                        showConfirmButton: false,
                        didOpen: () => {
                            Swal.showLoading();
                        }
                    });

                    // Usar AJAX en lugar de formulario
                    var deleteUrl = '{{ url("eventos-vehiculares") }}/' + id;
                    console.log('URL de eliminación:', deleteUrl);

                    $.ajax({
                        url: deleteUrl,
                        type: 'DELETE',
                        dataType: 'json',
                        headers: {
                            'X-Requested-With': 'XMLHttpRequest',
                            'Accept': 'application/json',
                            'X-CSRF-TOKEN': '{{ csrf_token() }}'
                        },
                        data: {
                            _token: '{{ csrf_token() }}'
                        },
                        success: function(response, textStatus, xhr) {
                            console.log('Respuesta del servidor:', {
                                response: response,
                                textStatus: textStatus,
                                statusCode: xhr.status
                            });

                            // Verificar si la respuesta indica éxito
                            if (response && response.success === true) {
                                console.log('Eliminación confirmada como exitosa');

                                Swal.fire({
                                    title: '¡Eliminado!',
                                    text: response.message || 'El procedimiento ha sido eliminado correctamente.',
                                    icon: 'success',
                                    timer: 2000,
                                    showConfirmButton: false
                                }).then(() => {
                                    // Recargar la tabla
                                    if (typeof table !== 'undefined' && table.ajax) {
                                        console.log('Recargando DataTable...');
                                        table.ajax.reload(null, false);
                                    } else {
                                        console.log('Recargando página...');
                                        window.location.reload();
                                    }
                                });
                            } else {
                                // Respuesta exitosa pero con success: false
                                console.warn('Respuesta exitosa pero con success: false');

                                Swal.fire({
                                    title: 'Error',
                                    text: response.message || 'Error al eliminar el procedimiento.',
                                    icon: 'error',
                                    confirmButtonText: 'Aceptar'
                                });
                            }
                        },
                        error: function(xhr, status, error) {
                            console.error('Error AJAX:', {
                                status: status,
                                error: error,
                                statusCode: xhr.status,
                                responseText: xhr.responseText,
                                readyState: xhr.readyState
                            });

                            var errorMessage = 'Error al eliminar el procedimiento.';
                            var responseData = null;

                            // Intentar parsear la respuesta JSON del error
                            try {
                                responseData = JSON.parse(xhr.responseText);
                                if (responseData && responseData.message) {
                                    errorMessage = responseData.message;
                                }
                            } catch (e) {
                                console.warn('No se pudo parsear la respuesta de error como JSON');
                            }

                            // Mensajes específicos por código de estado
                            if (xhr.status === 404) {
                                errorMessage = responseData?.message || 'El procedimiento no existe o ya fue eliminado.';
                            } else if (xhr.status === 403) {
                                errorMessage = 'No tiene permisos para eliminar este procedimiento.';
                            } else if (xhr.status === 500) {
                                errorMessage = responseData?.message || 'Error interno del servidor. Intente nuevamente.';
                            } else if (xhr.status === 0) {
                                errorMessage = 'Error de conexión. Verifique su conexión a internet.';
                            }

                            Swal.fire({
                                title: 'Error',
                                text: errorMessage,
                                icon: 'error',
                                confirmButtonText: 'Aceptar'
                            });
                        }
                    });
                }
            });
        }
        
        // Función para exportar a Excel
        function exportarExcel() {
            Swal.fire({
                title: 'Generando archivo...',
                text: 'Por favor espere mientras se genera el archivo Excel.',
                allowOutsideClick: false,
                didOpen: () => {
                    Swal.showLoading();
                }
            });
            
            setTimeout(() => {
                var wb = XLSX.utils.book_new();
                var ws_data = [
                    ['Placa', 'Vehículo', 'Estado', 'Fecha/Hora', 'Observaciones']
                ];

                // Obtener datos de la tabla
                $('#eventos-table tbody tr').each(function() {
                    var row = [];
                    $(this).find('td').each(function(index) {
                        if (index < 5) { // Excluir columna de acciones (ahora índice 5)
                            var text = $(this).text().trim();
                            row.push(text);
                        }
                    });
                    if (row.length > 0) {
                        ws_data.push(row);
                    }
                });
                
                var ws = XLSX.utils.aoa_to_sheet(ws_data);
                XLSX.utils.book_append_sheet(wb, ws, "Eventos Vehiculares");
                
                var filename = 'eventos_vehiculares_' + new Date().toISOString().slice(0, 10) + '.xlsx';
                XLSX.writeFile(wb, filename);
                
                Swal.close();
                
                Swal.fire({
                    icon: 'success',
                    title: 'Archivo generado',
                    text: 'El archivo Excel se ha descargado correctamente.',
                    timer: 2000,
                    showConfirmButton: false
                });
            }, 1000);
        }
    </script>
    @endpush
</x-adminlte-layout>
