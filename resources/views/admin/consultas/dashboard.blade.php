<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Consultas por Insumo') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('dashboard') }}">VIGIA</a></li>
        <li class="breadcrumb-item"><a href="{{ route('admin.consultas.index') }}">Consultas</a></li>
        <li class="breadcrumb-item active">Consultas por Insumo</li>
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
                    <form method="GET" action="{{ route('admin.consultas.dashboard') }}" id="form-dashboard">
                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label>{{ __('Rango de Fechas') }}</label>
                                    <div class="row">
                                        <div class="col-6">
                                            <div class="input-group">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text"><i class="fas fa-calendar-alt"></i></span>
                                                </div>
                                                <input id="fecha_inicio" class="form-control" type="date" name="fecha_inicio" value="{{ request('fecha_inicio') }}" placeholder="Desde...">
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <div class="input-group">
                                                <div class="input-group-prepend">
                                                    <span class="input-group-text"><i class="fas fa-calendar-alt"></i></span>
                                                </div>
                                                <input id="fecha_fin" class="form-control" type="date" name="fecha_fin" value="{{ request('fecha_fin') }}" placeholder="Hasta...">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label for="placa_vehiculo">{{ __('Placa de Vehículo') }}</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text"><i class="fas fa-car"></i></span>
                                        </div>
                                        <select id="placa_vehiculo" class="form-control" name="placa_vehiculo">
                                            <option value="">Todos los vehículos</option>
                                            @foreach($placasVehiculos as $placa)
                                                <option value="{{ $placa }}" {{ request('placa_vehiculo') == $placa ? 'selected' : '' }}>{{ $placa }}</option>
                                            @endforeach
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4 d-flex align-items-end">
                                <div class="form-group w-100">
                                    <div class="d-flex justify-content-end">
                                        <button type="button" class="btn btn-info mr-2" id="btn-imprimir-informe">
                                            <i class="fas fa-print mr-1"></i> Imprimir Informe
                                        </button>
                                        <a href="{{ route('admin.consultas.dashboard') }}" class="btn btn-secondary mr-2">
                                            <i class="fas fa-eraser mr-1"></i> Limpiar
                                        </a>
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fas fa-search mr-1"></i> Actualizar Dashboard
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Tarjeta de Resumen -->
            <div class="row">
                <div class="col-md-4">
                    <div class="info-box bg-gradient-info">
                        <span class="info-box-icon"><i class="fas fa-car"></i></span>
                        <div class="info-box-content">
                            <span class="info-box-text">Total de Vehículos</span>
                            <span class="info-box-number">{{ $totalVehiculos }}</span>
                            <div class="progress">
                                <div class="progress-bar" style="width: 100%"></div>
                            </div>
                            <span class="progress-description">
                                Vehículos en el período seleccionado
                            </span>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="info-box bg-gradient-primary">
                        <span class="info-box-icon"><i class="fas fa-box"></i></span>
                        <div class="info-box-content">
                            <span class="info-box-text">Total de Insumos</span>
                            <span class="info-box-number">{{ $totalInsumos }}</span>
                            <div class="progress">
                                <div class="progress-bar" style="width: 100%"></div>
                            </div>
                            <span class="progress-description">
                                Tipos diferentes de insumos utilizados
                            </span>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="info-box bg-gradient-success">
                        <span class="info-box-icon"><i class="fas fa-dollar-sign"></i></span>
                        <div class="info-box-content">
                            <span class="info-box-text">Inversión Total</span>
                            <span class="info-box-number">{{ \App\Helpers\ColombianDateHelper::formatCurrency($inversionTotal, 2) }}</span>
                            <div class="progress">
                                <div class="progress-bar" style="width: 100%"></div>
                            </div>
                            <span class="progress-description">
                                Monto total invertido en el período
                            </span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Gráfica de Inversión por Tipo de Insumo -->
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Inversión por Tipo de Insumo</h3>
                    <div class="card-tools">
                        <button type="button" class="btn btn-tool" data-card-widget="collapse">
                            <i class="fas fa-minus"></i>
                        </button>
                    </div>
                </div>
                <div class="card-body">
                    <div class="chart-container" style="position: relative; height:400px;">
                        <canvas id="graficoInversionPorTipo"></canvas>
                    </div>
                </div>
            </div>

            <!-- Distribución por Tipo de Insumo -->
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Distribución por Tipo de Insumo</h3>
                    <div class="card-tools">
                        <button type="button" class="btn btn-tool" data-card-widget="collapse">
                            <i class="fas fa-minus"></i>
                        </button>
                    </div>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-6">
                            <div class="chart-container" style="position: relative; height:300px;">
                                <canvas id="graficoPorcentajeInsumos"></canvas>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="table-responsive">
                                <table class="table table-bordered table-hover">
                                    <thead class="thead-light">
                                        <tr>
                                            <th>Tipo de Insumo</th>
                                            <th class="text-right">Total ($)</th>
                                            <th class="text-right">Porcentaje</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        @foreach($inversionPorTipo as $tipo => $monto)
                                            <tr>
                                                <td>
                                                    <span class="badge badge-{{ $coloresTipoInsumo[$tipo] ?? 'secondary' }} mr-2">
                                                        <i class="fas fa-circle mr-1"></i>
                                                    </span>
                                                    {{ $tipo }}
                                                </td>
                                                <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatCurrency($monto, 2) }}</td>
                                                <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatPercentage(($monto / $inversionTotal) * 100, 2) }}</td>
                                            </tr>
                                        @endforeach
                                    </tbody>
                                    <tfoot>
                                        <tr class="bg-light">
                                            <th>TOTAL</th>
                                            <th class="text-right">{{ \App\Helpers\ColombianDateHelper::formatCurrency($inversionTotal, 2) }}</th>
                                            <th class="text-right">100%</th>
                                        </tr>
                                    </tfoot>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Tabla de Detalles -->
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Detalles de Inversión por Vehículo e Insumo</h3>
                    <div class="card-tools">
                        <button type="button" class="btn btn-tool" data-card-widget="collapse">
                            <i class="fas fa-minus"></i>
                        </button>
                        <a href="{{ route('admin.consultas.exportar-dashboard', request()->all()) }}" class="btn btn-success btn-sm ml-2">
                            <i class="fas fa-file-excel mr-1"></i> Exportar a Excel
                        </a>
                    </div>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table id="detalle-insumos-table" class="table table-bordered table-striped table-hover">
                            <thead class="thead-light">
                                <tr>
                                    <th>Placa Vehículo</th>
                                    <th>Tipo Insumo</th>
                                    <th>Insumo</th>
                                    <th>Factura</th>
                                    <th class="text-right">Cantidad</th>
                                    <th class="text-right">Precio Unit.</th>
                                    <th class="text-right">IVA</th>
                                    
                                    <th class="text-right">Total</th>
                                    
                                    <th class="text-center">Última Compra</th>
                                </tr>
                            </thead>
                            <tbody>
                                @forelse($detallesPorVehiculo as $detalle)
                                    <tr>
                                        <td>{{ $detalle->placa_vehiculo }}</td>
                                        <td>
                                            <span class="badge badge-{{ $coloresTipoInsumo[$detalle->tipo_insumo] ?? 'secondary' }}">
                                                {{ $detalle->tipo_insumo }}
                                            </span>
                                        </td>
                                        <td>{{ $detalle->insumo_nombre }}</td>
                                        <td>{{ $detalle->facturas }}</td>
                                        <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatNumber($detalle->cantidad_total, 2) }}</td>
                                        <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatCurrency($detalle->precio_promedio, 2) }}</td>
                                         <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatCurrency($detalle->iva_total, 2) }}</td>
                                        <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatCurrency($detalle->total, 2) }}</td>
                                       
                                        <td class="text-center">{{ $detalle->ultima_compra }}</td>
                                    </tr>
                                @empty
                                    <tr>
                                        <td colspan="9" class="text-center py-4">
                                            <div class="alert alert-light">
                                                <i class="fas fa-info-circle mr-1"></i> No se encontraron datos con los criterios de búsqueda seleccionados.
                                            </div>
                                        </td>
                                    </tr>
                                @endforelse
                            </tbody>
                            <tfoot>
                                <tr class="bg-light">
                                    <th colspan="6" class="text-right">Totales:</th>
                                    <th class="text-right"></th>
                                    <th class="text-right"></th>
                                    <th></th>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    @push('styles')
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.css">
    <style>
        .chart-container {
            margin: 20px auto;
            max-width: 100%;
        }
        
        .badge {
            padding: 0.4em 0.6em;
            font-size: 85%;
        }
        
        #detalle-insumos-table thead th {
            background-color: #f4f6f9;
            color: #212529;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.85rem;
        }
        
        .table-hover tbody tr:hover {
            background-color: rgba(0, 123, 255, 0.05);
        }
        
        @media print {
            body {
                padding: 0;
                margin: 0;
            }
            .page-break {
                page-break-before: always;
            }
            .header {
                margin-top: 20px;
                margin-bottom: 30px;
            }
            h3 {
                margin-top: 20px;
            }
            table {
                page-break-inside: auto;
            }
            tr {
                page-break-inside: avoid;
                page-break-after: auto;
            }
            thead {
                display: table-header-group;
            }
            tfoot {
                display: table-footer-group;
            }
        }
        
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
        }
    </style>
    @endpush

    @push('scripts')
    <script src="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.js"></script>
    <script>
        $(document).ready(function() {
            // Configuración para manejo de errores de DataTables
            $.fn.dataTable.ext.errMode = 'none';
            
            // DataTable para la tabla de detalles
            var tabla = $('#detalle-insumos-table').DataTable({
                responsive: true,
                autoWidth: false,
                language: {
                    url: '{{ asset('js/datatables/i18n/es-ES.json') }}',
                },
                dom: '<"row"<"col-sm-12 col-md-6"B><"col-sm-12 col-md-6"f>>' +
                     '<"row"<"col-sm-12"tr>>' +
                     '<"row"<"col-sm-12 col-md-5"i><"col-sm-12 col-md-7"p>>',
                buttons: [
                    {
                        extend: 'excel',
                        text: '<i class="fas fa-file-excel"></i> Excel',
                        titleAttr: 'Exportar a Excel',
                        className: 'btn btn-sm btn-success',
                    },
                    {
                        extend: 'pdf',
                        text: '<i class="fas fa-file-pdf"></i> PDF',
                        titleAttr: 'Exportar a PDF',
                        className: 'btn btn-sm btn-danger',
                        orientation: 'landscape',
                    },
                    {
                        extend: 'print',
                        text: '<i class="fas fa-print"></i> Imprimir',
                        titleAttr: 'Imprimir',
                        className: 'btn btn-sm btn-secondary',
                    }
                ],
                lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, "Todos"]],
                pageLength: 10,
                order: [[0, 'asc'], [1, 'asc']],
                footerCallback: function(row, data, start, end, display) {
                    var api = this.api();
                    
                    // Remover formato para poder hacer cálculos
                    var intVal = function(i) {
                        return typeof i === 'string' ?
                            i.replace(/[\$,]/g, '') * 1 :
                            typeof i === 'number' ?
                                i : 0;
                    };
                    
                    // Total de la columna IVA (índice 7)
                    var totalIVA = api
                        .column(7, { page: 'current' })
                        .data()
                        .reduce(function(a, b) {
                            return intVal(a) + intVal(b.replace('$', '').replace(/\./g, '').replace(',', '.'));
                        }, 0);
                    
                    // Total de la columna Total (índice 6)
                    var totalGeneral = api
                        .column(6, { page: 'current' })
                        .data()
                        .reduce(function(a, b) {
                            return intVal(a) + intVal(b.replace('$', '').replace(/\./g, '').replace(',', '.'));
                        }, 0);
                    
                    // Actualizar el footer
                    $(api.column(6).footer()).html('$' + new Intl.NumberFormat('es-CO', { minimumFractionDigits: 3, maximumFractionDigits: 3 }).format(totalGeneral));
                    $(api.column(7).footer()).html('$' + new Intl.NumberFormat('es-CO', { minimumFractionDigits: 3, maximumFractionDigits: 3 }).format(totalIVA));
                }
            });
            
            // Manejador de errores de DataTables
            $('#detalle-insumos-table').on('error.dt', function(e, settings, techNote, message) {
                console.log('Error de DataTables:', message);
                
                // Verificar si es el error específico de recuento de columnas
                if (message.indexOf('Incorrect column count') !== -1) {
                    Swal.fire({
                        title: 'Aviso del Sistema',
                        text: 'Hay una pequeña discrepancia en la estructura de la tabla. La información seguirá siendo accesible, pero algunas funciones podrían verse limitadas.',
                        icon: 'info',
                        confirmButtonText: 'Entendido',
                        confirmButtonColor: '#3085d6',
                        toast: true,
                        position: 'top-end',
                        showConfirmButton: true,
                        timer: 5000,
                        timerProgressBar: true,
                        didOpen: (toast) => {
                            toast.addEventListener('mouseenter', Swal.stopTimer);
                            toast.addEventListener('mouseleave', Swal.resumeTimer);
                        }
                    });
                    
                    // Intentar corregir la tabla para mejorar la experiencia
                    try {
                        var headerCols = $('#detalle-insumos-table thead tr:first th').length;
                        $('#detalle-insumos-table tbody tr').each(function() {
                            var rowCols = $(this).find('td').length;
                            var diff = headerCols - rowCols;
                            
                            if (diff > 0) {
                                // Añadir celdas faltantes
                                for (var i = 0; i < diff; i++) {
                                    $(this).append('<td>-</td>');
                                }
                            }
                        });
                        
                        // Reinicializar la tabla
                        if ($.fn.dataTable.isDataTable('#detalle-insumos-table')) {
                            tabla.destroy();
                        }
                        
                        $('#detalle-insumos-table').DataTable({
                            responsive: true,
                            autoWidth: false,
                            language: {
                                url: '{{ asset('js/datatables/i18n/es-ES.json') }}',
                            },
                            lengthMenu: [[10, 25, 50, 100, -1], [10, 25, 50, 100, "Todos"]],
                            pageLength: 10
                        });
                    } catch (err) {
                        console.error('Error al intentar corregir la tabla:', err);
                    }
                }
            });
            
            // Datos para el gráfico de barras
            const tipos = {!! json_encode(array_keys($inversionPorTipo->toArray())) !!};
            const montos = {!! json_encode(array_values($inversionPorTipo->toArray())) !!};
            const colores = [
                'rgba(54, 162, 235, 0.7)',  // Azul
                'rgba(255, 99, 132, 0.7)',  // Rojo
                'rgba(255, 206, 86, 0.7)',  // Amarillo
                'rgba(75, 192, 192, 0.7)',  // Verde
                'rgba(153, 102, 255, 0.7)', // Púrpura
                'rgba(255, 159, 64, 0.7)',  // Naranja
                'rgba(201, 203, 207, 0.7)'  // Gris
            ];
            
            // Crear gráfico de barras
            const ctxBar = document.getElementById('graficoInversionPorTipo').getContext('2d');
            const graficoBarras = new Chart(ctxBar, {
                type: 'bar',
                data: {
                    labels: tipos,
                    datasets: [{
                        label: 'Inversión por Tipo de Insumo ($)',
                        data: montos,
                        backgroundColor: colores,
                        borderColor: colores.map(color => color.replace('0.7', '1')),
                        borderWidth: 1
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            display: false
                        },
                        title: {
                            display: true,
                            text: 'Inversión Total por Tipo de Insumo'
                        },
                        tooltip: {
                            callbacks: {
                                label: function(tooltipItem) {
                                    return '$ ' + new Intl.NumberFormat('es-CO', { 
                                        minimumFractionDigits: 3,
                                        maximumFractionDigits: 3
                                    }).format(tooltipItem.raw);
                                }
                            }
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: {
                                callback: function(value) {
                                    return '$ ' + new Intl.NumberFormat('es-CO', { 
                                        minimumFractionDigits: 0,
                                        maximumFractionDigits: 0
                                    }).format(value);
                                }
                            }
                        }
                    }
                }
            });
            
            // Crear gráfico de pie
            const ctxPie = document.getElementById('graficoPorcentajeInsumos').getContext('2d');
            const graficoPie = new Chart(ctxPie, {
                type: 'doughnut',
                data: {
                    labels: tipos,
                    datasets: [{
                        data: montos,
                        backgroundColor: colores,
                        borderColor: colores.map(color => color.replace('0.7', '1')),
                        borderWidth: 1
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'right',
                        },
                        title: {
                            display: true,
                            text: 'Distribución Porcentual por Tipo de Insumo'
                        },
                        tooltip: {
                            callbacks: {
                                label: function(tooltipItem) {
                                    const total = tooltipItem.dataset.data.reduce((a, b) => a + b, 0);
                                    const percentage = Math.round((tooltipItem.raw / total) * 100);
                                    return tooltipItem.label + ': ' + percentage + '%';
                                }
                            }
                        }
                    }
                }
            });
            
            // Función para imprimir el informe
            $('#btn-imprimir-informe').on('click', function() {
                // Mostrar un mensaje de carga
                Swal.fire({
                    title: 'Generando informe',
                    text: 'Preparando contenido para impresión...',
                    icon: 'info',
                    allowOutsideClick: false,
                    allowEscapeKey: false,
                    showConfirmButton: false,
                    willOpen: () => {
                        Swal.showLoading();
                    }
                });
                
                // Crear el contenido HTML para la impresión
                setTimeout(() => {
                    let printContents = `
                        <!DOCTYPE html>
                        <html lang="es">
                        <head>
                            <meta charset="UTF-8">
                            <meta name="viewport" content="width=device-width, initial-scale=1.0">
                            <title>Consultas por Insumo - Hospital Universitario del Valle</title>
                            <style>
                                @media print {
                                    body {
                                        padding: 0;
                                        margin: 0;
                                    }
                                    .page-break {
                                        page-break-before: always;
                                    }
                                    .header {
                                        margin-top: 20px;
                                        margin-bottom: 30px;
                                    }
                                    h3 {
                                        margin-top: 20px;
                                    }
                                    table {
                                        page-break-inside: auto;
                                    }
                                    tr {
                                        page-break-inside: avoid;
                                        page-break-after: auto;
                                    }
                                    thead {
                                        display: table-header-group;
                                    }
                                    tfoot {
                                        display: table-footer-group;
                                    }
                                }
                                
                                body {
                                    font-family: Arial, sans-serif;
                                    padding: 20px;
                                }
                                
                                .header {
                                    display: flex;
                                    align-items: center;
                                    margin-bottom: 30px;
                                    border-bottom: 3px solid #0056b3;
                                    padding-bottom: 15px;
                                }
                                
                                .header-title {
                                    font-size: 28px;
                                    font-weight: 800;
                                    color: #0056b3;
                                    margin: 0;
                                    text-transform: uppercase;
                                    flex-grow: 1;
                                    text-align: center;
                                }
                                
                                h2 {
                                    color: #0056b3;
                                    text-align: center;
                                    margin-bottom: 20px;
                                }
                                
                                .summary {
                                    display: flex;
                                    justify-content: space-between;
                                    margin-bottom: 30px;
                                }
                                
                                .summary-box {
                                    border: 1px solid #ddd;
                                    border-radius: 5px;
                                    padding: 15px;
                                    width: 30%;
                                    background-color: #f8f9fa;
                                }
                                
                                .summary-box h3 {
                                    margin-top: 0;
                                    color: #0056b3;
                                    font-size: 18px;
                                }
                                
                                .summary-box p {
                                    font-size: 24px;
                                    font-weight: bold;
                                    margin: 10px 0 0;
                                }
                                
                                table {
                                    width: 100%;
                                    border-collapse: collapse;
                                    margin-bottom: 30px;
                                }
                                
                                table th, table td {
                                    border: 1px solid #ddd;
                                    padding: 8px 12px;
                                    text-align: left;
                                }
                                
                                table th {
                                    background-color: #0056b3;
                                    color: white;
                                }
                                
                                table tr:nth-child(even) {
                                    background-color: #f2f2f2;
                                }
                                
                                .chart-container {
                                    width: 100%;
                                    height: 400px;
                                    margin: 20px 0;
                                }
                                
                                .filters {
                                    background-color: #f8f9fa;
                                    padding: 15px;
                                    border-radius: 5px;
                                    margin-bottom: 20px;
                                }
                                
                                .filters h3 {
                                    margin-top: 0;
                                    color: #0056b3;
                                }
                                
                                .timestamp {
                                    font-size: 12px;
                                    color: #6c757d;
                                    text-align: right;
                                    margin-top: 30px;
                                }
                            </style>
                        </head>
                        <body>
                            <div class="header">
                                <h1 class="header-title">Hospital Universitario del Valle</h1>
                            </div>
                            
                            <h2>Consultas por Insumo</h2>
                            
                            <div class="filters">
                                <h3>Filtros Aplicados</h3>
                                <p><strong>Fecha Inicio:</strong> ${$('#fecha_inicio').val() || 'Todas las fechas'}</p>
                                <p><strong>Fecha Fin:</strong> ${$('#fecha_fin').val() || 'Todas las fechas'}</p>
                                <p><strong>Placa Vehículo:</strong> ${$('#placa_vehiculo').val() || 'Todos los vehículos'}</p>
                            </div>
                            
                            <div class="summary">
                                <div class="summary-box">
                                    <h3>Total de Vehículos</h3>
                                    <p>${$('.bg-gradient-info .info-box-number').text()}</p>
                                </div>
                                <div class="summary-box">
                                    <h3>Total de Insumos</h3>
                                    <p>${$('.bg-gradient-primary .info-box-number').text()}</p>
                                </div>
                                <div class="summary-box">
                                    <h3>Inversión Total</h3>
                                    <p>${$('.bg-gradient-success .info-box-number').text()}</p>
                                </div>
                            </div>
                            
                            <div class="page-break"></div>
                            
                            <div class="header">
                                <h1 class="header-title">Hospital Universitario del Valle</h1>
                            </div>
                            
                            <h3>Inversión por Tipo de Insumo</h3>
                            <div class="chart-container">
                                <img src="${graficoBarras.toBase64Image()}" width="100%">
                            </div>
                            
                            <div class="page-break"></div>
                            
                            <div class="header">
                                <h1 class="header-title">Hospital Universitario del Valle</h1>
                            </div>
                            
                            <h3>Distribución por Tipo de Insumo</h3>
                            <div style="width: 80%; margin: 0 auto;">
                                <img src="${graficoPie.toBase64Image()}" width="100%">
                            </div>
                            
                            <div class="page-break"></div>
                            
                            <div class="header">
                                <h1 class="header-title">Hospital Universitario del Valle</h1>
                            </div>
                            
                            <h3>Resumen por Tipo de Insumo</h3>
                            <div style="width: 90%; margin: 0 auto;">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Tipo de Insumo</th>
                                            <th>Total ($)</th>
                                            <th>Porcentaje</th>
                                        </tr>
                                    </thead>
                                    <tbody>`;
                                    
                    // Obtener datos de la tabla de distribución por tipo de insumo - usando un selector más específico
                    $('.card:has(#graficoPorcentajeInsumos) .table tbody tr').each(function() {
                        printContents += '<tr>';
                        $(this).find('td').each(function() {
                            printContents += `<td>${$(this).html()}</td>`;
                        });
                        printContents += '</tr>';
                    });
                    
                    // Obtener los datos del footer de la tabla
                    const totalFooter = $('.card:has(#graficoPorcentajeInsumos) .table tfoot tr');
                    
                    printContents += `
                                    </tbody>
                                    <tfoot>
                                        <tr>
                                            <th>TOTAL</th>
                                            <th>${$(totalFooter).find('th:nth-child(2)').html()}</th>
                                            <th>${$(totalFooter).find('th:nth-child(3)').html()}</th>
                                        </tr>
                                    </tfoot>
                                </table>
                            </div>
                            
                            <div class="page-break"></div>
                            
                            <div class="header">
                                <h1 class="header-title">Hospital Universitario del Valle</h1>
                            </div>
                            
                            <h3>Detalles de Inversión por Vehículo e Insumo</h3>
                            <table>
                                <thead>
                                    <tr>
                                        <th>Placa Vehículo</th>
                                        <th>Tipo Insumo</th>
                                        <th>Insumo</th>
                                        <th>Factura</th>
                                        <th>Cantidad</th>
                                        <th>Precio Unit.</th>
                                        <th>Total</th>
                                        <th>IVA</th>
                                        <th>Última Compra</th>
                                    </tr>
                                </thead>
                                <tbody>`;
                    
                    // Obtener datos de la tabla detallada
                    var dataTable = $('#detalle-insumos-table').DataTable();
                    dataTable.rows({ search: 'applied' }).every(function(rowIdx) {
                        const data = this.data();
                        if (data) {
                            printContents += '<tr>';
                            $(this.node()).find('td').each(function() {
                                printContents += `<td>${$(this).html()}</td>`;
                            });
                            printContents += '</tr>';
                        }
                    });
                    
                    printContents += `
                                </tbody>
                                <tfoot>
                                    <tr>
                                        <th colspan="6" class="text-right">Totales:</th>
                                        <th>${$('#detalle-insumos-table tfoot th:nth-child(7)').html()}</th>
                                        <th>${$('#detalle-insumos-table tfoot th:nth-child(8)').html()}</th>
                                        <th></th>
                                    </tr>
                                </tfoot>
                            </table>
                            
                            <div class="timestamp">
                                Informe generado el ${new Date().toLocaleString()}
                            </div>
                        </body>
                        </html>
                    `;
                    
                    // Crear ventana de impresión
                    const printWindow = window.open('', '_blank');
                    printWindow.document.write(printContents);
                    printWindow.document.close();
                    
                    // Esperar a que cargue todo el contenido antes de imprimir
                    printWindow.onload = function() {
                        Swal.close();
                        
                        setTimeout(() => {
                            printWindow.focus();
                            printWindow.print();
                            
                            // Evento después de imprimir
                            printWindow.onafterprint = function() {
                                printWindow.close();
                            };
                        }, 1000);
                    };
                }, 1000);
            });
        });
    </script>
    @endpush
</x-adminlte-layout> 