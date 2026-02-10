<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reporte de Inversión por Vehículos - Hospital Universitario del Valle</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.css">
    <style>
        @media print {
            body {
                padding: 0;
                margin: 0;
            }
            .no-print {
                display: none !important;
            }
            .page-break {
                page-break-before: always;
            }
            .print-container {
                width: 100%;
                margin: 0;
                padding: 0;
            }
            .header-title {
                font-size: 24px !important;
            }
        }
        
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
        }
        
        .print-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
            background-color: #fff;
        }
        
        .header {
            display: flex;
            align-items: center;
            margin-bottom: 30px;
            border-bottom: 3px solid #0056b3;
            padding-bottom: 15px;
        }
        
        .logo {
            max-width: 150px;
            margin-right: 20px;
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
        
        .chart-container {
            height: 400px;
            margin: 30px 0;
        }
        
        .filters-info {
            background-color: #f8f9fa;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        
        .filters-info h4 {
            margin-top: 0;
            font-size: 18px;
            color: #0056b3;
        }
        
        .btn-print {
            background-color: #28a745;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-bottom: 20px;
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
        
        .summary-box {
            background-color: #28a745;
            color: white;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 30px;
        }
        
        .summary-box h3 {
            margin-top: 0;
            font-size: 20px;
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
    <div class="print-container">
        <button class="btn-print no-print" onclick="window.print()">
            <i class="fas fa-print mr-1"></i> Imprimir Informe
        </button>
        
        <a href="{{ route('admin.vista-detallada.index', request()->all()) }}" class="btn-print no-print" style="background-color: #dc3545; margin-left: 10px;">
            <i class="fas fa-sign-out-alt mr-1"></i> Salir
        </a>
        
        <div class="header">
            <img src="{{ asset('images/huv1.jpg') }}" alt="Hospital Universitario del Valle" class="logo">
            <h1 class="header-title">Hospital Universitario del Valle</h1>
        </div>
        
        <h2 class="text-center mb-4">Reporte de Inversión por Vehículos</h2>
        
        <div class="filters-info">
            <h4>Filtros Aplicados</h4>
            <div class="row">
                <div class="col-md-4">
                    <p><strong>Fecha Inicio:</strong> {{ $filtros['fecha_inicio'] ?? 'Todas las fechas' }}</p>
                </div>
                <div class="col-md-4">
                    <p><strong>Fecha Fin:</strong> {{ $filtros['fecha_fin'] ?? 'Todas las fechas' }}</p>
                </div>
                <div class="col-md-4">
                    <p><strong>Tipo de Insumo:</strong> {{ $filtros['tipo_insumo'] ?? 'Todos los tipos' }}</p>
                </div>
            </div>
        </div>
        
        <div class="summary-box">
            <h3>Resumen General</h3>
            @if($mostrarDesgloseCombutible)
                <!-- Resumen con desglose de combustible -->
                <div class="row">
                    <div class="col-md-4">
                        <p><strong>Total Inversión en Vehículos:</strong> {{ \App\Helpers\ColombianDateHelper::formatCurrency($totalInversion, 2) }}</p>
                    </div>
                    <div class="col-md-4">
                        <p><strong>Total Inversión en DIESEL:</strong> {{ \App\Helpers\ColombianDateHelper::formatCurrency($totalInversionDiesel, 2) }}</p>
                        <small class="text-muted">({{ $totalInversion > 0 ? number_format(($totalInversionDiesel / $totalInversion) * 100, 1) : 0 }}% del total)</small>
                    </div>
                    <div class="col-md-4">
                        <p><strong>Total Inversión en GASOLINA PLUS:</strong> {{ \App\Helpers\ColombianDateHelper::formatCurrency($totalInversionPlus, 2) }}</p>
                        <small class="text-muted">({{ $totalInversion > 0 ? number_format(($totalInversionPlus / $totalInversion) * 100, 1) : 0 }}% del total)</small>
                    </div>
                </div>
                <div class="row mt-2">
                    <div class="col-md-12">
                        <p><strong>Cantidad de Vehículos:</strong> {{ count($vehiculos) }}</p>
                    </div>
                </div>
            @else
                <!-- Resumen normal sin desglose -->
                <div class="row">
                    <div class="col-md-6">
                        <p><strong>Total Inversión en Vehículos:</strong> {{ \App\Helpers\ColombianDateHelper::formatCurrency($totalInversion, 2) }}</p>
                    </div>
                    <div class="col-md-6">
                        <p><strong>Cantidad de Vehículos:</strong> {{ count($vehiculos) }}</p>
                    </div>
                </div>
            @endif
        </div>
        
        <div class="chart-container">
            <canvas id="graficoInversionVehiculo"></canvas>
        </div>
        
        <h3 class="mt-4 mb-3">Detalles de Inversión por Vehículo</h3>
        <div class="table-responsive">
            <table class="table table-striped">
                <thead>
                    <tr>
                        <th>Placa</th>
                        <th>Vehículo</th>
                        <th>Inversión Total</th>
                        <th>% del Total</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($inversionPorVehiculo as $inversion)
                        <tr>
                            <td>{{ $inversion['placaVehiculo'] }}</td>
                            <td>
                                @if($inversion['vehiculoInfo'])
                                    {{ $inversion['vehiculoInfo']->modelo }} {{ $inversion['vehiculoInfo']->marca }}
                                @else
                                    <span class="text-muted">No disponible</span>
                                @endif
                            </td>
                            <td>{{ \App\Helpers\ColombianDateHelper::formatCurrency($inversion['total'], 2) }}</td>
                            <td>
                                @if($totalInversion > 0)
                                    {{ \App\Helpers\ColombianDateHelper::formatPercentage(($inversion['total'] / $totalInversion) * 100, 2) }}
                                @else
                                    0,00%
                                @endif
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="4" class="text-center py-3">No hay datos disponibles</td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>
        
        <div class="timestamp">
            Fecha y hora de generación: {{ now()->format('d/m/Y H:i:s') }}
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.js"></script>
    <script>
        $(document).ready(function() {
            // Convertir datos de PHP a JavaScript
            const vehiculos = {!! json_encode($vehiculos) !!};
            const inversiones = {!! json_encode($inversiones) !!};
            
            // Crear gráfico de barras
            if (vehiculos.length > 0 && inversiones.length > 0) {
                const ctx = document.getElementById('graficoInversionVehiculo').getContext('2d');
                const graficoInversion = new Chart(ctx, {
                    type: 'bar',
                    data: {
                        labels: vehiculos,
                        datasets: [{
                            label: 'Inversión por Vehículo ($)',
                            data: inversiones,
                            backgroundColor: 'rgba(0, 86, 179, 0.7)',
                            borderColor: 'rgba(0, 86, 179, 1)',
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
            }
        });
    </script>
</body>
</html> 