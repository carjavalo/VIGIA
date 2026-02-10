<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">Vista Previa - Carga de Combustible</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('dashboard') }}">Inicio</a></li>
        <li class="breadcrumb-item"><a href="{{ route('admin.carga-combustible.index') }}">Carga de Combustible</a></li>
        <li class="breadcrumb-item active">Vista Previa</li>
    </x-slot>
            
            @if(session('error'))
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="fas fa-exclamation-triangle mr-2"></i>
                    {{ session('error') }}
                    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
            @endif

            @if(session('errores_detalle'))
                <div class="alert alert-warning alert-dismissible fade show" role="alert">
                    <h6><i class="fas fa-exclamation-triangle mr-2"></i>Errores encontrados:</h6>
                    <ul class="mb-0">
                        @foreach(session('errores_detalle') as $error)
                            <li>{{ $error }}</li>
                        @endforeach
                    </ul>
                    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
            @endif

            <!-- Resumen del archivo -->
            <div class="row">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">
                                <i class="fas fa-file-excel mr-2"></i>
                                Resumen del Archivo: {{ $nombre_archivo }}
                            </h3>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-3">
                                    <div class="info-box">
                                        <span class="info-box-icon bg-info"><i class="fas fa-list"></i></span>
                                        <div class="info-box-content">
                                            <span class="info-box-text">Total de Registros</span>
                                            <span class="info-box-number">{{ $total_filas }}</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="info-box">
                                        <span class="info-box-icon bg-success"><i class="fas fa-check"></i></span>
                                        <div class="info-box-content">
                                            <span class="info-box-text">Registros Válidos</span>
                                            <span class="info-box-number">{{ count($datos) }}</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="info-box">
                                        <span class="info-box-icon bg-warning"><i class="fas fa-exclamation-triangle"></i></span>
                                        <div class="info-box-content">
                                            <span class="info-box-text">Errores</span>
                                            <span class="info-box-number">{{ count($errores) }}</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3">
                                    <div class="info-box">
                                        <span class="info-box-icon bg-primary"><i class="fas fa-user"></i></span>
                                        <div class="info-box-content">
                                            <span class="info-box-text">Procesado por</span>
                                            <span class="info-box-number text-sm">{{ auth()->user()->name }}</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Datos extraídos -->
            <div class="row">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">
                                <i class="fas fa-table mr-2"></i>
                                Datos Extraídos del Archivo
                            </h3>
                        </div>
                        <div class="card-body">
                            @if(count($datos) > 0)
                                <div class="table-responsive">
                                    <table class="table table-bordered table-striped table-hover" id="tablaPreview">
                                        <thead class="thead-dark">
                                            <tr>
                                                <th>Fila</th>
                                                <th>Código Factura</th>
                                                <th>Fecha</th>
                                                <th>Placa Vehículo</th>
                                                <th>Tipo Combustible</th>
                                                <th>Cantidad</th>
                                                <th>IVA</th>
                                                <th>Subtotal</th>
                                                <th>Total a Pagar</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            @foreach($datos as $fila)
                                                <tr>
                                                    <td>{{ $fila['fila'] }}</td>
                                                    <td><span class="badge badge-primary">{{ $fila['codigo_factura'] }}</span></td>
                                                    <td>{{ $fila['fecha'] }}</td>
                                                    <td><span class="badge badge-info">{{ $fila['placa_vehiculo'] }}</span></td>
                                                    <td>
                                                        <span class="badge {{ $fila['tipo_combustible'] == 'PLUS' ? 'badge-success' : 'badge-warning' }}">
                                                            {{ $fila['tipo_combustible'] }}
                                                        </span>
                                                    </td>
                                                    <td class="text-right">{{ number_format((float)$fila['cantidad'], 3) }}</td>
                                                    <td class="text-right">${{ number_format((float)$fila['iva'], 2) }}</td>
                                                    <td class="text-right">${{ number_format((float)$fila['subtotal'], 3) }}</td>
                                                    <td class="text-right"><strong>${{ number_format((float)$fila['total_pagar'], 3) }}</strong></td>
                                                </tr>
                                            @endforeach
                                        </tbody>
                                        <tfoot>
                                            <tr class="bg-light">
                                                <th colspan="5">TOTALES</th>
                                                <th class="text-right">{{ number_format(array_sum(array_map('floatval', array_column($datos, 'cantidad'))), 3) }}</th>
                                                <th class="text-right">${{ number_format(array_sum(array_map('floatval', array_column($datos, 'iva'))), 2) }}</th>
                                                <th class="text-right">${{ number_format(array_sum(array_map('floatval', array_column($datos, 'subtotal'))), 3) }}</th>
                                                <th class="text-right"><strong>${{ number_format(array_sum(array_map('floatval', array_column($datos, 'total_pagar'))), 3) }}</strong></th>
                                            </tr>
                                        </tfoot>
                                    </table>
                                </div>

                                <!-- Botones de acción -->
                                <div class="row mt-4">
                                    <div class="col-12">
                                        <div class="d-flex justify-content-between">
                                            <a href="{{ route('admin.carga-combustible.index') }}" class="btn btn-secondary">
                                                <i class="fas fa-arrow-left mr-2"></i>
                                                Volver a Cargar Archivo
                                            </a>
                                            
                                            @php
                                                $tieneDuplicadosCriticos = isset($duplicados) && (count($duplicados['por_codigo_factura']) > 0 || count($duplicados['filas_exactas']) > 0);
                                            @endphp

                                            @if($tieneDuplicadosCriticos)
                                                <div class="alert alert-danger">
                                                    <i class="fas fa-ban mr-2"></i>
                                                    <strong>Procesamiento Bloqueado:</strong> No se puede procesar el archivo debido a duplicados críticos.
                                                    Corrija los duplicados en el archivo Excel y vuelva a cargar.
                                                </div>
                                                <button type="button" class="btn btn-danger btn-lg" disabled>
                                                    <i class="fas fa-ban mr-2"></i>
                                                    Procesamiento Bloqueado por Duplicados
                                                </button>
                                            @else
                                                <form action="{{ route('admin.carga-combustible.process') }}" method="POST" id="processForm">
                                                    @csrf
                                                    <button type="submit" class="btn btn-success btn-lg" id="btnProcess">
                                                        <i class="fas fa-database mr-2"></i>
                                                        Procesar y Guardar en Base de Datos
                                                    </button>
                                                </form>
                                            @endif
                                        </div>
                                    </div>
                                </div>
                            @else
                                <div class="alert alert-warning">
                                    <i class="fas fa-exclamation-triangle mr-2"></i>
                                    No se encontraron datos válidos para procesar en el archivo.
                                </div>
                                <a href="{{ route('admin.carga-combustible.index') }}" class="btn btn-secondary">
                                    <i class="fas fa-arrow-left mr-2"></i>
                                    Volver a Cargar Archivo
                                </a>
                            @endif
                        </div>
                    </div>
                </div>
            </div>

            <!-- Errores encontrados -->
            @if(count($errores) > 0)
                <div class="row">
                    <div class="col-12">
                        <div class="card">
                            <div class="card-header">
                                <h3 class="card-title">
                                    <i class="fas fa-exclamation-triangle mr-2"></i>
                                    Errores Encontrados
                                </h3>
                            </div>
                            <div class="card-body">
                                <div class="alert alert-danger">
                                    <h6><i class="fas fa-bug mr-2"></i>Se encontraron los siguientes errores:</h6>
                                    <ul class="mb-0">
                                        @foreach($errores as $error)
                                            <li>{{ $error }}</li>
                                        @endforeach
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            @endif

            <!-- Duplicados encontrados -->
            @if(isset($duplicados) && (count($duplicados['por_codigo_factura']) > 0 || count($duplicados['por_combinacion_campos']) > 0 || count($duplicados['filas_exactas']) > 0))
                <div class="row">
                    <div class="col-12">
                        <div class="card">
                            <div class="card-header">
                                <h3 class="card-title">
                                    <i class="fas fa-copy mr-2"></i>
                                    Registros Duplicados Detectados
                                </h3>
                            </div>
                            <div class="card-body">
                                <div class="alert alert-warning">
                                    <h6><i class="fas fa-exclamation-triangle mr-2"></i>Se detectaron registros duplicados que requieren atención:</h6>

                                    @if(count($duplicados['por_codigo_factura']) > 0)
                                        <div class="mt-3">
                                            <h6><strong>Duplicados por Código de Factura:</strong></h6>
                                            <ul class="mb-2">
                                                @foreach($duplicados['por_codigo_factura'] as $duplicado)
                                                    <li>
                                                        <span class="badge badge-danger">{{ $duplicado['codigo_factura'] }}</span>
                                                        aparece en las filas:
                                                        @foreach($duplicado['filas'] as $fila)
                                                            <span class="badge badge-secondary">{{ $fila }}</span>
                                                        @endforeach
                                                    </li>
                                                @endforeach
                                            </ul>
                                        </div>
                                    @endif

                                    @if(count($duplicados['por_combinacion_campos']) > 0)
                                        <div class="mt-3">
                                            <h6><strong>Duplicados por Combinación de Campos:</strong></h6>
                                            <ul class="mb-2">
                                                @foreach($duplicados['por_combinacion_campos'] as $duplicado)
                                                    <li>
                                                        Código: <span class="badge badge-info">{{ $duplicado['codigo_factura'] }}</span>
                                                        + Fecha: <span class="badge badge-info">{{ $duplicado['fecha'] }}</span>
                                                        + Placa: <span class="badge badge-info">{{ $duplicado['placa_vehiculo'] }}</span>
                                                        en filas:
                                                        @foreach($duplicado['filas'] as $fila)
                                                            <span class="badge badge-secondary">{{ $fila }}</span>
                                                        @endforeach
                                                    </li>
                                                @endforeach
                                            </ul>
                                        </div>
                                    @endif

                                    @if(count($duplicados['filas_exactas']) > 0)
                                        <div class="mt-3">
                                            <h6><strong>Filas Exactamente Iguales:</strong></h6>
                                            <ul class="mb-2">
                                                @foreach($duplicados['filas_exactas'] as $duplicado)
                                                    <li>
                                                        Filas idénticas:
                                                        @foreach($duplicado['filas'] as $fila)
                                                            <span class="badge badge-secondary">{{ $fila }}</span>
                                                        @endforeach
                                                        (Código: <span class="badge badge-warning">{{ $duplicado['datos']['codigo_factura'] }}</span>)
                                                    </li>
                                                @endforeach
                                            </ul>
                                        </div>
                                    @endif

                                    <div class="mt-3 p-3 bg-light rounded">
                                        <h6><i class="fas fa-info-circle mr-2"></i>Recomendaciones:</h6>
                                        <ul class="mb-0">
                                            <li><strong>Códigos de factura duplicados:</strong> Cada factura debe tener un código único. Revise el archivo Excel.</li>
                                            <li><strong>Combinaciones duplicadas:</strong> Verifique si son registros legítimos o errores de captura.</li>
                                            <li><strong>Filas exactas:</strong> Elimine las filas duplicadas del archivo antes de procesar.</li>
                                            <li><strong>Acción sugerida:</strong> Corrija los duplicados en el archivo Excel y vuelva a cargar.</li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            @endif
    <x-slot name="scripts">
<script>
$(document).ready(function() {
    // Inicializar DataTable
    $('#tablaPreview').DataTable({
        "responsive": true,
        "lengthChange": false,
        "autoWidth": false,
        "pageLength": 25,
        "language": {
            "url": "{{ asset('js/datatables/i18n/es-ES.json') }}"
        },
        "columnDefs": [
            { "orderable": false, "targets": [0] }
        ]
    });

    // Mostrar loading al procesar
    $('#processForm').on('submit', function() {
        $('#btnProcess').html('<i class="fas fa-spinner fa-spin mr-2"></i>Procesando datos...');
        $('#btnProcess').prop('disabled', true);
    });
});
</script>
    </x-slot>
</x-adminlte-layout>
