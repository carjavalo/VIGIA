<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">Carga de Combustible</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('dashboard') }}">Inicio</a></li>
        <li class="breadcrumb-item active">Carga de Combustible</li>
    </x-slot>
            
            @if(session('success'))
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="fas fa-check-circle mr-2"></i>
                    {{ session('success') }}
                    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
            @endif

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

            <div class="row">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">
                                <i class="fas fa-gas-pump mr-2"></i>
                                Cargar Archivo de Combustible
                            </h3>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-8">
                                    <form action="{{ route('admin.carga-combustible.upload') }}" method="POST" enctype="multipart/form-data" id="uploadForm">
                                        @csrf
                                        <div class="form-group">
                                            <label for="archivo_excel">
                                                <i class="fas fa-file-excel mr-1"></i>
                                                Seleccionar archivo Excel o CSV
                                            </label>
                                            <div class="input-group">
                                                <div class="custom-file">
                                                    <input type="file" class="custom-file-input" id="archivo_excel" name="archivo_excel" accept=".xlsx,.xls,.csv" required>
                                                    <label class="custom-file-label" for="archivo_excel">Seleccionar archivo...</label>
                                                </div>
                                            </div>
                                            <small class="form-text text-muted">
                                                <i class="fas fa-info-circle mr-1"></i>
                                                Formatos permitidos: .xlsx, .xls, .csv (máximo 10MB)
                                            </small>
                                        </div>

                                        <div class="form-group">
                                            <button type="submit" class="btn btn-primary" id="btnUpload">
                                                <i class="fas fa-upload mr-2"></i>
                                                Cargar y Procesar Archivo
                                            </button>
                                        </div>
                                    </form>
                                </div>
                                <div class="col-md-4">
                                    <div class="alert alert-info">
                                        <h6><i class="fas fa-info-circle mr-2"></i>Información importante:</h6>
                                        <ul class="mb-0">
                                            <li>Los datos se procesarán desde la <strong>fila 10</strong> en adelante</li>
                                            <li>Las placas se formatean automáticamente: <strong>OKZ123 → OKZ 123</strong></li>
                                            <li>Los códigos de factura deben ser únicos</li>
                                            <li>Los tipos de combustible deben contener: <strong>PLUS</strong> o <strong>DIESEL</strong></li>
                                        </ul>
                                    </div>

                                    <div class="alert alert-warning">
                                        <h6><i class="fas fa-exclamation-triangle mr-2"></i>Nota sobre archivos Excel:</h6>
                                        <p class="mb-0">
                                            Si experimenta problemas con archivos Excel (.xlsx, .xls), puede exportar su archivo como <strong>CSV</strong> 
                                            desde Excel usando "Archivo" → "Guardar como" → "CSV (delimitado por comas)" y mantener la misma estructura de columnas.
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Estructura esperada del archivo -->
            <div class="row">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">
                                <i class="fas fa-table mr-2"></i>
                                Estructura Esperada del Archivo
                            </h3>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-bordered table-sm">
                                    <thead class="thead-light">
                                        <tr>
                                            <th>Columna</th>
                                            <th>Campo</th>
                                            <th>Descripción</th>
                                            <th>Ejemplo</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <tr>
                                            <td><strong>A</strong></td>
                                            <td>Código Factura</td>
                                            <td>Código único de la factura</td>
                                            <td>FACT001</td>
                                        </tr>
                                        <tr>
                                            <td><strong>B</strong></td>
                                            <td>Fecha</td>
                                            <td>Fecha y hora de la transacción</td>
                                            <td>2025-09-02 08:00:00</td>
                                        </tr>
                                        <tr>
                                            <td><strong>F</strong></td>
                                            <td>Placa Vehículo</td>
                                            <td>Placa del vehículo (formato: OKZ123 → OKZ 123)</td>
                                            <td>OKZ123 → OKZ 123</td>
                                        </tr>
                                        <tr>
                                            <td><strong>I</strong></td>
                                            <td>Tipo Combustible</td>
                                            <td>Debe contener PLUS o DIESEL (ej: "GASOLINA PLUS PREMIUM", "DIESEL EXTRA")</td>
                                            <td>GASOLINA PLUS PREMIUM</td>
                                        </tr>
                                        <tr>
                                            <td><strong>J</strong></td>
                                            <td>Cantidad</td>
                                            <td>Cantidad de combustible (decimal con 3 decimales)</td>
                                            <td>50.500</td>
                                        </tr>
                                        <tr>
                                            <td><strong>L</strong></td>
                                            <td>IVA</td>
                                            <td>Valor del IVA (decimal con 2 decimales)</td>
                                            <td>9500</td>
                                        </tr>
                                        <tr>
                                            <td><strong>M</strong></td>
                                            <td>Subtotal/Total</td>
                                            <td>Subtotal de la transacción (decimal con 3 decimales)</td>
                                            <td>59500</td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                            <div class="alert alert-info mt-3">
                                <i class="fas fa-lightbulb mr-2"></i>
                                <strong>Nota:</strong> Los datos automáticos que se configurarán son:
                                <ul class="mb-0 mt-2">
                                    <li><strong>Proveedor:</strong> ESTACION DE SERVICIO LA 25</li>
                                    <li><strong>Teléfono:</strong> 3147965989</li>
                                    <li><strong>Recibido por:</strong> {{ auth()->user()->name }}</li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
    <x-slot name="scripts">
<script>
$(document).ready(function() {
    // Actualizar label del archivo seleccionado
    $('#archivo_excel').on('change', function() {
        var fileName = $(this).val().split('\\').pop();
        $(this).next('.custom-file-label').html(fileName);
    });

    // Mostrar loading al enviar formulario
    $('#uploadForm').on('submit', function() {
        $('#btnUpload').html('<i class="fas fa-spinner fa-spin mr-2"></i>Procesando archivo...');
        $('#btnUpload').prop('disabled', true);
    });
});
</script>
    </x-slot>
</x-adminlte-layout>
