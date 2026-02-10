<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Vista Detallada') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('dashboard') }}">Inicio</a></li>
        <li class="breadcrumb-item">Centro de Consultas</li>
        <li class="breadcrumb-item active">Vista Detallada</li>
    </x-slot>

    <div class="row">
        <div class="col-md-12">
            @if(session('success'))
                <div class="alert alert-success alert-dismissible">
                    <button type="button" class="close" data-dismiss="alert" aria-hidden="true">×</button>
                    <h5><i class="icon fas fa-check"></i> ¡Éxito!</h5>
                    {{ session('success') }}
                </div>
            @endif

            <div class="card card-primary card-outline">
                <div class="card-header">
                    <h3 class="card-title">Filtros de Búsqueda</h3>
                </div>
                <div class="card-body">
                    <form method="GET" action="{{ route('admin.vista-detallada.index') }}" id="form-dashboard">
                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label for="fecha_inicio">{{ __('Fecha Inicio') }}</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text"><i class="fas fa-calendar"></i></span>
                                        </div>
                                        <input id="fecha_inicio" class="form-control datepicker" type="date" name="fecha_inicio" value="{{ request('fecha_inicio') }}">
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label for="fecha_fin">{{ __('Fecha Fin') }}</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text"><i class="fas fa-calendar"></i></span>
                                        </div>
                                        <input id="fecha_fin" class="form-control datepicker" type="date" name="fecha_fin" value="{{ request('fecha_fin') }}">
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label for="tipo_insumo">{{ __('Tipo de Insumo') }}</label>
                                    <div class="input-group">
                                        <div class="input-group-prepend">
                                            <span class="input-group-text"><i class="fas fa-tag"></i></span>
                                        </div>
                                        <select id="tipo_insumo" class="form-control" name="tipo_insumo">
                                            <option value="">Todos los tipos</option>
                                            @foreach($tiposInsumo as $tipo)
                                                <option value="{{ $tipo }}" {{ request('tipo_insumo') == $tipo ? 'selected' : '' }}>{{ $tipo }}</option>
                                            @endforeach
                                        </select>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-12 text-right">
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-search mr-1"></i> Filtrar
                                </button>
                                <a href="{{ route('admin.vista-detallada.index') }}" class="btn btn-secondary">
                                    <i class="fas fa-undo mr-1"></i> Limpiar Filtros
                                </a>
                                <a href="{{ route('admin.vista-detallada.imprimir', request()->all()) }}" class="btn btn-success" target="_blank">
                                    <i class="fas fa-print mr-1"></i> Imprimir Informe
                                </a>
                            </div>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Dashboard Summary -->
            <div class="row">
                @if($mostrarDesgloseCombutible)
                    <!-- Vista con desglose de combustible (3 columnas) -->
                    <div class="col-md-4">
                        <div class="info-box bg-gradient-success">
                            <span class="info-box-icon"><i class="fas fa-dollar-sign"></i></span>
                            <div class="info-box-content">
                                <span class="info-box-text">Total Inversión en Vehículos</span>
                                <span class="info-box-number">{{ \App\Helpers\ColombianDateHelper::formatCurrency($totalInversion, 2) }}</span>
                                <div class="progress">
                                    <div class="progress-bar" style="width: 100%"></div>
                                </div>
                                <span class="progress-description">
                                    Monto total invertido en combustible según los filtros aplicados
                                </span>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="info-box bg-gradient-warning">
                            <span class="info-box-icon"><i class="fas fa-gas-pump"></i></span>
                            <div class="info-box-content">
                                <span class="info-box-text">Total Inversión en DIESEL</span>
                                <span class="info-box-number">{{ \App\Helpers\ColombianDateHelper::formatCurrency($totalInversionDiesel, 2) }}</span>
                                <div class="progress">
                                    <div class="progress-bar bg-warning" style="width: {{ $totalInversion > 0 ? ($totalInversionDiesel / $totalInversion) * 100 : 0 }}%"></div>
                                </div>
                                <span class="progress-description">
                                    {{ $totalInversion > 0 ? number_format(($totalInversionDiesel / $totalInversion) * 100, 1) : 0 }}% del total de inversión
                                </span>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="info-box bg-gradient-info">
                            <span class="info-box-icon"><i class="fas fa-tint"></i></span>
                            <div class="info-box-content">
                                <span class="info-box-text">Total Inversión en GASOLINA PLUS</span>
                                <span class="info-box-number">{{ \App\Helpers\ColombianDateHelper::formatCurrency($totalInversionPlus, 2) }}</span>
                                <div class="progress">
                                    <div class="progress-bar bg-info" style="width: {{ $totalInversion > 0 ? ($totalInversionPlus / $totalInversion) * 100 : 0 }}%"></div>
                                </div>
                                <span class="progress-description">
                                    {{ $totalInversion > 0 ? number_format(($totalInversionPlus / $totalInversion) * 100, 1) : 0 }}% del total de inversión
                                </span>
                            </div>
                        </div>
                    </div>
                @else
                    <!-- Vista normal sin desglose (1 columna) -->
                    <div class="col-md-12">
                        <div class="info-box bg-gradient-success">
                            <span class="info-box-icon"><i class="fas fa-dollar-sign"></i></span>
                            <div class="info-box-content">
                                <span class="info-box-text">Total Inversión en Vehículos</span>
                                <span class="info-box-number">{{ \App\Helpers\ColombianDateHelper::formatCurrency($totalInversion, 2) }}</span>
                                <div class="progress">
                                    <div class="progress-bar" style="width: 100%"></div>
                                </div>
                                <span class="progress-description">
                                    Monto total invertido en los vehículos según los filtros aplicados
                                </span>
                            </div>
                        </div>
                    </div>
                @endif
            </div>

            <!-- Gráfica de Inversión por Vehículo -->
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Inversión por Vehículo</h3>
                </div>
                <div class="card-body">
                    <div class="chart-container" style="position: relative; height:400px;">
                        <canvas id="graficoInversionVehiculo"></canvas>
                    </div>
                </div>
            </div>

            <!-- Tabla de Detalles de Inversión -->
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h3 class="card-title">Detalles de Inversión por Vehículo</h3>
                    <a href="{{ route('admin.vista-detallada.exportar-excel', request()->all()) }}" class="btn btn-success">
                        <i class="fas fa-file-csv mr-1"></i> Exportar a CSV
                    </a>
                </div>
                <div class="card-body p-0">
                    <div class="accordion" id="accordionInversion">
                        @forelse($inversionPorVehiculo as $index => $inversion)
                            <div class="card mb-0 border-top">
                                <div class="card-header d-flex justify-content-between align-items-center" id="heading{{ $index }}">
                                    <div class="row w-100">
                                        <div class="col-md-3">
                                            <strong>{{ $inversion['placaVehiculo'] }}</strong>
                                        </div>
                                        <div class="col-md-4">
                                            @if($inversion['vehiculoInfo'])
                                                {{ $inversion['vehiculoInfo']->modelo }} {{ $inversion['vehiculoInfo']->marca }}
                                            @else
                                                <span class="text-muted">No disponible</span>
                                            @endif
                                        </div>
                                        <div class="col-md-3">
                                            <strong class="text-success">{{ \App\Helpers\ColombianDateHelper::formatCurrency($inversion['total'], 2) }}</strong>
                                        </div>
                                        <div class="col-md-2">
                                            @if($totalInversion > 0)
                                                <div class="progress" style="height: 20px;">
                                                    <div class="progress-bar bg-success" role="progressbar" 
                                                        style="width: {{ ($inversion['total'] / $totalInversion) * 100 }}%;" 
                                                        aria-valuenow="{{ ($inversion['total'] / $totalInversion) * 100 }}" 
                                                        aria-valuemin="0" aria-valuemax="100">
                                                        {{ \App\Helpers\ColombianDateHelper::formatPercentage(($inversion['total'] / $totalInversion) * 100, 2) }}
                                                    </div>
                                                </div>
                                            @else
                                                0%
                                            @endif
                                        </div>
                                    </div>
                                    <button class="btn btn-link text-decoration-none collapsed" type="button" data-toggle="collapse" data-target="#collapse{{ $index }}" aria-expanded="false" aria-controls="collapse{{ $index }}">
                                        <i class="fas fa-chevron-down"></i>
                                    </button>
                                </div>

                                <div id="collapse{{ $index }}" class="collapse" aria-labelledby="heading{{ $index }}" data-parent="#accordionInversion">
                                    <div class="card-body bg-light">
                                        <h5 class="mb-3">Detalle de Inversión - {{ $inversion['placaVehiculo'] }}</h5>
                                        
                                        <!-- Carga los detalles con AJAX -->
                                        <div id="detalleInversion{{ $index }}" class="detalle-inversion-container">
                                            <div class="text-center py-3">
                                                <div class="spinner-border text-primary" role="status">
                                                    <span class="sr-only">Cargando...</span>
                                                </div>
                                                <p class="mt-2">Cargando detalles de facturas...</p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        @empty
                            <div class="card-body">
                                <p class="text-center py-3 text-muted">No hay datos disponibles</p>
                            </div>
                        @endforelse
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal de error -->
    <div class="modal fade" id="errorModal" tabindex="-1" role="dialog" aria-labelledby="errorModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header bg-warning">
                    <h5 class="modal-title" id="errorModalLabel"><i class="fas fa-exclamation-triangle mr-2"></i> Atención</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body text-center py-4">
                    <p class="mb-3">Se ha producido un inconveniente al cargar los detalles de inversión.</p>
                    <p>Vamos a refrescar la página para intentarlo nuevamente.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-primary" id="reloadPageBtn">
                        <i class="fas fa-sync-alt mr-1"></i> Recargar página
                    </button>
                </div>
            </div>
        </div>
    </div>

    @push('styles')
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.css">
    <style>
        .chart-container {
            margin: 20px auto;
        }
        
        /* Estilos para los desplegables */
        #accordionInversion .card-header {
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        
        #accordionInversion .card-header:hover {
            background-color: rgba(0, 0, 0, 0.03);
        }
        
        #accordionInversion .btn-link {
            color: #6c757d;
            transition: all 0.3s ease;
        }
        
        #accordionInversion .btn-link:hover {
            color: #007bff;
        }
        
        #accordionInversion .btn-link:focus {
            text-decoration: none;
            box-shadow: none;
        }
        
        #accordionInversion .btn-link[aria-expanded="true"] .fa-chevron-down {
            transform: rotate(180deg);
            transition: transform 0.3s ease;
        }
        
        #accordionInversion .fa-chevron-down {
            transition: transform 0.3s ease;
        }
        
        .detalle-inversion-container {
            padding: 15px;
            animation: fadeIn 0.5s ease;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .badge {
            padding: 0.4em 0.6em;
            font-size: 85%;
        }
        
        .progress {
            height: 10px;
            border-radius: 5px;
        }
        
        /* Estilos para la tabla de detalles */
        .table-striped tbody tr:nth-of-type(odd) {
            background-color: rgba(0, 0, 0, 0.03);
        }
        
        .table thead th {
            border-bottom: 2px solid #dee2e6;
            background-color: #343a40;
            color: white;
        }
        
        .table tfoot th {
            font-weight: bold;
        }
        
        .table-hover tbody tr:hover {
            background-color: rgba(0, 123, 255, 0.1);
        }
    </style>
    @endpush

    @push('scripts')
    <script src="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.js"></script>
    <script>
        $(document).ready(function() {
            // Convertir datos de PHP a JavaScript
            const vehiculos = {!! json_encode($vehiculos) !!};
            const inversiones = {!! json_encode($inversiones) !!};
            
            // Crear gráfico de barras
            const ctx = document.getElementById('graficoInversionVehiculo').getContext('2d');
            const graficoInversion = new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: vehiculos,
                    datasets: [{
                        label: 'Inversión por Vehículo ($)',
                        data: inversiones,
                        backgroundColor: 'rgba(54, 162, 235, 0.6)',
                        borderColor: 'rgba(54, 162, 235, 1)',
                        borderWidth: 1
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'top',
                        },
                        title: {
                            display: true,
                            text: 'Inversión Total por Vehículo'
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

            // Manejo de los detalles de inversión
            $('#accordionInversion .collapse').on('show.bs.collapse', function () {
                const id = $(this).attr('id');
                const index = id.replace('collapse', '');
                // Corrección para obtener la placa del vehículo correctamente
                const cardHeader = $(this).prev('.card-header');
                const placa = cardHeader.find('.row .col-md-3 strong').first().text().trim();
                
                // Si ya se cargaron los datos, no volver a cargarlos
                if ($(this).data('cargado')) return;
                
                // Realizar la petición AJAX
                $.ajax({
                    url: "{{ route('admin.vista-detallada.detalles-inversion') }}",
                    method: 'GET',
                    data: {
                        placa: placa,
                        fecha_inicio: "{{ request('fecha_inicio') }}",
                        fecha_fin: "{{ request('fecha_fin') }}",
                        tipo_insumo: "{{ request('tipo_insumo') }}"
                    },
                    success: function(response) {
                        // Marcar como cargado
                        $(`#collapse${index}`).data('cargado', true);
                        
                        // Verificar si hay detalles para mostrar
                        if (response.detalles && response.detalles.length > 0) {
                            let html = `
                            <div class="table-responsive">
                                <table class="table table-striped table-bordered">
                                    <thead class="thead-dark">
                                        <tr>
                                            <th>Factura</th>
                                            <th>Fecha</th>
                                            <th>Insumo</th>
                                            <th>Tipo</th>
                                            <th>Cantidad</th>
                                            <th>Valor Unit.</th>
                                            <th>IVA</th>
                                            <th>Total</th>
                                        </tr>
                                    </thead>
                                    <tbody>`;
                            
                            // Añadir filas con los detalles
                            response.detalles.forEach(function(detalle) {
                                const insumoNombre = detalle.insumo ? detalle.insumo.nombre : 'N/A';
                                const insumoTipo = detalle.insumo ? detalle.insumo.tipo_insumo : 'N/A';
                                const fecha = detalle.fecha || 'N/A';
                                html += `
                                    <tr>
                                        <td>${detalle.cod_factura}</td>
                                        <td>${fecha}</td>
                                        <td>${insumoNombre}</td>
                                        <td><span class="badge ${getBadgeClass(insumoTipo)}">${insumoTipo}</span></td>
                                        <td>${new Intl.NumberFormat('es-CO', { minimumFractionDigits: 2, maximumFractionDigits: 2 }).format(detalle.cantidad)}</td>
                                        <td>$${new Intl.NumberFormat('es-CO', { minimumFractionDigits: 2, maximumFractionDigits: 2 }).format(detalle.valor_unit)}</td>
                                        <td>$${new Intl.NumberFormat('es-CO', { minimumFractionDigits: 2, maximumFractionDigits: 2 }).format(detalle.iva)}</td>
                                        <td>$${new Intl.NumberFormat('es-CO', { minimumFractionDigits: 2, maximumFractionDigits: 2 }).format(detalle.total_parcial)}</td>
                                    </tr>`;
                            });
                            
                            html += `
                                </tbody>
                                <tfoot class="bg-secondary text-white">
                                    <tr>
                                        <th colspan="6" class="text-right">Total IVA:</th>
                                        <th>$${new Intl.NumberFormat('es-CO', { minimumFractionDigits: 2, maximumFractionDigits: 2 }).format(response.detalles.reduce((sum, detalle) => sum + parseFloat(detalle.iva || 0), 0))}</th>
                                        <th></th>
                                    </tr>
                                    <tr>
                                        <th colspan="7" class="text-right">Total Inversión:</th>
                                        <th>$${new Intl.NumberFormat('es-CO', { minimumFractionDigits: 2, maximumFractionDigits: 2 }).format(response.totalInversion)}</th>
                                    </tr>
                                </tfoot>
                            </table>
                        </div>`;
                            
                            // Mostrar el HTML generado
                            $(`#detalleInversion${index}`).html(html);
                        } else {
                            $(`#detalleInversion${index}`).html('<div class="alert alert-info">No hay detalles disponibles para mostrar.</div>');
                        }
                    },
                    error: function(xhr, status, error) {
                        // Mostrar modal de error en lugar de mensaje inline
                        $('#errorModal').modal('show');
                        
                        // Cerrar el acordeón
                        $(`#collapse${index}`).collapse('hide');
                    }
                });
            });
            
            // Manejar el botón para recargar la página
            $('#reloadPageBtn').on('click', function() {
                location.reload();
            });
            
            // Cerrar automáticamente el modal y recargar la página después de 4 segundos
            $('#errorModal').on('shown.bs.modal', function() {
                setTimeout(function() {
                    location.reload();
                }, 4000);
            });
            
            // Función para asignar clase de badge según tipo de insumo
            function getBadgeClass(tipo) {
                switch(tipo) {
                    case 'CONSUMO': return 'badge-primary';
                    case 'MANO DE OBRA': return 'badge-success';
                    case 'REPUESTO': return 'badge-warning';
                    case 'LUBRICANTE': return 'badge-info';
                    case 'COMBUSTIBLE': return 'badge-danger';
                    default: return 'badge-secondary';
                }
            }
        });
    </script>
    @endpush
</x-adminlte-layout> 