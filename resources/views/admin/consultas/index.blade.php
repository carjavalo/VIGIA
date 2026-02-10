<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Gestión de Consultas - VIGIA') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('dashboard') }}">VIGIA</a></li>
        <li class="breadcrumb-item active">Consultas</li>
    </x-slot>

    <!-- Tarjeta de Filtros -->
    <div class="row">
        <div class="col-12">
            <div class="card card-outline card-primary">
                <div class="card-header">
                    <h3 class="card-title"><i class="fas fa-filter mr-1"></i> Filtros de búsqueda</h3>
                    <div class="card-tools">
                        <button type="button" class="btn btn-tool" data-card-widget="collapse">
                            <i class="fas fa-minus"></i>
                        </button>
                    </div>
                </div>
                <div class="card-body">
                    <form method="GET" action="{{ route('admin.consultas.index') }}" id="form-consulta">
                        <div class="row">
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label for="codigo_factura">{{ __('Código de Factura') }}</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text"><i class="fas fa-hashtag"></i></span>
                                        </div>
                                        <input id="codigo_factura" class="form-control" type="text" name="codigo_factura" value="{{ request('codigo_factura') }}" placeholder="Ingrese código...">
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label for="proveedor">{{ __('Proveedor') }}</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text"><i class="fas fa-user-tie"></i></span>
                                        </div>
                                        <input id="proveedor" class="form-control" type="text" name="proveedor" value="{{ request('proveedor') }}" placeholder="Nombre del proveedor...">
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label for="recibido_por">{{ __('Recibido por') }}</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text"><i class="fas fa-user-check"></i></span>
                                        </div>
                                        <input id="recibido_por" class="form-control" type="text" name="recibido_por" value="{{ request('recibido_por') }}" placeholder="Nombre del receptor...">
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label for="insumo">{{ __('Insumo') }}</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text"><i class="fas fa-box"></i></span>
                                        </div>
                                        <input id="insumo" class="form-control" type="text" name="insumo" value="{{ request('insumo') }}" placeholder="Nombre del insumo...">
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label for="placa_vehiculo">{{ __('Placa de Vehículo') }}</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text"><i class="fas fa-car"></i></span>
                                        </div>
                                        <input id="placa_vehiculo" class="form-control" type="text" name="placa_vehiculo" value="{{ request('placa_vehiculo') }}" placeholder="Placa del vehículo...">
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4 col-sm-6">
                                <div class="form-group">
                                    <label>{{ __('Rango de Fechas') }}</label>
                                    <div class="row">
                                        <div class="col-6">
                                            <div class="input-group">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text"><i class="fas fa-calendar-alt"></i></span>
                                                </div>
                                                <input id="fecha_desde" class="form-control" type="date" name="fecha_desde" value="{{ request('fecha_desde') }}" placeholder="Desde...">
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <div class="input-group">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text"><i class="fas fa-calendar-alt"></i></span>
                                                </div>
                                                <input id="fecha_hasta" class="form-control" type="date" name="fecha_hasta" value="{{ request('fecha_hasta') }}" placeholder="Hasta...">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row border-top pt-3 mt-2">
                            <div class="col-12 d-flex justify-content-end">
                                <a href="{{ route('admin.consultas.index') }}" class="btn btn-secondary mr-2">
                                    <i class="fas fa-eraser mr-1"></i> Limpiar
                                </a>
                                <button type="submit" class="btn btn-primary mr-2">
                                    <i class="fas fa-search mr-1"></i> Buscar
                                </button>
                                <a href="{{ route('admin.consultas.export', request()->all()) }}" class="btn btn-success mr-2">
                                    <i class="fas fa-file-excel mr-1"></i> Exportar Excel
                                </a>
                                <a href="{{ route('admin.consultas.dashboard') }}" class="btn btn-info">
                                    <i class="fas fa-chart-bar mr-1"></i> Consultas por Insumo
                                </a>
                            </div>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Tarjeta de Resultados -->
            <div class="card card-outline card-secondary">
                <div class="card-header">
                    <h3 class="card-title"><i class="fas fa-list-alt mr-1"></i> Resultados de la Consulta</h3>
                    <div class="card-tools">
                        <button type="button" class="btn btn-tool" data-card-widget="collapse">
                            <i class="fas fa-minus"></i>
                        </button>
                    </div>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table id="resultados-table" class="table table-bordered table-striped table-hover">
                            <thead class="thead-light">
                                <tr>
                                    <th width="10%">{{ __('Código') }}</th>
                                    <th width="12%">{{ __('Proveedor') }}</th>
                                    <th width="8%">{{ __('Fecha') }}</th>
                                    <th width="15%">{{ __('Insumo') }}</th>
                                    <th width="10%">{{ __('Vehículo') }}</th>
                                    <th width="8%" class="text-right">{{ __('Cantidad') }}</th>
                                    <th width="10%" class="text-right">{{ __('Precio Unit.') }}</th>
                                    <th width="10%" class="text-right">{{ __('IVA') }}</th>
                                    <th width="12%" class="text-right">{{ __('Subtotal') }}</th>
                                    <th width="5%" class="text-center">{{ __('Acciones') }}</th>
                                </tr>
                            </thead>
                            <tbody>
                                @forelse ($detallesFacturas as $detalle)
                                    <tr>
                                        <td>{{ $detalle->encabezado->codigo_factura ?? 'N/A' }}</td>
                                        <td>{{ $detalle->encabezado->proveedor_name ?? 'N/A' }}</td>
                                        <td>{{ $detalle->encabezado->fecha ? $detalle->encabezado->fecha->format('d/m/Y') : 'N/A' }}</td>
                                        <td>{{ $detalle->insumo->nombre ?? 'N/A' }}</td>
                                        <td>{{ $detalle->vehiculo->placa ?? 'N/A' }}</td>
                                        <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatNumber($detalle->cantidad, 2) }}</td>
                                        <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatCurrency($detalle->valor_unit ?? $detalle->precio, 2) }}</td>
                                        <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatCurrency($detalle->iva, 2) }}</td>
                                        <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatCurrency($detalle->subtotal ?? ($detalle->cantidad * $detalle->precio), 2) }}</td>
                                        <td class="text-center">
                                            <a href="{{ $detalle->encabezado ? route('admin.facturas.show', $detalle->encabezado->id) : '#' }}" class="btn btn-primary btn-sm" title="Ver Factura">
                                                <i class="fas fa-eye"></i>
                                            </a>
                                        </td>
                                    </tr>
                                @empty
                                    <tr>
                                        <td colspan="9" class="text-center py-4">
                                            <div class="alert alert-light">
                                                <i class="fas fa-info-circle mr-1"></i> No se encontraron detalles de facturas con los criterios de búsqueda.
                                            </div>
                                        </td>
                                    </tr>
                                @endforelse
                            </tbody>
                            <tfoot>
                                <tr class="bg-light">
                                    <td colspan="6" class="text-right font-weight-bold">Total Precio Unit.:</td>
                                    <td class="text-right font-weight-bold total-precio-unitario">{{ \App\Helpers\ColombianDateHelper::formatCurrency($detallesFacturas->sum('valor_unit'), 2) }}</td>
                                    <td colspan="3"></td>
                                </tr>
                                <tr class="bg-light">
                                    <td colspan="7" class="text-right font-weight-bold">Total IVA:</td>
                                    <td class="text-right font-weight-bold total-iva">{{ \App\Helpers\ColombianDateHelper::formatCurrency($detallesFacturas->sum('iva'), 2) }}</td>
                                    <td colspan="2"></td>
                                </tr>
                                <tr class="bg-light">
                                    <td colspan="8" class="text-right font-weight-bold">Total General:</td>
                                    <td class="text-right font-weight-bold total-general-value">{{ \App\Helpers\ColombianDateHelper::formatCurrency($totalGeneral, 2) }}</td>
                                    <td></td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Tarjeta de Resumen -->
            <div class="row">
                <div class="col-md-4">
                    <div class="info-box bg-gradient-info">
                        <span class="info-box-icon"><i class="fas fa-calculator"></i></span>
                        <div class="info-box-content">
                            <span class="info-box-text">Total de Resultados</span>
                            <span class="info-box-number resultados-count">{{ $detallesFacturas->count() }}</span>
                            <div class="progress">
                                <div class="progress-bar" style="width: 100%"></div>
                            </div>
                            <span class="progress-description">
                                Registros encontrados en esta consulta
                            </span>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="info-box bg-gradient-primary">
                        <span class="info-box-icon"><i class="fas fa-file-invoice-dollar"></i></span>
                        <div class="info-box-content">
                            <span class="info-box-text">Total IVA</span>
                            <span class="info-box-number total-iva-copy">{{ \App\Helpers\ColombianDateHelper::formatCurrency($detallesFacturas->sum('iva'), 2) }}</span>
                            <div class="progress">
                                <div class="progress-bar" style="width: 100%"></div>
                            </div>
                            <span class="progress-description">
                                Suma total del IVA
                            </span>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="info-box bg-gradient-success">
                        <span class="info-box-icon"><i class="fas fa-dollar-sign"></i></span>
                        <div class="info-box-content">
                            <span class="info-box-text">Valor Total</span>
                            <span class="info-box-number total-general-value-copy">{{ \App\Helpers\ColombianDateHelper::formatCurrency($totalGeneral, 2) }}</span>
                            <div class="progress">
                                <div class="progress-bar" style="width: 100%"></div>
                            </div>
                            <span class="progress-description">
                                Monto total de los resultados filtrados
                            </span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    @push('styles')
    <style>
        #resultados-table thead th {
            background-color: #f4f6f9;
            color: #212529;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.85rem;
        }
        .table-hover tbody tr:hover {
            background-color: rgba(0, 123, 255, 0.05);
        }
        .card-footer {
            background-color: #f8f9fa;
        }
        .total-general-value, .total-general-value-copy {
            color: #28a745;
            font-weight: bold;
        }
        .info-box {
            box-shadow: 0 0 1px rgba(0,0,0,.125), 0 1px 3px rgba(0,0,0,.2);
        }
    </style>
    @endpush

    @push('scripts')
    <script>
        $(document).ready(function() {
            // Manejo elegante de errores de DataTables
            $.fn.dataTable.ext.errMode = 'none';
            
            var table = $('#resultados-table').DataTable({
                responsive: true,
                autoWidth: false,
                language: {
                    url: '{{ asset('js/datatables/i18n/es-ES.json') }}',
                },
                columnDefs: [
                    { responsivePriority: 1, targets: 0 }, // Código
                    { responsivePriority: 2, targets: 1 }, // Proveedor
                    { responsivePriority: 3, targets: 8 }, // Subtotal
                    { responsivePriority: 4, targets: 9 }, // Acciones
                    { orderable: false, targets: 9 },
                    { className: "text-right font-weight-bold", targets: [8] },
                    { className: "text-right", targets: [5, 6, 7] },
                    { className: "text-center", targets: [9] }
                ],
                dom: '<"row"<"col-sm-12 col-md-6"B><"col-sm-12 col-md-6"f>>' +
                     '<"row"<"col-sm-12"tr>>' +
                     '<"row"<"col-sm-12 col-md-5"i><"col-sm-12 col-md-7"p>>',
                buttons: [
                    {
                        extend: 'excelHtml5',
                        text: '<i class="fas fa-file-excel"></i> Excel',
                        titleAttr: 'Exportar a Excel',
                        className: 'btn btn-sm btn-success',
                        exportOptions: {
                            columns: [0, 1, 2, 3, 4, 5, 6, 7, 8]
                        }
                    },
                    {
                        extend: 'pdfHtml5',
                        text: '<i class="fas fa-file-pdf"></i> PDF',
                        titleAttr: 'Exportar a PDF',
                        className: 'btn btn-sm btn-danger',
                        exportOptions: {
                            columns: [0, 1, 2, 3, 4, 5, 6, 7, 8]
                        },
                        customize: function(doc) {
                            doc.pageOrientation = 'landscape';
                            doc.defaultStyle.fontSize = 8;
                            doc.styles.tableHeader.fontSize = 9;
                            doc.content[1].table.widths = ['8%', '12%', '8%', '15%', '8%', '8%', '10%', '10%', '12%'];
                        }
                    },
                    {
                        extend: 'print',
                        text: '<i class="fas fa-print"></i> Imprimir',
                        titleAttr: 'Imprimir',
                        className: 'btn btn-sm btn-secondary',
                        exportOptions: {
                            columns: [0, 1, 2, 3, 4, 5, 6, 7, 8]
                        }
                    }
                ],
                lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, "Todos"]],
                pageLength: 25,
                order: [[2, 'desc']], // Ordenar por fecha por defecto
                drawCallback: function() {
                    actualizarTotalGeneral();
                    $('.resultados-count').text(table.rows({search:'applied'}).count());
                }
            });
            
            // Manejador de errores personalizado
            $('#resultados-table').on('error.dt', function(e, settings, techNote, message) {
                console.log('Error DataTables:', message);
                
                if (message.indexOf('Incorrect column count') !== -1) {
                    Swal.fire({
                        title: '<i class="fas fa-exclamation-triangle text-warning"></i> Atención',
                        html: '<div class="text-left">' +
                              '<p>Se detectó un problema con la estructura de la tabla:</p>' +
                              '<p><strong>El número de columnas en el encabezado no coincide con algunas filas.</strong></p>' +
                              '<p>Esto puede ocurrir si:</p>' +
                              '<ul>' +
                              '<li>Hay datos inconsistentes en los resultados</li>' +
                              '<li>La tabla ha sido modificada recientemente</li>' +
                              '</ul>' +
                              '<p>La funcionalidad de búsqueda y ordenamiento puede verse afectada.</p>' +
                              '</div>',
                        icon: 'warning',
                        confirmButtonText: 'Entendido',
                        confirmButtonColor: '#3085d6',
                        footer: '<span class="text-muted">Si el problema persiste, contacte al administrador del sistema</span>'
                    });
                    
                    // Intenta reparar la tabla
                    try {
                        const thead = $('#resultados-table thead tr:first th').length;
                        const tbody = $('#resultados-table tbody tr:first td').length;
                        
                        if (thead > tbody) {
                            // Añadir celdas faltantes
                            $('#resultados-table tbody tr').each(function() {
                                const celdas = $(this).find('td').length;
                                const faltantes = thead - celdas;
                                
                                if (faltantes > 0) {
                                    for (let i = 0; i < faltantes; i++) {
                                        $(this).append('<td>-</td>');
                                    }
                                }
                            });
                        }
                    } catch (err) {
                        console.error('Error al intentar reparar la tabla:', err);
                    }
                } else {
                    // Otro tipo de error
                    Swal.fire({
                        title: 'Error en la tabla de datos',
                        text: 'Se ha producido un error al procesar la tabla. Los datos pueden no mostrarse correctamente.',
                        icon: 'error',
                        confirmButtonText: 'Aceptar'
                    });
                }
            });

            function actualizarTotalGeneral() {
                var sumaTotalPrecioUnitario = 0;
                var sumaIva = 0;
                var sumaSubtotal = 0;
                
                // Usar DataTables API para obtener las filas visibles/filtradas
                var filas = table.rows({search:'applied'}).nodes();
                
                // Iterar sobre las filas visibles
                $(filas).each(function() {
                    var celdas = $(this).find('td');
                    if (celdas.length >= 9) { // Asegurarse de que la fila tenga suficientes celdas
                        // Obtener cantidad (columna 5)
                        var textoCantidad = $(celdas[5]).text().trim();
                        var cantidadSinFormato = textoCantidad.replace(/[\.\s]/g, '').replace(',', '.');
                        var cantidad = parseFloat(cantidadSinFormato) || 0;
                        
                        // Obtener valor del Precio Unitario (columna 6) - NO multiplicar por cantidad
                        var textoPrecioUnit = $(celdas[6]).text().trim();
                        var precioUnitSinFormato = textoPrecioUnit.replace(/[$\.\s]/g, '').replace(',', '.');
                        var precioUnitario = parseFloat(precioUnitSinFormato) || 0;
                        sumaTotalPrecioUnitario += precioUnitario; // Solo sumar el precio unitario
                        
                        // Obtener valor del IVA (columna 7)
                        var textoIva = $(celdas[7]).text().trim();
                        var ivaSinFormato = textoIva.replace(/[$\.\s]/g, '').replace(',', '.');
                        var iva = parseFloat(ivaSinFormato) || 0;
                        sumaIva += iva;
                        
                        // Obtener valor del Subtotal (columna 8)
                        var textoSubtotal = $(celdas[8]).text().trim();
                        var subtotalSinFormato = textoSubtotal.replace(/[$\.\s]/g, '').replace(',', '.');
                        var subtotal = parseFloat(subtotalSinFormato) || 0;
                        sumaSubtotal += subtotal;
                    }
                });
                
                // Formatear los totales con 2 decimales (formato colombiano)
                var totalPrecioUnitFormateado = new Intl.NumberFormat('es-CO', {
                    style: 'currency',
                    currency: 'COP',
                    minimumFractionDigits: 2,
                    maximumFractionDigits: 2
                }).format(sumaTotalPrecioUnitario);

                var totalIvaFormateado = new Intl.NumberFormat('es-CO', {
                    style: 'currency',
                    currency: 'COP',
                    minimumFractionDigits: 2,
                    maximumFractionDigits: 2
                }).format(sumaIva);

                var totalGeneralFormateado = new Intl.NumberFormat('es-CO', {
                    style: 'currency',
                    currency: 'COP',
                    minimumFractionDigits: 2,
                    maximumFractionDigits: 2
                }).format(sumaSubtotal);
                
                // Actualizar los totales en la tabla
                $('.total-precio-unitario').text(totalPrecioUnitFormateado);
                $('.total-iva').text(totalIvaFormateado);
                $('.total-general-value, .total-general-value-copy').text(totalGeneralFormateado);
                $('.total-iva-copy').text(totalIvaFormateado);
            }

            table.on('search.dt draw.dt page.dt', function() {
                actualizarTotalGeneral();
                $('.resultados-count').text(table.rows({search:'applied'}).count());
            });

            actualizarTotalGeneral(); // Calcular total inicial
            
            // Mejora para formulario de búsqueda
            $('#form-consulta .form-control').on('keyup', function(e) {
                if (e.keyCode === 13) {
                    $('#form-consulta').submit();
                }
            });
        });
    </script>
    @endpush
</x-adminlte-layout> 