<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Crear Nueva Factura') }}</h1>
    </x-slot>

    @push('head')
        <meta name="csrf-token" content="{{ csrf_token() }}">
        <!-- SweetAlert2 -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    @endpush

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.facturas.index') }}">Administración de Facturas</a></li>
        <li class="breadcrumb-item active">Crear</li>
    </x-slot>

    <form method="POST" action="{{ route('admin.facturas.store') }}" id="facturaForm" enctype="multipart/form-data">
        @csrf
        <div class="row">
            <!-- Información de la Factura -->
            <div class="col-md-6">
                <div class="card card-primary">
                    <div class="card-header">
                        <h3 class="card-title">Información de la Factura</h3>
                    </div>
                    <div class="card-body">
                        <!-- Código Factura -->
                        <div class="form-group">
                            <label for="codigo_factura">{{ __('Código de Factura') }}</label>
                            <input id="codigo_factura" class="form-control @error('codigo_factura') is-invalid @enderror" type="text" name="codigo_factura" value="{{ old('codigo_factura') }}" required autofocus autocomplete="codigo_factura">
                            @error('codigo_factura')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                            @enderror
                        </div>

                        <!-- Fecha y Hora -->
                        <div class="form-group">
                            <label for="fecha">{{ __('Fecha y Hora') }}</label>
                            <input id="fecha" class="form-control @error('fecha') is-invalid @enderror" type="datetime-local" name="fecha" value="{{ old('fecha') ?? now('America/Bogota')->format('Y-m-d\TH:i') }}" required>
                            @error('fecha')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                            @enderror
                            <small class="form-text text-muted">
                                Seleccione la fecha y hora de la factura (hora de Colombia - UTC-5).
                            </small>
                        </div>

                        <!-- Archivo PDF de la Factura -->
                        <div class="form-group">
                            <label for="factura_pdf">{{ __('Factura Original (PDF)') }}</label>
                            <div class="input-group">
                                <div class="custom-file">
                                    <input type="file" class="custom-file-input @error('factura_pdf') is-invalid @enderror" id="factura_pdf" name="factura_pdf" accept=".pdf">
                                    <label class="custom-file-label" for="factura_pdf">Seleccionar archivo</label>
                                </div>
                            </div>
                            <small class="text-muted">Tamaño máximo: 5MB - Formato permitido: PDF</small>
                            @error('factura_pdf')
                                <span class="invalid-feedback d-block" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                            @enderror
                        </div>

                        <!-- Total a Pagar (calculado automáticamente) -->
                        <div class="form-group">
                            <label for="total_pagar">{{ __('Total a Pagar') }}</label>
                            <input id="total_pagar" class="form-control bg-light @error('total_pagar') is-invalid @enderror" type="number" name="total_pagar" value="{{ old('total_pagar') ?? 0 }}" readonly step="0.01" min="0">
                            @error('total_pagar')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                            @enderror
                        </div>
                        
                        <!-- Total Items Facturados -->
                        <div class="form-group">
                            <label for="total_items">{{ __('Total Items Facturados') }}</label>
                            <input id="total_items" class="form-control bg-light" type="text" value="0" readonly>
                            <small class="text-muted">Se actualizará automáticamente al agregar detalles</small>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Información del Proveedor y Cliente -->
            <div class="col-md-6">
                <div class="card card-info">
                    <div class="card-header">
                        <h3 class="card-title">Información del Proveedor y Cliente</h3>
                    </div>
                    <div class="card-body">
                        <!-- Proveedor -->
                        <div class="form-group">
                            <label for="proveedor_name">{{ __('Proveedor') }}</label>
                            <select id="proveedor_name" name="proveedor_name" class="form-control @error('proveedor_name') is-invalid @enderror" required>
                                <option value="">Seleccione un proveedor</option>
                                @foreach($proveedores as $proveedor)
                                    <option value="{{ $proveedor->name }}" data-telefono="{{ $proveedor->contacto }}" {{ Auth::user()->id === $proveedor->id ? 'selected' : '' }}>
                                        {{ $proveedor->name }}
                                    </option>
                                @endforeach
                            </select>
                            @error('proveedor_name')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                            @enderror
                        </div>

                        <!-- Teléfono del Proveedor -->
                        <div class="form-group">
                            <label for="proveedor_tel">{{ __('Teléfono del Proveedor') }}</label>
                            <input id="proveedor_tel" class="form-control bg-light @error('proveedor_tel') is-invalid @enderror" type="text" name="proveedor_tel" value="{{ old('proveedor_tel') }}" required readonly>
                            @error('proveedor_tel')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                            @enderror
                        </div>

                        <!-- Cliente que recibe -->
                        <div class="form-group">
                            <label for="recibio_cliente">{{ __('Recibido por') }}</label>
                            <select id="recibio_cliente" name="recibio_cliente" class="form-control @error('recibio_cliente') is-invalid @enderror" required>
                                <option value="">Seleccione quien recibió</option>
                                @foreach($clientes as $cliente)
                                    <option value="{{ $cliente->name }}">{{ $cliente->name }} ({{ $cliente->role->nombre }})</option>
                                @endforeach
                            </select>
                            @error('recibio_cliente')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                            @enderror
                        </div>

                        <!-- Placa Vehículo Principal -->
                        <div class="form-group">
                            <label for="placa_principal">{{ __('Placa de Vehículo') }}</label>
                            <select id="placa_principal" name="placa_principal" class="form-control select2bs4 @error('placa_principal') is-invalid @enderror">
                                <option value="">Seleccione una placa</option>
                                @foreach($vehiculos as $vehiculo)
                                    <option value="{{ $vehiculo->placa }}">{{ $vehiculo->placa }} - {{ $vehiculo->marca }}</option>
                                @endforeach
                            </select>
                            <small class="text-muted">Esta placa se aplicará automáticamente a todos los detalles de la factura. Puede escribir para buscar.</small>
                            @error('placa_principal')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                            @enderror
                        </div>

                        <!-- Botón para Cargar Documentos Adicionales -->
                        <div class="form-group">
                            <button type="button" class="btn btn-info btn-block" data-toggle="modal" data-target="#documentosModal" data-backdrop="false" data-keyboard="true">
                                <i class="fas fa-file-upload mr-2"></i>
                                Cargar Factura en PDF
                            </button>
                            <small class="text-muted">Si quieres cargar la factura de manera automatica digita esta opcion</small>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Detalles de la Factura -->
        <div class="col-12">
            <div class="card card-success">
                <div class="card-header">
                    <h3 class="card-title">Detalles de la Factura</h3>
                    <div class="card-tools">
                        <button type="button" id="agregarDetalle" class="btn btn-success btn-sm" style="background-color: #218838; border-color: #1e7e34;">
                            <i class="fas fa-plus mr-1"></i> Agregar Detalle
                        </button>
                    </div>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive detalles-tabla-contenedor">
                        <table id="detalles-table" class="table table-striped">
                            <thead>
                                <tr>
                                    <th style="width: 25%;">Insumo</th>
                                    <th style="width: 20%;">Placa Vehículo</th>
                                    <th style="width: 10%;">Cantidad</th>
                                    <th style="width: 15%;" data-toggle="tooltip" title="Para insumos normales, el subtotal se calcula con una disminución automática del 19% de este valor. Para LUBRICANTES y COMBUSTIBLES no se aplica IVA.">Valor Unit. <i class="fas fa-info-circle text-info"></i></th>
                                    <th style="width: 15%;" data-toggle="tooltip" title="Puede editar este valor directamente para ajustar el Valor Unit. automáticamente">Subtotal <i class="fas fa-info-circle text-info"></i></th>
                                    <th style="width: 10%;">IVA</th>
                                    <th style="width: 15%;">Total Parcial</th>
                                    <th style="width: 5%;"></th>
                                </tr>
                            </thead>
                            <tbody id="detalles-container">
                                <tr id="sin-detalles">
                                    <td colspan="8" class="text-center text-muted py-3">
                                        No hay detalles agregados. Utilice el botón "Agregar Detalle".
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-striped mb-0">
                            <tfoot>
                                <tr>
                                    <td colspan="4" class="text-right font-weight-bold">Subtotal:</td>
                                    <td id="total-subtotal-display" class="text-right font-weight-bold">$0</td>
                                    <td></td>
                                    <td></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td colspan="5" class="text-right font-weight-bold">Total IVA:</td>
                                    <td id="total-iva-display" class="text-right font-weight-bold">$0</td>
                                    <td></td>
                                    <td></td>
                                </tr>
                                <tr>
                                    <td colspan="6" class="text-right font-weight-bold">Total a Pagar:</td>
                                    <td id="total-pagar-display" class="text-right font-weight-bold">$0</td>
                                    <td></td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <!-- Errores de validación para detalles -->
        <div class="col-12">
            <div id="detalles-error" class="text-danger my-2">
                @error('detalles')
                    <span>{{ $message }}</span>
                @enderror
            </div>
        </div>

        <!-- Botones de acción -->
        <div class="col-12 d-flex justify-content-end mb-4">
            <a href="{{ route('admin.facturas.index') }}" class="btn btn-secondary mr-2">
                <i class="fas fa-times mr-1"></i> Cancelar
            </a>
            <button type="submit" id="submitButton" class="btn btn-primary">
                <i class="fas fa-save mr-1"></i> Guardar Factura
            </button>
        </div>
    </form>

    <!-- Contenedor de Modales Duales (OCR + PDF Preview) -->
    <div class="modal fade" id="documentosModal" tabindex="-1" role="dialog" aria-labelledby="documentosModalLabel" aria-hidden="true" data-backdrop="false" data-keyboard="true">
        <!-- Contenedor para ambos modales lado a lado -->
        <div class="dual-modal-container">
            <!-- Modal Izquierdo: Datos OCR -->
            <div class="modal-dialog modal-left" role="document">
                <div class="modal-content">
                <div class="modal-header bg-info">
                    <h5 class="modal-title text-white" id="documentosModalLabel">
                        <i class="fas fa-file-upload mr-2"></i>
                        Datos a Cargar por OCR
                    </h5>
                    <button type="button" class="close text-white" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6">
                            <!-- Campo de Fecha -->
                            <div class="form-group">
                                <label for="documento_fecha">
                                    <i class="fas fa-calendar-alt mr-1"></i>
                                    Fecha del Documento
                                </label>
                                <input type="date"
                                       id="documento_fecha"
                                       class="form-control"
                                       placeholder="Seleccione una fecha">
                                <small class="text-muted">Seleccione la fecha asociada al documento</small>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <!-- Campo de Carga de Archivos -->
                            <div class="form-group">
                                <label for="documento_archivo">
                                    <i class="fas fa-file-pdf mr-1"></i>
                                    Archivo PDF
                                </label>
                                <div class="custom-file">
                                    <input type="file"
                                           class="custom-file-input"
                                           id="documento_archivo"
                                           accept=".pdf"
                                           disabled>
                                    <label class="custom-file-label" for="documento_archivo">
                                        Seleccionar archivo PDF
                                    </label>
                                </div>
                                <small class="text-muted">Solo archivos PDF. Máximo 5MB</small>
                            </div>
                        </div>
                    </div>

                    <!-- Área de Drag & Drop -->
                    <div class="row mt-3">
                        <div class="col-12">
                            <div id="dropZone" class="border border-dashed border-secondary rounded p-4 text-center" style="min-height: 120px; background-color: #f8f9fa; transition: all 0.3s ease;">
                                <div id="dropZoneContent">
                                    <i class="fas fa-cloud-upload-alt fa-3x text-muted mb-3"></i>
                                    <p class="text-muted mb-2">
                                        <strong>Arrastra y suelta tu archivo PDF aquí</strong>
                                    </p>
                                    <p class="text-muted small">
                                        o haz clic en "Seleccionar archivo PDF" arriba
                                    </p>
                                    <div class="mt-2">
                                        <span class="badge badge-info">Solo PDF</span>
                                        <span class="badge badge-secondary">Máx. 5MB</span>
                                    </div>
                                </div>
                                <div id="dropZoneDisabled" style="display: none;">
                                    <i class="fas fa-lock fa-2x text-muted mb-3"></i>
                                    <p class="text-muted">
                                        <strong>Primero selecciona una fecha</strong>
                                    </p>
                                    <p class="text-muted small">
                                        El área de carga se habilitará cuando ingreses una fecha válida
                                    </p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Información del archivo seleccionado -->
                    <div id="archivoInfo" class="mt-3" style="display: none;">
                        <div class="alert alert-success">
                            <i class="fas fa-check-circle mr-2"></i>
                            <strong>Archivo seleccionado:</strong>
                            <span id="archivoNombre"></span>
                            <br>
                            <small>
                                <strong>Tamaño:</strong> <span id="archivoTamano"></span> |
                                <strong>Fecha:</strong> <span id="archivoFecha"></span>
                            </small>
                        </div>
                    </div>

                    <!-- Sección de Resultados OCR (Oculta por defecto) -->
                    <div id="resultadosOcrSection" class="mt-4" style="display: none;">
                        <hr class="my-4">
                        
                        <!-- Título de Sección -->
                        <div class="d-flex align-items-center mb-3">
                            <div class="flex-grow-1">
                                <h5 class="mb-0">
                                    <i class="fas fa-check-double text-success mr-2"></i>
                                    Datos Extraídos del PDF
                                </h5>
                                <small class="text-muted">Verifica y edita los datos antes de confirmar</small>
                            </div>
                            <button type="button" class="btn btn-sm btn-outline-secondary" onclick="ocultarResultadosOcr()">
                                <i class="fas fa-redo mr-1"></i> Cargar Otro PDF
                            </button>
                        </div>

                        <!-- Información General en Cards -->
                        <div class="row mb-3">
                            <div class="col-md-4">
                                <div class="card border-primary h-100">
                                    <div class="card-body p-3">
                                        <label class="mb-1 text-muted small">
                                            <i class="fas fa-building mr-1"></i>Proveedor
                                        </label>
                                        <input type="text" 
                                               id="ocr_proveedor_inline" 
                                               class="form-control form-control-sm font-weight-bold" 
                                               placeholder="Nombre del proveedor">
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="card border-info h-100">
                                    <div class="card-body p-3">
                                        <label class="mb-1 text-muted small">
                                            <i class="fas fa-hashtag mr-1"></i>Código de Factura
                                        </label>
                                        <input type="text" 
                                               id="ocr_codigo_inline" 
                                               class="form-control form-control-sm font-weight-bold" 
                                               placeholder="Código de factura">
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="card border-success h-100">
                                    <div class="card-body p-3">
                                        <label class="mb-1 text-muted small">
                                            <i class="fas fa-dollar-sign mr-1"></i>Total
                                        </label>
                                        <input type="number" 
                                               id="ocr_total_inline" 
                                               class="form-control form-control-sm font-weight-bold text-success" 
                                               placeholder="0.00" 
                                               step="0.01">
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Tabla de Productos en Grilla Moderna -->
                        <div class="card card-outline card-primary">
                            <div class="card-header">
                                <h3 class="card-title">
                                    <i class="fas fa-boxes mr-2"></i>Productos/Items Extraídos
                                </h3>
                                <div class="card-tools">
                                    <span class="badge badge-primary" id="contadorItems">0 items</span>
                                </div>
                            </div>
                            <div class="card-body p-0">
                                <div class="table-responsive" style="max-height: 400px; overflow-y: auto;">
                                    <table class="table table-hover table-striped mb-0" id="tablaProductosOcr">
                                        <thead class="thead-light sticky-top">
                                            <tr>
                                                <th style="width: 8%;" class="text-center">#</th>
                                                <th style="width: 12%;">Código</th>
                                                <th style="width: 28%;">Descripción</th>
                                                <th style="width: 12%;" class="text-center">Placa</th>
                                                <th style="width: 10%;" class="text-center">Cantidad</th>
                                                <th style="width: 15%;" class="text-right">V. Unitario</th>
                                                <th style="width: 15%;" class="text-right">V. Total</th>
                                            </tr>
                                        </thead>
                                        <tbody id="productosOcrBody">
                                            <!-- Los productos se cargarán aquí dinámicamente -->
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                            <div class="card-footer bg-light">
                                <div class="row align-items-center">
                                    <div class="col-md-6">
                                        <small class="text-muted">
                                            <i class="fas fa-info-circle mr-1"></i>
                                            Todos los campos son editables. Haz clic para modificar.
                                        </small>
                                    </div>
                                    <div class="col-md-6 text-right">
                                        <strong class="text-muted">Total General:</strong>
                                        <span class="badge badge-success badge-lg ml-2 p-2" id="totalGeneralBadge" style="font-size: 1.1rem;">
                                            $ 0.00
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <!-- Footer Normal (Cuando se está cargando el archivo) -->
                    <div id="footerCarga" class="w-100">
                        <div class="d-flex justify-content-between">
                            <button type="button" class="btn btn-secondary" data-dismiss="modal">
                                <i class="fas fa-times mr-1"></i>
                                Cancelar
                            </button>
                            <button type="button" id="guardarDocumento" class="btn btn-info" disabled>
                                <i class="fas fa-save mr-1"></i>
                                Aplicar OCR al PDF 
                            </button>
                        </div>
                    </div>

                    <!-- Footer OCR (Cuando se muestran los resultados) -->
                    <div id="footerOcr" class="w-100" style="display: none;">
                        <div class="d-flex justify-content-between align-items-center">
                            <button type="button" class="btn btn-secondary" onclick="ocultarResultadosOcr()">
                                <i class="fas fa-arrow-left mr-1"></i>
                                Volver
                            </button>
                            <div>
                                <button type="button" class="btn btn-outline-danger mr-2" data-dismiss="modal">
                                    <i class="fas fa-times mr-1"></i>
                                    Descartar
                                </button>
                                <button type="button" id="confirmarDatosOcr" class="btn btn-success">
                                    <i class="fas fa-check-double mr-1"></i>
                                    Confirmar y Aplicar Datos
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
                </div>
            </div>
            <!-- FIN Modal Izquierdo -->

            <!-- Modal Derecho: Vista Previa del PDF -->
            <div class="modal-dialog modal-right" role="document" id="pdfPreviewModalContainer" style="display: none;">
                <div class="modal-content">
                    <div class="modal-header bg-success">
                        <h5 class="modal-title text-white">
                            <i class="fas fa-file-pdf mr-2"></i>
                            Vista Previa del PDF
                        </h5>
                        <button type="button" class="btn btn-sm btn-light" onclick="togglePdfViewer()">
                            <i class="fas fa-compress-alt"></i>
                        </button>
                    </div>
                    <div class="modal-body p-0" style="background-color: #525659;">
                        <!-- Controles del PDF -->
                        <div class="pdf-controls bg-dark text-white p-2 d-flex justify-content-between align-items-center">
                            <div>
                                <button class="btn btn-sm btn-outline-light" onclick="zoomOut()" title="Alejar">
                                    <i class="fas fa-search-minus"></i>
                                </button>
                                <button class="btn btn-sm btn-outline-light" onclick="zoomIn()" title="Acercar">
                                    <i class="fas fa-search-plus"></i>
                                </button>
                                <button class="btn btn-sm btn-outline-light" onclick="resetZoom()" title="Tamaño original">
                                    <i class="fas fa-expand-arrows-alt"></i>
                                </button>
                            </div>
                            <div>
                                <span class="badge badge-info" id="pdfZoomLevel">100%</span>
                                <span class="badge badge-secondary ml-2" id="pdfFileName">Documento.pdf</span>
                            </div>
                            <div>
                                <button class="btn btn-sm btn-outline-light" onclick="rotatePdf(-90)" title="Rotar izquierda">
                                    <i class="fas fa-undo"></i>
                                </button>
                                <button class="btn btn-sm btn-outline-light" onclick="rotatePdf(90)" title="Rotar derecha">
                                    <i class="fas fa-redo"></i>
                                </button>
                            </div>
                        </div>

                        <!-- Visor del PDF -->
                        <div id="pdfViewerContainer" style="height: calc(90vh - 140px); overflow: auto; background-color: #525659;">
                            <iframe id="pdfViewer" 
                                    style="width: 100%; height: 100%; border: none; background-color: white;"
                                    frameborder="0">
                            </iframe>
                        </div>
                    </div>
                    <div class="modal-footer bg-light py-2">
                        <small class="text-muted">
                            <i class="fas fa-info-circle mr-1"></i>
                            Usa la rueda del mouse para hacer zoom o los controles superiores
                        </small>
                    </div>
                </div>
            </div>
            <!-- FIN Modal Derecho -->
        </div>
    </div>

    <!-- Modal de Verificación de Datos OCR -->
    <div class="modal fade" id="verificacionOcrModal" tabindex="-1" role="dialog" aria-labelledby="verificacionOcrModalLabel" aria-hidden="true" data-backdrop="static" data-keyboard="false">
        <div class="modal-dialog modal-xl" role="document">
            <div class="modal-content">
                <div class="modal-header bg-success">
                    <h5 class="modal-title text-white" id="verificacionOcrModalLabel">
                        <i class="fas fa-check-circle mr-2"></i>
                        Verificar Datos Extraídos del PDF
                    </h5>
                    <button type="button" class="close text-white" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="alert alert-info">
                        <i class="fas fa-info-circle mr-2"></i>
                        <strong>Por favor verifique los datos extraídos</strong> - Si los datos son correctos, haga clic en "Confirmar Datos" para cargarlos automáticamente en el formulario.
                    </div>

                    <!-- Datos del Encabezado -->
                    <div class="card card-outline card-primary mb-3">
                        <div class="card-header">
                            <h3 class="card-title"><i class="fas fa-file-invoice mr-2"></i>Información de la Factura</h3>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label><strong>Proveedor:</strong></label>
                                        <input type="text" id="ocr_proveedor" class="form-control" readonly>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label><strong>Código de Factura:</strong></label>
                                        <input type="text" id="ocr_codigo_factura" class="form-control" readonly>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label><strong>Total:</strong></label>
                                        <div class="input-group">
                                            <div class="input-group-prepend">
                                                <span class="input-group-text">$</span>
                                            </div>
                                            <input type="text" id="ocr_total" class="form-control" readonly>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Productos/Items Detectados -->
                    <div class="card card-outline card-success">
                        <div class="card-header">
                            <h3 class="card-title"><i class="fas fa-box mr-2"></i>Productos Detectados</h3>
                            <div class="card-tools">
                                <span class="badge badge-success" id="total_items_ocr">0 items</span>
                            </div>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive" style="max-height: 400px; overflow-y: auto;">
                                <table class="table table-hover table-striped mb-0">
                                    <thead class="bg-light" style="position: sticky; top: 0; z-index: 10;">
                                        <tr>
                                            <th style="width: 5%;">#</th>
                                            <th style="width: 15%;">Código</th>
                                            <th style="width: 40%;">Descripción</th>
                                            <th style="width: 10%;">Cantidad</th>
                                            <th style="width: 15%;">Valor Unit.</th>
                                            <th style="width: 15%;">Valor Total</th>
                                        </tr>
                                    </thead>
                                    <tbody id="ocr_items_tbody">
                                        <tr>
                                            <td colspan="6" class="text-center text-muted py-4">
                                                No se detectaron productos
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>

                    <!-- Texto Original (Colapsable) -->
                    <div class="card card-outline card-secondary mt-3">
                        <div class="card-header" data-toggle="collapse" data-target="#textoOriginalCollapse" style="cursor: pointer;">
                            <h3 class="card-title"><i class="fas fa-file-alt mr-2"></i>Texto Original Extraído</h3>
                            <div class="card-tools">
                                <button type="button" class="btn btn-tool">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                        </div>
                        <div id="textoOriginalCollapse" class="collapse">
                            <div class="card-body">
                                <pre id="ocr_texto_original" style="max-height: 300px; overflow-y: auto; white-space: pre-wrap; font-size: 12px;"></pre>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">
                        <i class="fas fa-times mr-1"></i>
                        Cancelar
                    </button>
                    <button type="button" id="confirmarDatosOcrLegacy" class="btn btn-success">
                        <i class="fas fa-check mr-1"></i>
                        Confirmar  y Aplicar Datos
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Plantilla para nuevo detalle (oculta) -->
    <template id="detalle-template">
        <tr class="detalle-row">
            <td>
                <select name="detalles[__INDEX__][cod_insumo]" class="form-control form-control-sm insumo-select" required>
                    <option value="">Seleccione insumo</option>
                    @foreach($insumos as $insumo)
                        <option value="{{ $insumo->codigo }}" data-valor="{{ $insumo->costo_unitario }}" data-tipo="{{ $insumo->tipo_insumo }}">
                            {{ $insumo->nombre }} ({{ $insumo->codigo }})
                        </option>
                    @endforeach
                </select>
            </td>
            <td>
                <select name="detalles[__INDEX__][placa_vehiculo]" class="form-control form-control-sm placa-vehiculo-select" required>
                    <option value="">Seleccione vehículo</option>
                    @foreach($vehiculos as $vehiculo)
                        <option value="{{ $vehiculo->placa }}">
                            {{ $vehiculo->placa }} - {{ $vehiculo->marca }}
                        </option>
                    @endforeach
                </select>
            </td>
            <td>
                <input type="text" name="detalles[__INDEX__][cantidad]" class="form-control form-control-sm cantidad-input" required placeholder="1.000" value="1.000">
            </td>
            <td>
                <input type="number" name="detalles[__INDEX__][valor_unit]" class="form-control form-control-sm valor-unit-input" required min="0" step="0.01" value="0.00">
            </td>
            <td>
                <input type="number" name="detalles[__INDEX__][subtotal]" class="form-control form-control-sm subtotal-input" required min="0" step="0.01" value="0.00">
            </td>
            <td>
                <input type="number" name="detalles[__INDEX__][iva]" class="form-control form-control-sm iva-input bg-light" readonly required min="0" step="0.01" value="0.00">
            </td>
            <td>
                <input type="number" name="detalles[__INDEX__][total_parcial]" class="form-control form-control-sm total-parcial-input bg-light font-weight-bold" style="font-size: 1.1em;" readonly required min="0" step="0.01" value="0.00">
            </td>
            <td class="text-center">
                <button type="button" class="btn btn-danger btn-sm eliminar-detalle">
                    <i class="fas fa-trash"></i>
                </button>
            </td>
        </tr>
    </template>

    @push('styles')
    <style>
        #agregarDetalle:hover {
            background-color: #1a6e2d !important;
            border-color: #186429 !important;
            box-shadow: 0 0 0 0.2rem rgba(33, 136, 56, 0.5);
        }
        
        .detalles-tabla-contenedor {
            max-height: 300px;
            overflow-y: auto;
            margin-bottom: 0;
        }
        
        .detalles-tabla-contenedor thead th {
            position: sticky;
            top: 0;
            background-color: #fff;
            z-index: 10;
            box-shadow: 0 1px 0 0 #dee2e6;
        }
        
        .total-parcial-input {
            font-size: 1.1em !important;
            font-weight: bold !important;
            min-width: 120px;
        }
        
        .bs-stepper-header {
            display: flex;
            align-items: center;
        }
        
        /* Estilos para el custom file input */
        .custom-file-label::after {
            content: "Buscar";
        }
        
        /* Ajuste para Select2 en detalles */
        .select2-container--bootstrap4.select2-container--focus .select2-selection {
            border-color: #80bdff;
            box-shadow: 0 0 0 0.2rem rgba(0,123,255,.25);
        }
        
        .table .select2-container--bootstrap4 .select2-selection {
            height: calc(1.5em + 0.5rem + 2px);
            padding: 0.25rem 0.5rem;
            font-size: 0.875rem;
            border-radius: 0.2rem;
        }
        
        .table .select2-container--bootstrap4 .select2-selection--single .select2-selection__rendered {
            line-height: 1.5;
            padding-left: 0;
        }

        /* Estilos para el modal de documentos */

        /* Estilos para el modal de documentos - DUAL VIEW */
        #documentosModal {
            z-index: 9999 !important;
            background-color: rgba(0, 0, 0, 0.7) !important;
        }

        #documentosModal.show {
            display: flex !important;
            align-items: center;
            justify-content: center;
        }

        /* Contenedor para ambos modales lado a lado */
        .dual-modal-container {
            display: flex;
            gap: 15px;
            width: 98%;
            max-width: 1900px;
            margin: 0 auto;
            padding: 10px;
            justify-content: center;
            align-items: flex-start;
        }

        /* Modal Izquierdo - Datos OCR */
        .modal-left {
            flex: 0 0 48%;
            max-width: 900px;
            margin: 0 !important;
            position: relative;
            z-index: 10000 !important;
        }

        .modal-left .modal-content {
            max-height: 90vh;
            overflow-y: auto;
            position: relative;
            z-index: 10001 !important;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
            border-radius: 8px;
        }

        /* Modal Derecho - Vista Previa PDF */
        .modal-right {
            flex: 0 0 48%;
            max-width: 900px;
            margin: 0 !important;
            position: relative;
            z-index: 10000 !important;
        }

        .modal-right .modal-content {
            max-height: 90vh;
            overflow: hidden;
            position: relative;
            z-index: 10001 !important;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
            border-radius: 8px;
        }

        /* Cuando solo hay un modal visible, expandirlo */
        .dual-modal-container.single-modal .modal-left {
            flex: 0 0 70%;
            max-width: 1200px;
        }

        /* Responsive: En pantallas pequeñas, apilar verticalmente */
        @media (max-width: 1400px) {
            .dual-modal-container {
                flex-direction: column;
                width: 95%;
            }
            
            .modal-left,
            .modal-right {
                flex: 1 1 100%;
                max-width: 100%;
            }
        }

        /* Estilos para la grilla de productos OCR */
        #tablaProductosOcr tbody tr {
            transition: background-color 0.2s ease;
        }

        #tablaProductosOcr tbody tr:hover {
            background-color: #e3f2fd !important;
        }

        #tablaProductosOcr input {
            border: 1px solid transparent;
            transition: all 0.2s ease;
        }

        #tablaProductosOcr input:focus {
            border-color: #007bff;
            box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25);
            background-color: #fff;
        }

        #tablaProductosOcr tbody td {
            vertical-align: middle;
            padding: 0.5rem;
        }

        /* Estilos especiales para campo de placa */
        .placa-ocr {
            background-color: #fff3cd !important;
            border: 1px solid #ffc107 !important;
            font-family: 'Courier New', monospace;
            text-transform: uppercase;
        }

        .placa-ocr:focus {
            background-color: #fff !important;
            border-color: #ff9800 !important;
            box-shadow: 0 0 0 0.2rem rgba(255, 152, 0, 0.25) !important;
        }

        .placa-ocr::placeholder {
            color: #856404;
            opacity: 0.6;
        }

        .sticky-top {
            position: sticky;
            top: 0;
            z-index: 10;
            background-color: #f8f9fa;
        }

        /* Animación de entrada para resultados OCR */
        #resultadosOcrSection {
            animation: fadeInUp 0.5s ease;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Estilo para cards de información */
        #resultadosOcrSection .card {
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        #resultadosOcrSection .card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        /* Badge del total general más grande */
        #totalGeneralBadge {
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% {
                transform: scale(1);
            }
            50% {
                transform: scale(1.05);
            }
        }

        /* Estilos para el visor PDF */
        .pdf-controls {
            position: sticky;
            top: 0;
            z-index: 100;
            border-bottom: 2px solid #495057;
        }

        .pdf-controls button {
            transition: all 0.2s ease;
        }

        .pdf-controls button:hover {
            background-color: rgba(255, 255, 255, 0.2);
            transform: scale(1.1);
        }

        #pdfViewerContainer {
            background: linear-gradient(45deg, #525659 25%, #3d3d3d 25%, #3d3d3d 50%, #525659 50%, #525659 75%, #3d3d3d 75%, #3d3d3d);
            background-size: 20px 20px;
        }

        #pdfViewer {
            transition: transform 0.3s ease;
        }

        /* Animación de entrada para el modal PDF */
        .modal-right {
            animation: slideInRight 0.4s ease;
        }

        @keyframes slideInRight {
            from {
                opacity: 0;
                transform: translateX(50px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        /* Asegurar que todos los elementos del modal sean interactivos */
        #documentosModal .modal-content * {
            pointer-events: auto !important;
        }

        /* Eliminar cualquier backdrop que pueda interferir */
        .modal-backdrop {
            display: none !important;
        }

        #dropZone {
            cursor: pointer;
            transition: all 0.3s ease;
        }

        #dropZone.drag-over {
            background-color: #e3f2fd !important;
            border-color: #2196f3 !important;
            border-width: 2px !important;
        }

        #dropZone.disabled {
            cursor: not-allowed;
            opacity: 0.6;
        }

        #dropZone:not(.disabled):hover {
            background-color: #e8f5e8;
            border-color: #28a745;
        }

        .custom-file-input:disabled + .custom-file-label {
            background-color: #e9ecef;
            opacity: 0.6;
            cursor: not-allowed;
        }

        .custom-file-input:disabled + .custom-file-label::after {
            background-color: #6c757d;
            color: #fff;
        }
    </style>
    @endpush

    @push('scripts')
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Inicializar tooltips
            $('[data-toggle="tooltip"]').tooltip();
            
            // Inicializar Select2 para el selector de placa principal
            $('#placa_principal').select2({
                theme: 'bootstrap4',
                placeholder: 'Seleccione o escriba una placa',
                allowClear: true,
                width: '100%'
            });
            
            // Script para mostrar nombre del archivo PDF
            $('#factura_pdf').on('change', function() {
                var fileName = $(this).val().split('\\').pop();
                $(this).next('.custom-file-label').html(fileName || 'Seleccionar archivo');
            });
            
            // Función para inicializar Select2 en un nuevo detalle
            function initializeSelect2ForRow(row) {
                $(row).find('select[name*="placa_vehiculo"]').select2({
                    theme: 'bootstrap4',
                    placeholder: 'Seleccione o escriba una placa',
                    allowClear: true,
                    width: '100%'
                });
                
                $(row).find('.insumo-select').select2({
                    theme: 'bootstrap4',
                    placeholder: 'Seleccione o escriba un insumo',
                    allowClear: true,
                    width: '100%'
                });
            }
            
            const proveedorSelect = document.getElementById('proveedor_name');
            const telefonoInput = document.getElementById('proveedor_tel');

            function formatCurrency(value, decimals = 2) {
                return new Intl.NumberFormat('es-CO', {
                    style: 'currency',
                    currency: 'COP',
                    minimumFractionDigits: decimals,
                    maximumFractionDigits: decimals
                }).format(value);
            }

            function cargarTelefonoProveedor() {
                const selectedOption = proveedorSelect.options[proveedorSelect.selectedIndex];
                telefonoInput.value = selectedOption && selectedOption.dataset.telefono ? selectedOption.dataset.telefono : '';
            }

            proveedorSelect.addEventListener('change', cargarTelefonoProveedor);
            cargarTelefonoProveedor(); // Cargar al inicio

            let detalleIndex = {{ old('detalles') ? count(old('detalles')) : 0 }};
            const detallesContainer = document.getElementById('detalles-container');
            const totalPagarInput = document.getElementById('total_pagar');
            const totalSubtotalDisplay = document.getElementById('total-subtotal-display');
            const totalIvaDisplay = document.getElementById('total-iva-display');
            const totalPagarDisplay = document.getElementById('total-pagar-display');
            const sinDetallesRow = document.getElementById('sin-detalles');
            const detalleTemplate = document.getElementById('detalle-template');
            const facturaForm = document.getElementById('facturaForm');
            const detallesErrorDiv = document.getElementById('detalles-error');

            function calcularTotales(skipRecalcValue = false) {
                let totalGeneral = 0;
                let subtotalGeneral = 0;
                let ivaGeneral = 0;
                
                detallesContainer.querySelectorAll('.detalle-row').forEach(row => {
                    // Usar parseFloat para mantener decimales precisos
                    const cantidad = parseFloat(row.querySelector('.cantidad-input').value.replace(',', '.')) || 0;
                    let valorUnit = parseFloat(row.querySelector('.valor-unit-input').value) || 0;
                    
                    // Obtener el tipo de insumo
                    const insumoSelect = row.querySelector('.insumo-select');
                    const selectedOption = insumoSelect.options[insumoSelect.selectedIndex];
                    const tipoInsumo = selectedOption ? selectedOption.getAttribute('data-tipo') : '';
                    
                    // Verificar si es LUBRICANTE o COMBUSTIBLE
                    const esExentoDeIva = tipoInsumo === 'LUBRICANTE' || tipoInsumo === 'COMBUSTIBLE';
                    
                    // Cálculo del subtotal y el IVA
                    let subtotal, iva;
                    
                    if (esExentoDeIva) {
                        // Para LUBRICANTE o COMBUSTIBLE, no se aplica IVA
                        subtotal = parseFloat((cantidad * valorUnit).toFixed(2));
                        iva = 0;
                    } else {
                        // Para otros tipos, aplicar la disminución del 19%
                        const valorSinIva = valorUnit * 0.81; // Disminuir el 19% del valor unitario
                        subtotal = parseFloat((cantidad * valorSinIva).toFixed(2));
                        iva = parseFloat(((valorUnit - valorSinIva) * cantidad).toFixed(2));
                    }
                    
                    // Recalcular el valor unitario para mantener coherencia
                    if (!skipRecalcValue && cantidad > 0) {
                        if (esExentoDeIva) {
                            // Para LUBRICANTE o COMBUSTIBLE, valorUnit = subtotal / cantidad
                            const nuevoValorUnit = parseFloat((subtotal / cantidad).toFixed(2));
                            
                            // Solo actualizar si hay diferencia significativa
                            if (Math.abs(valorUnit - nuevoValorUnit) > 0.01) {
                                row.querySelector('.valor-unit-input').value = nuevoValorUnit.toFixed(2);
                                // Recalcular todo con el nuevo valor unitario pero sin ajustar el valor unitario de nuevo
                                return calcularTotales(true);
                            }
                        } else {
                            // Para otros tipos, solo si hay una diferencia significativa en el cálculo
                            const valorTotalConIva = subtotal + iva;
                            const nuevoValorUnitTotal = parseFloat((valorTotalConIva / cantidad).toFixed(2));
                            
                            // Si hay diferencia significativa, actualizar
                            if (Math.abs(valorUnit - nuevoValorUnitTotal) > 0.01) {
                                row.querySelector('.valor-unit-input').value = nuevoValorUnitTotal.toFixed(2);
                                // Recalcular todo con el nuevo valor unitario pero sin ajustar el valor unitario de nuevo
                                return calcularTotales(true);
                            }
                        }
                    }
                    
                    // Actualizar el campo de IVA
                    row.querySelector('.iva-input').value = iva.toFixed(2);

                    const totalParcial = parseFloat((subtotal + iva).toFixed(2));

                    // Mostrar con 2 decimales en la interfaz para subtotales y totales
                    row.querySelector('.subtotal-input').value = subtotal.toFixed(2);
                    row.querySelector('.total-parcial-input').value = totalParcial.toFixed(2);

                    // Acumular con precisión decimal
                    subtotalGeneral = parseFloat((subtotalGeneral + subtotal).toFixed(2));
                    ivaGeneral = parseFloat((ivaGeneral + iva).toFixed(2));
                    totalGeneral = parseFloat((totalGeneral + totalParcial).toFixed(2));
                });
                
                // Mostrar con 2 decimales en la interfaz para el total
                totalPagarInput.value = totalGeneral.toFixed(2);
                totalSubtotalDisplay.textContent = formatCurrency(subtotalGeneral, 2);
                totalIvaDisplay.textContent = formatCurrency(ivaGeneral, 2);
                totalPagarDisplay.textContent = formatCurrency(totalGeneral, 2);

                // Actualizar contador de items
                const totalItems = detallesContainer.querySelectorAll('.detalle-row').length;
                document.getElementById('total_items').value = totalItems;

                // Ocultar/mostrar mensaje "sin detalles"
                sinDetallesRow.style.display = detallesContainer.querySelectorAll('.detalle-row').length === 0 ? 'table-row' : 'none';
                detallesErrorDiv.innerHTML = ''; // Limpiar error si recalculamos
            }

            function agregarListenersFila(row) {
                const insumoSelect = row.querySelector('.insumo-select');
                const valorUnitInput = row.querySelector('.valor-unit-input');
                const cantidadInput = row.querySelector('.cantidad-input');
                
                // Inicializar select2 para la placa en este detalle
                initializeSelect2ForRow(row);
                
                // Obtener el selector Select2 para la placa de este detalle
                const placaVehiculoSelect = $(row).find('select[name*="placa_vehiculo"]');

                // Cambiar el evento change para el select2 de insumos
                $(row).find('.insumo-select').on('change', function() {
                    const selectedOption = $(this).find('option:selected');
                    if(selectedOption.length > 0) {
                        valorUnitInput.value = selectedOption.data('valor') ? parseFloat(selectedOption.data('valor')).toFixed(2) : '0.00';
                        
                        // Verificar el tipo de insumo y mostrar información
                        const tipoInsumo = selectedOption.data('tipo');
                        if (tipoInsumo === 'LUBRICANTE' || tipoInsumo === 'COMBUSTIBLE') {
                            // Mostrar información sobre exención de IVA
                            if (!$(this).next('.tipo-insumo-info').length) {
                                $(this).after('<small class="tipo-insumo-info text-info d-block"><i class="fas fa-info-circle"></i> ' + tipoInsumo + ' - No se aplica IVA</small>');
                            } else {
                                $(this).next('.tipo-insumo-info').html('<i class="fas fa-info-circle"></i> ' + tipoInsumo + ' - No se aplica IVA');
                            }
                        } else {
                            // Remover información si existe
                            $(this).next('.tipo-insumo-info').remove();
                        }
                    } else {
                        valorUnitInput.value = '0.00';
                        $(this).next('.tipo-insumo-info').remove();
                    }
                    calcularTotales();
                });

                // Solo necesitamos escuchar el evento de input en el valor unitario
                // ya que el IVA se calculará automáticamente
                valorUnitInput.addEventListener('input', function() {
                    // Cuando se cambia el valor unitario manualmente, recalcular todo
                    calcularTotales();
                });
                
                // Hacer que el campo subtotal sea editable
                const subtotalInput = row.querySelector('.subtotal-input');
                subtotalInput.readOnly = false;
                subtotalInput.classList.remove('bg-light');
                
                // Añadir listener para el subtotal
                subtotalInput.addEventListener('input', function() {
                    // Cuando se cambia el subtotal manualmente, recalcular el valor unitario
                    const cantidad = parseFloat(cantidadInput.value.replace(',', '.')) || 0;
                    const subtotal = parseFloat(this.value) || 0;
                    
                    if (cantidad > 0) {
                        // Calcular el valor unitario en base al subtotal
                        const insumoSelect = row.querySelector('.insumo-select');
                        const selectedOption = insumoSelect.options[insumoSelect.selectedIndex];
                        const tipoInsumo = selectedOption ? selectedOption.getAttribute('data-tipo') : '';
                        const esExentoDeIva = tipoInsumo === 'LUBRICANTE' || tipoInsumo === 'COMBUSTIBLE';
                        
                        if (esExentoDeIva) {
                            // Para LUBRICANTE o COMBUSTIBLE, simplemente dividir
                            valorUnitInput.value = (subtotal / cantidad).toFixed(2);
                        } else {
                            // Para otros tipos, ajustar considerando el IVA
                            // El subtotal es el 81% del (valorUnit * cantidad)
                            // Por lo tanto, valorUnit = subtotal / (cantidad * 0.81)
                            valorUnitInput.value = (subtotal / (cantidad * 0.81)).toFixed(2);
                        }
                    }
                    
                    // Recalcular todo con el nuevo valor unitario
                    calcularTotales();
                });
                
                // Hacer el campo IVA de solo lectura ya que ahora se calcula automáticamente
                row.querySelector('.iva-input').readOnly = true;
                row.querySelector('.iva-input').classList.add('bg-light');
                
                // Agregar evento input para recalcular en tiempo real y manejar entradas decimales
                cantidadInput.addEventListener('input', function() {
                    let valor = this.value;
                    
                    // Reemplazar coma por punto (para permitir ambos separadores)
                    valor = valor.replace(',', '.');
                    
                    // Permitir solo un punto decimal
                    const puntos = valor.match(/\./g) || [];
                    if (puntos.length > 1) {
                        valor = valor.substring(0, valor.lastIndexOf('.'));
                    }
                    
                    // Actualizar el valor
                    this.value = valor;
                    calcularTotales();
                });
                
                // Formatear cantidad con 2 decimales cuando se pierde el foco
                cantidadInput.addEventListener('blur', function() {
                    const valor = this.value.replace(',', '.');
                    if (!isNaN(parseFloat(valor))) {
                        this.value = parseFloat(valor).toFixed(2);
                    } else {
                        this.value = '0.00';
                    }
                    calcularTotales();
                });

                row.querySelector('.eliminar-detalle').addEventListener('click', function() {
                    row.remove();
                    calcularTotales();
                });
                
                // Asignar la placa principal si está seleccionada
                const placaPrincipalValue = $('#placa_principal').val();
                if (placaPrincipalValue) {
                    placaVehiculoSelect.val(placaPrincipalValue).trigger('change');
                }
            }

            document.getElementById('agregarDetalle').addEventListener('click', function() {
                const template = detalleTemplate.content.cloneNode(true);
                const newRow = template.querySelector('.detalle-row');
                
                Array.from(newRow.querySelectorAll('[name*="__INDEX__"]')).forEach(input => {
                    input.name = input.name.replace('__INDEX__', detalleIndex);
                });
                
                detallesContainer.appendChild(newRow);
                agregarListenersFila(newRow);
                detalleIndex++;
                calcularTotales(); // Recalcular al agregar
            });

            // Agregar listeners a filas existentes (útil si se carga con old data)
            detallesContainer.querySelectorAll('.detalle-row').forEach(row => {
                agregarListenersFila(row);
            });

            // Evento para propagar la placa principal a todos los detalles (con select2)
            $('#placa_principal').on('change', function() {
                const placaPrincipal = $(this).val();
                detallesContainer.querySelectorAll('.detalle-row').forEach(row => {
                    $(row).find('select[name*="placa_vehiculo"]').val(placaPrincipal).trigger('change');
                });
            });

            facturaForm.addEventListener('submit', function(event) {
                if (detallesContainer.querySelectorAll('.detalle-row').length === 0) {
                    event.preventDefault(); // Prevenir envío
                    detallesErrorDiv.innerHTML = '<span>Debe agregar al menos un detalle a la factura.</span>';
                }
            });

            calcularTotales(); // Calcular totales iniciales al cargar la página

            // ===== FUNCIONALIDAD DEL MODAL DE DOCUMENTOS =====

            const documentoFecha = document.getElementById('documento_fecha');
            const documentoArchivo = document.getElementById('documento_archivo');
            const dropZone = document.getElementById('dropZone');
            const dropZoneContent = document.getElementById('dropZoneContent');
            const dropZoneDisabled = document.getElementById('dropZoneDisabled');
            const archivoInfo = document.getElementById('archivoInfo');
            const guardarDocumentoBtn = document.getElementById('guardarDocumento');

            // Función para habilitar/deshabilitar el campo de archivo
            function toggleArchivoField() {
                const fechaValida = documentoFecha.value && documentoFecha.value.trim() !== '';

                documentoArchivo.disabled = !fechaValida;

                if (fechaValida) {
                    dropZone.classList.remove('disabled');
                    dropZoneContent.style.display = 'block';
                    dropZoneDisabled.style.display = 'none';
                } else {
                    dropZone.classList.add('disabled');
                    dropZoneContent.style.display = 'none';
                    dropZoneDisabled.style.display = 'block';
                    // Limpiar archivo seleccionado si se deshabilita
                    documentoArchivo.value = '';
                    documentoArchivo.nextElementSibling.textContent = 'Seleccionar archivo PDF';
                    archivoInfo.style.display = 'none';
                    guardarDocumentoBtn.disabled = true;
                }
            }

            // Validación en tiempo real de la fecha
            documentoFecha.addEventListener('input', toggleArchivoField);
            documentoFecha.addEventListener('change', toggleArchivoField);

            // Función para manejar la selección de archivo
            function handleFileSelection(file) {
                if (!file) return;

                // Validar que sea PDF
                if (file.type !== 'application/pdf') {
                    alert('Por favor seleccione solo archivos PDF.');
                    return;
                }

                // Validar tamaño (5MB máximo)
                const maxSize = 5 * 1024 * 1024; // 5MB en bytes
                if (file.size > maxSize) {
                    alert('El archivo es demasiado grande. El tamaño máximo permitido es 5MB.');
                    return;
                }

                // Mostrar información del archivo
                document.getElementById('archivoNombre').textContent = file.name;
                document.getElementById('archivoTamano').textContent = formatFileSize(file.size);
                document.getElementById('archivoFecha').textContent = documentoFecha.value;
                archivoInfo.style.display = 'block';

                // Habilitar botón guardar
                guardarDocumentoBtn.disabled = false;

                // Actualizar label del input
                documentoArchivo.nextElementSibling.textContent = file.name;
            }

            // Función para formatear el tamaño del archivo
            function formatFileSize(bytes) {
                if (bytes === 0) return '0 Bytes';
                const k = 1024;
                const sizes = ['Bytes', 'KB', 'MB', 'GB'];
                const i = Math.floor(Math.log(bytes) / Math.log(k));
                return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i];
            }

            // Event listener para el input de archivo
            documentoArchivo.addEventListener('change', function() {
                if (this.files && this.files[0]) {
                    handleFileSelection(this.files[0]);
                }
            });

            // ===== FUNCIONALIDAD DRAG & DROP =====

            // Prevenir comportamiento por defecto del navegador
            ['dragenter', 'dragover', 'dragleave', 'drop'].forEach(eventName => {
                dropZone.addEventListener(eventName, preventDefaults, false);
                document.body.addEventListener(eventName, preventDefaults, false);
            });

            function preventDefaults(e) {
                e.preventDefault();
                e.stopPropagation();
            }

            // Resaltar zona de drop cuando se arrastra sobre ella
            ['dragenter', 'dragover'].forEach(eventName => {
                dropZone.addEventListener(eventName, highlight, false);
            });

            ['dragleave', 'drop'].forEach(eventName => {
                dropZone.addEventListener(eventName, unhighlight, false);
            });

            function highlight(e) {
                if (!dropZone.classList.contains('disabled')) {
                    dropZone.classList.add('drag-over');
                }
            }

            function unhighlight(e) {
                dropZone.classList.remove('drag-over');
            }

            // Manejar archivos soltados
            dropZone.addEventListener('drop', handleDrop, false);

            function handleDrop(e) {
                if (dropZone.classList.contains('disabled')) {
                    return;
                }

                const dt = e.dataTransfer;
                const files = dt.files;

                if (files.length > 0) {
                    const file = files[0];

                    // Asignar el archivo al input
                    const dataTransfer = new DataTransfer();
                    dataTransfer.items.add(file);
                    documentoArchivo.files = dataTransfer.files;

                    // Manejar la selección
                    handleFileSelection(file);
                }
            }

            // Click en la zona de drop para abrir selector de archivos
            dropZone.addEventListener('click', function() {
                if (!dropZone.classList.contains('disabled')) {
                    documentoArchivo.click();
                }
            });

            // Botón guardar documento - Procesar con OCR
            guardarDocumentoBtn.addEventListener('click', function(e) {
                e.preventDefault(); // Prevenir cualquier comportamiento por defecto
                e.stopPropagation(); // Detener propagación del evento
                
                const archivo = documentoArchivo.files[0];
                const fecha = documentoFecha.value;

                if (!archivo || !fecha) {
                    alert('Por favor seleccione un archivo y una fecha válida.');
                    return;
                }

                // Mostrar indicador de carga
                guardarDocumentoBtn.disabled = true;
                guardarDocumentoBtn.innerHTML = '<i class="fas fa-spinner fa-spin mr-1"></i> Procesando con OCR...';

                // Crear FormData para enviar archivo
                const formData = new FormData();
                formData.append('archivo', archivo);
                formData.append('fecha', fecha);
                formData.append('_token', '{{ csrf_token() }}');

                console.log('Enviando solicitud OCR...');
                console.log('Archivo:', archivo.name);
                console.log('Fecha:', fecha);

                // Enviar archivo para procesamiento OCR
                fetch('{{ route("admin.ocr.procesar-factura") }}', {
                    method: 'POST',
                    body: formData,
                    headers: {
                        'X-Requested-With': 'XMLHttpRequest',
                        'X-CSRF-TOKEN': '{{ csrf_token() }}'
                    }
                })
                .then(response => {
                    console.log('Response status:', response.status);
                    console.log('Response headers:', response.headers);
                    
                    // Intentar leer la respuesta como JSON incluso si hay error
                    return response.json().then(data => ({
                        status: response.status,
                        ok: response.ok,
                        data: data
                    }));
                })
                .then(result => {
                    console.log('Data received:', result.data);
                    
                    if (result.ok && result.data.success) {
                        // NO cerrar el modal, mostrar resultados inline
                        mostrarResultadosOcrInline(result.data.datos);
                    } else {
                        // Manejar diferentes tipos de errores
                        const errorMessage = result.data.message || 'Error desconocido al procesar la factura';
                        
                        if (errorMessage.includes('OCR no configurado')) {
                            mostrarModalConfiguracionOCR();
                        } else if (errorMessage.includes('cURL')) {
                            alert('Error de conexión con el servicio OCR:\n\n' + errorMessage + 
                                  '\n\nPosibles causas:\n' +
                                  '1. Problemas de red o firewall\n' +
                                  '2. API Key inválida\n' +
                                  '3. Archivo PDF demasiado grande o corrupto');
                        } else {
                            alert('Error al procesar la factura:\n\n' + errorMessage);
                        }
                    }
                })
                .catch(error => {
                    console.error('Error completo:', error);
                    console.error('Error message:', error.message);
                    
                    // Detectar si es un error de conexión con el servidor
                    if (error.message === 'Failed to fetch' || error.message.includes('NetworkError')) {
                        alert('⚠️ ERROR: No se puede conectar con el servidor Laravel\n\n' +
                              'El servidor se ha detenido o no está respondiendo.\n\n' +
                              'Soluciones:\n' +
                              '1. Verifica que el servidor Laravel esté corriendo\n' +
                              '   Ejecuta: php artisan serve\n' +
                              '2. Revisa los logs del servidor Laravel\n' +
                              '3. El procesamiento OCR puede estar sobrecargando el servidor\n' +
                              '4. Verifica el archivo php.ini:\n' +
                              '   - max_execution_time (recomendado: 300)\n' +
                              '   - memory_limit (recomendado: 512M o más)\n' +
                              '   - upload_max_filesize (recomendado: 20M)\n\n' +
                              'Después de reiniciar el servidor, intenta de nuevo.');
                    } else {
                        alert('Error al procesar la factura:\n\n' + error.message + 
                              '\n\nPor favor:\n' +
                              '1. Verifica que el archivo PDF sea válido\n' +
                              '2. Verifica tu conexión a internet\n' +
                              '3. Revisa la consola del navegador (F12) para más detalles');
                    }
                })
                .finally(() => {
                    // Restaurar botón
                    guardarDocumentoBtn.disabled = false;
                    guardarDocumentoBtn.innerHTML = '<i class="fas fa-save mr-1"></i> Guardar Documento';
                });
            });

            // Variable global para almacenar datos OCR temporalmente
            let datosOcrTemp = null;

            // ===== FUNCIONES PARA MOSTRAR RESULTADOS OCR INLINE =====

            // Variables globales para el PDF
            let pdfZoom = 100;
            let pdfRotation = 0;
            let currentPdfUrl = null;

            /**
             * Mostrar resultados OCR en el mismo modal con grilla editable
             */
            function mostrarResultadosOcrInline(datos) {
                console.log('Mostrando resultados OCR inline:', datos);
                
                // Guardar datos temporalmente
                datosOcrTemp = datos;

                // Ocultar sección de carga de archivo
                document.getElementById('archivoInfo').style.display = 'none';
                document.getElementById('dropZone').style.display = 'none';
                document.querySelector('.row').style.display = 'none'; // Fecha y archivo

                // Mostrar sección de resultados
                document.getElementById('resultadosOcrSection').style.display = 'block';

                // Cambiar footers
                document.getElementById('footerCarga').style.display = 'none';
                document.getElementById('footerOcr').style.display = 'block';

                // Mostrar visor PDF si hay archivo cargado
                mostrarVisorPdf();

                // Llenar datos generales
                document.getElementById('ocr_proveedor_inline').value = datos.proveedor || '';
                document.getElementById('ocr_codigo_inline').value = datos.numero_factura || '';
                document.getElementById('ocr_total_inline').value = datos.total || 0;

                // Llenar tabla de productos
                const tbody = document.getElementById('productosOcrBody');
                tbody.innerHTML = '';

                if (datos.items && datos.items.length > 0) {
                    // Si hay una placa en el nivel superior y los items no tienen placa, asignarla
                    let placaGeneral = datos.placa_vehiculo || datos.placa || '';
                    
                    // Normalizar la placa general
                    if (placaGeneral) {
                        placaGeneral = normalizarPlaca(placaGeneral);
                    }
                    
                    datos.items.forEach((item, index) => {
                        // Si el item no tiene placa, usar la placa general
                        if (!item.placa && placaGeneral) {
                            item.placa = placaGeneral;
                        } else if (item.placa) {
                            // Normalizar placa del item
                            item.placa = normalizarPlaca(item.placa);
                        }
                        
                        const row = crearFilaProductoOcr(item, index + 1);
                        tbody.appendChild(row);
                    });

                    // Actualizar contador
                    document.getElementById('contadorItems').textContent = `${datos.items.length} items`;
                } else {
                    tbody.innerHTML = `
                        <tr>
                            <td colspan="6" class="text-center text-muted py-4">
                                <i class="fas fa-info-circle fa-2x mb-2"></i>
                                <br>No se encontraron productos en la factura
                            </td>
                        </tr>
                    `;
                    document.getElementById('contadorItems').textContent = '0 items';
                }

                // Actualizar total general
                actualizarTotalGeneral();

                // Scroll al inicio del modal
                document.querySelector('#documentosModal .modal-content').scrollTop = 0;
            }

            /**
             * Normalizar placa: remover espacios, mayúsculas, primeros 3 caracteres como LETRAS
             */
            function normalizarPlaca(placa) {
                if (!placa) return '';
                
                // Remover espacios y convertir a mayúsculas
                placa = placa.replace(/\s/g, '').toUpperCase();
                
                // Si tiene al menos 6 caracteres
                if (placa.length >= 6) {
                    // Los 3 primeros caracteres deben ser LETRAS (convertir números comunes)
                    const primerosTres = placa.substring(0, 3)
                        .replace(/0/g, 'O')  // 0 → O
                        .replace(/1/g, 'I')  // 1 → I
                        .replace(/5/g, 'S'); // 5 → S
                    
                    const resto = placa.substring(3);
                    placa = primerosTres + resto;
                }
                
                return placa;
            }

            /**
             * Crear fila de producto editable en la grilla OCR
             */
            function crearFilaProductoOcr(item, numero) {
                const tr = document.createElement('tr');
                tr.className = 'producto-ocr-row';
                
                // Normalizar placa (sin espacio, primeros 3 caracteres como letras)
                const placaNormalizada = normalizarPlaca(item.placa);
                
                tr.innerHTML = `
                    <td class="text-center font-weight-bold">${numero}</td>
                    <td>
                        <input type="text" 
                               class="form-control form-control-sm codigo-ocr" 
                               value="${item.codigo || ''}" 
                               placeholder="Código">
                    </td>
                    <td>
                        <input type="text" 
                               class="form-control form-control-sm descripcion-ocr" 
                               value="${item.descripcion || ''}" 
                               placeholder="Descripción" 
                               required>
                    </td>
                    <td>
                        <input type="text" 
                               class="form-control form-control-sm text-center text-uppercase placa-ocr" 
                               value="${placaNormalizada}" 
                               placeholder="ABC123" 
                               maxlength="6" 
                               pattern="[A-Z]{3}[A-Z0-9]{3}"
                               title="Formato: 3 LETRAS + 3 números/letras (ej: ABC123)"
                               style="font-weight: 600; letter-spacing: 1px;">
                    </td>
                    <td>
                        <input type="number" 
                               class="form-control form-control-sm text-center cantidad-ocr" 
                               value="${item.cantidad || 1}" 
                               min="0.001" 
                               step="0.001" 
                               required>
                    </td>
                    <td>
                        <input type="number" 
                               class="form-control form-control-sm text-right valor-unitario-ocr" 
                               value="${item.valor_unitario || 0}" 
                               min="0" 
                               step="0.01" 
                               required>
                    </td>
                    <td>
                        <input type="number" 
                               class="form-control form-control-sm text-right font-weight-bold valor-total-ocr" 
                               value="${item.valor_total || 0}" 
                               min="0" 
                               step="0.01" 
                               readonly 
                               style="background-color: #e9ecef;">
                    </td>
                `;

                // Agregar eventos para recalcular
                const cantidadInput = tr.querySelector('.cantidad-ocr');
                const valorUnitarioInput = tr.querySelector('.valor-unitario-ocr');
                const valorTotalInput = tr.querySelector('.valor-total-ocr');
                const placaInput = tr.querySelector('.placa-ocr');

                cantidadInput.addEventListener('input', () => {
                    const cantidad = parseFloat(cantidadInput.value) || 0;
                    const valorUnitario = parseFloat(valorUnitarioInput.value) || 0;
                    valorTotalInput.value = (cantidad * valorUnitario).toFixed(2);
                    actualizarTotalGeneral();
                });

                valorUnitarioInput.addEventListener('input', () => {
                    const cantidad = parseFloat(cantidadInput.value) || 0;
                    const valorUnitario = parseFloat(valorUnitarioInput.value) || 0;
                    valorTotalInput.value = (cantidad * valorUnitario).toFixed(2);
                    actualizarTotalGeneral();
                });

                // Normalizar placa automáticamente mientras el usuario escribe
                placaInput.addEventListener('input', (e) => {
                    let valor = e.target.value;
                    // Normalizar: remover espacios, mayúsculas, primeros 3 como letras
                    e.target.value = normalizarPlaca(valor);
                });

                return tr;
            }

            /**
             * Actualizar total general en la grilla OCR
             */
            function actualizarTotalGeneral() {
                const valoresTotal = document.querySelectorAll('.valor-total-ocr');
                let total = 0;

                valoresTotal.forEach(input => {
                    total += parseFloat(input.value) || 0;
                });

                document.getElementById('totalGeneralBadge').textContent = `$ ${total.toLocaleString('es-CO', {minimumFractionDigits: 2, maximumFractionDigits: 2})}`;
                document.getElementById('ocr_total_inline').value = total.toFixed(2);
            }

            /**
             * Ocultar resultados OCR y volver a vista de carga
             */
            function ocultarResultadosOcr() {
                // Ocultar sección de resultados
                document.getElementById('resultadosOcrSection').style.display = 'none';

                // Ocultar visor PDF
                document.getElementById('pdfPreviewModalContainer').style.display = 'none';
                document.querySelector('.dual-modal-container').classList.add('single-modal');

                // Mostrar sección de carga
                document.querySelector('.row').style.display = 'flex';
                document.getElementById('dropZone').style.display = 'block';

                // Cambiar footers
                document.getElementById('footerCarga').style.display = 'block';
                document.getElementById('footerOcr').style.display = 'none';

                // Limpiar datos
                datosOcrTemp = null;
                document.getElementById('productosOcrBody').innerHTML = '';
                
                // Scroll al inicio
                document.querySelector('#documentosModal .modal-content').scrollTop = 0;
            }

            /**
             * Mostrar visor PDF con el archivo cargado
             */
            function mostrarVisorPdf() {
                const archivoInput = document.getElementById('documento_archivo');
                const pdfContainer = document.getElementById('pdfPreviewModalContainer');
                const pdfViewer = document.getElementById('pdfViewer');
                const pdfFileName = document.getElementById('pdfFileName');

                if (archivoInput.files && archivoInput.files[0]) {
                    const file = archivoInput.files[0];
                    
                    // Mostrar nombre del archivo
                    pdfFileName.textContent = file.name;

                    // Crear URL del archivo
                    if (currentPdfUrl) {
                        URL.revokeObjectURL(currentPdfUrl);
                    }
                    currentPdfUrl = URL.createObjectURL(file);

                    // Cargar PDF en iframe directamente
                    pdfViewer.src = currentPdfUrl;

                    // Mostrar contenedor del PDF
                    pdfContainer.style.display = 'block';
                    document.querySelector('.dual-modal-container').classList.remove('single-modal');
                }
            }

            /**
             * Ocultar/Mostrar visor PDF (toggle)
             */
            function togglePdfViewer() {
                const pdfContainer = document.getElementById('pdfPreviewModalContainer');
                const dualContainer = document.querySelector('.dual-modal-container');
                
                if (pdfContainer.style.display === 'none') {
                    pdfContainer.style.display = 'block';
                    dualContainer.classList.remove('single-modal');
                } else {
                    pdfContainer.style.display = 'none';
                    dualContainer.classList.add('single-modal');
                }
            }

            /**
             * Zoom In del PDF
             */
            function zoomIn() {
                pdfZoom += 10;
                if (pdfZoom > 200) pdfZoom = 200;
                aplicarZoom();
            }

            /**
             * Zoom Out del PDF
             */
            function zoomOut() {
                pdfZoom -= 10;
                if (pdfZoom < 50) pdfZoom = 50;
                aplicarZoom();
            }

            /**
             * Resetear Zoom del PDF
             */
            function resetZoom() {
                pdfZoom = 100;
                pdfRotation = 0;
                aplicarZoom();
            }

            /**
             * Aplicar zoom al PDF
             */
            function aplicarZoom() {
                const pdfViewer = document.getElementById('pdfViewer');
                const zoomLevel = document.getElementById('pdfZoomLevel');
                
                pdfViewer.style.transform = `scale(${pdfZoom / 100}) rotate(${pdfRotation}deg)`;
                pdfViewer.style.transformOrigin = 'top center';
                zoomLevel.textContent = pdfZoom + '%';
            }

            /**
             * Rotar PDF
             */
            function rotatePdf(degrees) {
                pdfRotation += degrees;
                aplicarZoom();
            }

            /**
             * Confirmar datos OCR y validar/almacenar en la base de datos
             */
            document.getElementById('confirmarDatosOcr').addEventListener('click', function() {
                // Recopilar datos editados de la grilla
                const proveedor = document.getElementById('ocr_proveedor_inline').value.trim();
                const codigoFactura = document.getElementById('ocr_codigo_inline').value.trim();
                const total = parseFloat(document.getElementById('ocr_total_inline').value) || 0;
                const fechaDocumento = document.getElementById('documento_fecha').value;

                // Validar campos requeridos
                if (!proveedor || !codigoFactura || !fechaDocumento) {
                    Swal.fire({
                        icon: 'warning',
                        title: 'Datos Incompletos',
                        html: 'Por favor complete todos los campos requeridos:<br>' +
                              '<ul class="text-left">' +
                              (!proveedor ? '<li>Proveedor</li>' : '') +
                              (!codigoFactura ? '<li>Código de Factura</li>' : '') +
                              (!fechaDocumento ? '<li>Fecha del Documento</li>' : '') +
                              '</ul>',
                        confirmButtonText: 'Entendido'
                    });
                    return;
                }

                // Recopilar productos
                const filas = document.querySelectorAll('.producto-ocr-row');
                const productos = [];

                filas.forEach(fila => {
                    const codigoInput = fila.querySelector('.codigo-ocr');
                    const descripcionInput = fila.querySelector('.descripcion-ocr');
                    const placaInput = fila.querySelector('.placa-ocr');
                    const cantidadInput = fila.querySelector('.cantidad-ocr');
                    const valorUnitarioInput = fila.querySelector('.valor-unitario-ocr');
                    const valorTotalInput = fila.querySelector('.valor-total-ocr');

                    // Validar que los elementos existan antes de acceder a sus valores
                    if (!codigoInput || !descripcionInput || !placaInput || !cantidadInput || !valorUnitarioInput || !valorTotalInput) {
                        console.error('Error: No se encontraron todos los inputs en la fila', fila);
                        return;
                    }

                    const codigo = codigoInput.value.trim();
                    const descripcion = descripcionInput.value.trim();
                    const placa = normalizarPlaca(placaInput.value.trim()); // Normalizar placa (sin espacio, primeros 3 como letras)
                    const cantidad = parseFloat(cantidadInput.value) || 0;
                    const valorUnitario = parseFloat(valorUnitarioInput.value) || 0;
                    const valorTotal = parseFloat(valorTotalInput.value) || 0;

                    if (codigo && descripcion && placa) {
                        productos.push({
                            codigo: codigo,
                            descripcion: descripcion,
                            placa: placa, // Placa normalizada: sin espacio, primeros 3 como letras
                            cantidad: cantidad,
                            valor_unitario: valorUnitario,
                            valor_total: valorTotal
                        });
                    }
                });

                if (productos.length === 0) {
                    Swal.fire({
                        icon: 'warning',
                        title: 'Sin Productos',
                        text: 'No hay productos válidos para procesar. Debe haber al menos un producto con código, descripción y placa.',
                        confirmButtonText: 'Entendido'
                    });
                    return;
                }

                console.log('Productos recopilados:', productos);
                console.log('Total de productos:', productos.length);

                // Obtener URL del PDF (si está disponible)
                const archivo = document.getElementById('documento_archivo').files[0];
                let pdfUrl = '';
                
                if (datosOcrTemp && datosOcrTemp.pdf_url) {
                    pdfUrl = datosOcrTemp.pdf_url;
                } else if (archivo) {
                    // Si hay archivo, indicar que se subirá después
                    pdfUrl = 'temp/' + archivo.name;
                }

                // Preparar datos para enviar
                const datosParaEnviar = {
                    codigo_factura: codigoFactura,
                    proveedor: proveedor,
                    fecha_documento: fechaDocumento,
                    total: total,
                    pdf_url: pdfUrl,
                    items: productos,
                    _token: '{{ csrf_token() }}'
                };

                console.log('Enviando datos para validación y almacenamiento:', datosParaEnviar);
                console.log('Estructura del primer item:', productos[0]);

                // Deshabilitar botón y mostrar loading
                const btnConfirmar = this;
                const textoOriginal = btnConfirmar.innerHTML;
                btnConfirmar.disabled = true;
                btnConfirmar.innerHTML = '<i class="fas fa-spinner fa-spin mr-1"></i> Validando y Almacenando...';

                // Enviar datos al servidor
                fetch('{{ route("admin.facturas.validar-almacenar-ocr") }}', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'X-CSRF-TOKEN': '{{ csrf_token() }}',
                        'X-Requested-With': 'XMLHttpRequest'
                    },
                    body: JSON.stringify(datosParaEnviar)
                })
                .then(response => response.json())
                .then(data => {
                    console.log('Respuesta del servidor:', data);
                    
                    // Mostrar errores detallados en consola si existen
                    if (data.errores) {
                        console.log('===== ERRORES DETALLADOS =====');
                        console.log('Total de errores:', data.errores.length);
                        data.errores.forEach((error, index) => {
                            console.log(`Error ${index + 1}:`, error);
                        });
                        console.log('==============================');
                    }

                    if (data.success) {
                        // Cerrar modal
                        $('#documentosModal').modal('hide');

                        // Mostrar mensaje de éxito
                        Swal.fire({
                            icon: 'success',
                            title: '¡Factura Almacenada Exitosamente!',
                            html: `<div class="text-left">
                                <p><strong>Código de Factura:</strong> ${data.codigo_factura}</p>
                                <p><strong>Proveedor:</strong> ${proveedor}</p>
                                <p><strong>Total Productos:</strong> ${data.total_detalles}</p>
                                <p><strong>Total Factura:</strong> $ ${total.toLocaleString('es-CO', {minimumFractionDigits: 2})}</p>
                                <hr>
                                <p class="text-success"><i class="fas fa-check-circle mr-2"></i>Todos los datos han sido almacenados correctamente en la base de datos.</p>
                            </div>`,
                            confirmButtonText: 'Ver Factura',
                            confirmButtonColor: '#28a745',
                            showCancelButton: true,
                            cancelButtonText: 'Crear Otra'
                        }).then((result) => {
                            if (result.isConfirmed) {
                                // Redirigir a la vista de la factura
                                window.location.href = '{{ route("admin.facturas.index") }}/' + data.factura_id;
                            } else {
                                // Recargar la página para crear otra factura
                                window.location.reload();
                            }
                        });
                    } else {
                        // Hay errores de validación
                        mostrarErroresValidacion(data.errores);
                    }
                })
                .catch(error => {
                    console.error('Error al procesar la solicitud:', error);
                    Swal.fire({
                        icon: 'error',
                        title: 'Error al Procesar',
                        text: 'Ocurrió un error al procesar la factura: ' + error.message,
                        confirmButtonText: 'Entendido'
                    });
                })
                .finally(() => {
                    // Restaurar botón
                    btnConfirmar.disabled = false;
                    btnConfirmar.innerHTML = textoOriginal;
                });
            });

            /**
             * Mostrar errores de validación de forma interactiva
             */
            function mostrarErroresValidacion(errores) {
                if (!errores || errores.length === 0) return;

                // Agrupar errores por tipo
                const erroresInsumos = errores.filter(e => e.tipo === 'insumo');
                const erroresVehiculos = errores.filter(e => e.tipo === 'vehiculo');
                const erroresValidacion = errores.filter(e => e.tipo === 'validacion');
                const erroresOtros = errores.filter(e => !['insumo', 'vehiculo', 'validacion'].includes(e.tipo));

                let htmlErrores = '<div class="text-left">';

                // Errores de validación de Laravel
                if (erroresValidacion.length > 0) {
                    htmlErrores += '<div class="mb-3">';
                    htmlErrores += '<h6 class="text-danger"><i class="fas fa-exclamation-circle mr-2"></i>Errores de Validación:</h6>';
                    htmlErrores += '<ul class="mb-2">';
                    erroresValidacion.forEach(error => {
                        const campoFormateado = error.campo ? error.campo.replace(/_/g, ' ').replace(/\./g, ' > ') : 'campo';
                        htmlErrores += `<li><strong>${campoFormateado}:</strong> ${error.mensaje}</li>`;
                    });
                    htmlErrores += '</ul>';
                    htmlErrores += '</div>';
                }

                // Errores de insumos
                if (erroresInsumos.length > 0) {
                    htmlErrores += '<div class="mb-3">';
                    htmlErrores += '<h6 class="text-danger"><i class="fas fa-exclamation-triangle mr-2"></i>Insumos No Encontrados:</h6>';
                    htmlErrores += '<ul class="mb-2">';
                    erroresInsumos.forEach(error => {
                        htmlErrores += `<li><strong>Item #${error.item}:</strong> Código "${error.codigo}" no existe en el sistema.</li>`;
                    });
                    htmlErrores += '</ul>';
                    htmlErrores += '<small class="text-muted">Por favor, verifique los códigos de insumos o créelos en el sistema antes de continuar.</small>';
                    htmlErrores += '</div>';
                }

                // Errores de vehículos
                if (erroresVehiculos.length > 0) {
                    htmlErrores += '<div class="mb-3">';
                    htmlErrores += '<h6 class="text-warning"><i class="fas fa-car mr-2"></i>Vehículos No Encontrados:</h6>';
                    htmlErrores += '<ul class="mb-2">';
                    erroresVehiculos.forEach(error => {
                        htmlErrores += `<li><strong>Item #${error.item}:</strong> ${error.mensaje}`;
                        
                        // Mostrar sugerencias si existen
                        if (error.sugerencias && error.sugerencias.length > 0) {
                            htmlErrores += '<br><small class="text-info">Sugerencias: ';
                            error.sugerencias.forEach((sugerencia, idx) => {
                                htmlErrores += `<strong>${sugerencia}</strong>`;
                                if (idx < error.sugerencias.length - 1) htmlErrores += ', ';
                            });
                            htmlErrores += '</small>';
                        }
                        
                        htmlErrores += '</li>';
                    });
                    htmlErrores += '</ul>';
                    htmlErrores += '<small class="text-muted">Por favor, verifique las placas de los vehículos o regístrelos en el sistema antes de continuar.</small>';
                    htmlErrores += '</div>';
                }

                // Otros errores
                if (erroresOtros.length > 0) {
                    htmlErrores += '<div class="mb-3">';
                    htmlErrores += '<h6 class="text-info"><i class="fas fa-info-circle mr-2"></i>Otros Errores:</h6>';
                    htmlErrores += '<ul>';
                    erroresOtros.forEach(error => {
                        htmlErrores += `<li>${error.mensaje}</li>`;
                    });
                    htmlErrores += '</ul>';
                    htmlErrores += '</div>';
                }

                htmlErrores += '</div>';

                Swal.fire({
                    icon: 'error',
                    title: 'Errores de Validación',
                    html: htmlErrores,
                    width: '600px',
                    confirmButtonText: 'Corregir Datos',
                    confirmButtonColor: '#d33'
                });
            }

            // ===== FIN FUNCIONES INLINE OCR =====

            // Función para mostrar modal de verificación de datos OCR (LEGACY - mantener por compatibilidad)
            function mostrarModalVerificacion(datos) {
                // Guardar datos temporalmente
                datosOcrTemp = datos;
                console.log('Datos extraídos por OCR:', datos);

                // Llenar campos del modal
                document.getElementById('ocr_proveedor').value = datos.proveedor || 'No detectado';
                document.getElementById('ocr_codigo_factura').value = datos.numero_factura || 'No detectado';
                document.getElementById('ocr_total').value = datos.total ? formatNumber(datos.total) : 'No detectado';
                document.getElementById('ocr_texto_original').textContent = datos.texto_original || '';

                // Llenar tabla de items
                const tbody = document.getElementById('ocr_items_tbody');
                tbody.innerHTML = '';

                if (datos.items && datos.items.length > 0) {
                    datos.items.forEach((item, index) => {
                        const row = document.createElement('tr');
                        row.innerHTML = `
                            <td class="text-center">${index + 1}</td>
                            <td><strong>${item.codigo || 'N/A'}</strong></td>
                            <td>${item.descripcion || 'Sin descripción'}</td>
                            <td class="text-center">${formatNumber(item.cantidad || 0)}</td>
                            <td class="text-right">$${formatNumber(item.valor_unitario || 0)}</td>
                            <td class="text-right"><strong>$${formatNumber(item.valor_total || 0)}</strong></td>
                        `;
                        tbody.appendChild(row);
                    });

                    // Actualizar contador de items
                    document.getElementById('total_items_ocr').textContent = datos.items.length + ' items';
                } else {
                    tbody.innerHTML = `
                        <tr>
                            <td colspan="6" class="text-center text-muted py-4">
                                No se detectaron productos en el PDF
                            </td>
                        </tr>
                    `;
                    document.getElementById('total_items_ocr').textContent = '0 items';
                }

                // Mostrar el modal
                $('#verificacionOcrModal').modal('show');
            }

            // Función auxiliar para formatear números
            function formatNumber(number) {
                if (!number && number !== 0) return '0.00';
                return parseFloat(number).toLocaleString('es-CO', {
                    minimumFractionDigits: 2,
                    maximumFractionDigits: 2
                });
            }

            // Evento del botón confirmar datos OCR (Legacy - Modal antiguo)
            $('#confirmarDatosOcrLegacy').on('click', function() {
                if (!datosOcrTemp) return;

                // Llenar campos del formulario
                llenarCamposFormulario(datosOcrTemp);

                // Cerrar modal de verificación
                $('#verificacionOcrModal').modal('hide');

                // Mostrar mensaje de éxito
                Swal.fire({
                    icon: 'success',
                    title: '¡Datos Cargados!',
                    html: `
                        <p>Los datos de la factura han sido cargados exitosamente.</p>
                        <div class="text-left mt-3">
                            <strong>Resumen:</strong>
                            <ul class="list-unstyled mt-2">
                                <li>✓ Código de factura: ${datosOcrTemp.numero_factura || 'N/A'}</li>
                                <li>✓ Proveedor: ${datosOcrTemp.proveedor || 'N/A'}</li>
                                <li>✓ Total: $${formatNumber(datosOcrTemp.total)}</li>
                                <li>✓ Productos: ${datosOcrTemp.items ? datosOcrTemp.items.length : 0} items</li>
                            </ul>
                        </div>
                    `,
                    confirmButtonText: 'Continuar',
                    confirmButtonColor: '#28a745'
                });

                // Limpiar datos temporales
                datosOcrTemp = null;
            });

            // Función para llenar campos del formulario con datos OCR
            function llenarCamposFormulario(datos) {
                // Llenar código de factura
                if (datos.numero_factura) {
                    document.getElementById('codigo_factura').value = datos.numero_factura;
                }

                // Llenar fecha si está disponible
                if (datos.fecha_documento) {
                    const fechaInput = document.getElementById('fecha');
                    // Convertir fecha a formato datetime-local si es necesario
                    fechaInput.value = datos.fecha_documento;
                }

                // Buscar y seleccionar proveedor si está detectado
                if (datos.proveedor) {
                    buscarYSeleccionarProveedor(datos.proveedor);
                }

                // Agregar productos/items como detalles
                if (datos.items && datos.items.length > 0) {
                    datos.items.forEach(item => {
                        agregarDetalleDesdeOCR(item);
                    });
                }
            }

            // Función para buscar y seleccionar proveedor
            function buscarYSeleccionarProveedor(nombreProveedor) {
                const proveedorSelect = document.getElementById('proveedor_name');
                if (!proveedorSelect) return;

                // Buscar en las opciones del select
                const opciones = proveedorSelect.options;
                for (let i = 0; i < opciones.length; i++) {
                    const opcion = opciones[i];
                    if (opcion.text.toLowerCase().includes(nombreProveedor.toLowerCase()) ||
                        nombreProveedor.toLowerCase().includes(opcion.text.toLowerCase())) {
                        proveedorSelect.selectedIndex = i;
                        // Disparar evento change
                        $(proveedorSelect).trigger('change');
                        break;
                    }
                }
            }

            // Función para agregar detalle desde datos OCR
            function agregarDetalleDesdeOCR(item) {
                // Buscar si existe un insumo con la descripción similar
                const insumoEncontrado = buscarInsumoSimilar(item.descripcion, item.codigo);

                // Crear nuevo detalle
                const template = detalleTemplate.content.cloneNode(true);
                const newRow = template.querySelector('.detalle-row');
                
                // Reemplazar índices
                Array.from(newRow.querySelectorAll('[name*="__INDEX__"]')).forEach(input => {
                    input.name = input.name.replace('__INDEX__', detalleIndex);
                });
                
                detallesContainer.appendChild(newRow);
                
                // Inicializar select2
                agregarListenersFila(newRow);
                
                // Si se encontró un insumo, seleccionarlo
                if (insumoEncontrado) {
                    const insumoSelect = $(newRow).find('.insumo-select');
                    insumoSelect.val(insumoEncontrado).trigger('change');
                }
                
                // Seleccionar placa del vehículo si existe
                if (item.placa) {
                    const placaSelect = $(newRow).find('.placa-vehiculo-select');
                    // Buscar la placa en las opciones
                    const placaOption = placaSelect.find('option').filter(function() {
                        return $(this).val().toUpperCase() === item.placa.toUpperCase();
                    });
                    if (placaOption.length > 0) {
                        placaSelect.val(placaOption.val()).trigger('change');
                    }
                }
                
                // Llenar cantidad
                const cantidadInput = newRow.querySelector('.cantidad-input');
                if (item.cantidad) {
                    cantidadInput.value = parseFloat(item.cantidad).toFixed(2);
                }
                
                // Llenar valor unitario
                const valorUnitInput = newRow.querySelector('.valor-unit-input');
                if (item.valor_unitario) {
                    valorUnitInput.value = parseFloat(item.valor_unitario).toFixed(2);
                }
                
                detalleIndex++;
                
                // Recalcular totales
                calcularTotales();
            }

            // Función para buscar insumo similar por descripción o código
            function buscarInsumoSimilar(descripcion, codigo) {
                if (!descripcion && !codigo) return null;

                const insumoSelect = document.querySelector('.insumo-select');
                if (!insumoSelect) return null;

                const opciones = insumoSelect.options;
                
                // Normalizar búsqueda
                const descripcionNorm = descripcion ? descripcion.toLowerCase().trim() : '';
                const codigoNorm = codigo ? codigo.toLowerCase().trim() : '';
                
                // Primero buscar por código exacto
                if (codigoNorm) {
                    for (let i = 1; i < opciones.length; i++) {
                        const opcion = opciones[i];
                        if (opcion.value.toLowerCase() === codigoNorm) {
                            return opcion.value;
                        }
                    }
                }
                
                // Luego buscar por coincidencia en descripción
                if (descripcionNorm) {
                    for (let i = 1; i < opciones.length; i++) {
                        const opcion = opciones[i];
                        const textoOpcion = opcion.text.toLowerCase();
                        
                        // Buscar coincidencia parcial
                        if (textoOpcion.includes(descripcionNorm) || descripcionNorm.includes(textoOpcion)) {
                            return opcion.value;
                        }
                        
                        // Buscar palabras clave
                        const palabrasDesc = descripcionNorm.split(/\s+/);
                        const palabrasOpcion = textoOpcion.split(/\s+/);
                        let coincidencias = 0;
                        
                        palabrasDesc.forEach(palabra => {
                            if (palabra.length > 3 && palabrasOpcion.some(p => p.includes(palabra))) {
                                coincidencias++;
                            }
                        });
                        
                        // Si hay al menos 2 palabras que coinciden
                        if (coincidencias >= 2) {
                            return opcion.value;
                        }
                    }
                }
                
                return null;
            }

            // Función para mostrar modal de configuración OCR
            function mostrarModalConfiguracionOCR() {
                const mensaje = `
🔧 CONFIGURACIÓN OCR REQUERIDA

Para usar la funcionalidad de procesamiento automático de facturas PDF,
necesitas configurar una API Key de OCR.space.

PASOS PARA CONFIGURAR:

1. 📝 Regístrate en: https://ocr.space/ocrapi
2. 📧 Confirma tu email y obtén tu API Key
3. ⚙️ Edita el archivo .env del proyecto
4. 🔑 Reemplaza "your_api_key_here" con tu API Key real

EJEMPLO:
OCR_SPACE_API_KEY=K87654321.example123456

📖 Consulta docs/OCR_SETUP.md para instrucciones detalladas.

¿Deseas continuar sin OCR y llenar los campos manualmente?
                `;

                if (confirm(mensaje)) {
                    // Usuario decide continuar sin OCR
                    $('#documentosModal').modal('hide');
                    alert('Puedes llenar los campos del formulario manualmente.\n\nCuando configures OCR, podrás procesar facturas automáticamente.');
                }
            }

            // Limpiar modal al cerrarlo
            $('#documentosModal').on('hidden.bs.modal', function() {
                // Restaurar vista de carga
                document.getElementById('resultadosOcrSection').style.display = 'none';
                document.querySelector('.row').style.display = 'flex';
                document.getElementById('dropZone').style.display = 'block';
                document.getElementById('footerCarga').style.display = 'block';
                document.getElementById('footerOcr').style.display = 'none';
                
                // Ocultar visor PDF
                document.getElementById('pdfPreviewModalContainer').style.display = 'none';
                document.querySelector('.dual-modal-container').classList.add('single-modal');
                
                // Limpiar URL del PDF
                if (currentPdfUrl) {
                    URL.revokeObjectURL(currentPdfUrl);
                    currentPdfUrl = null;
                }
                document.getElementById('pdfViewer').src = '';
                pdfZoom = 100;
                pdfRotation = 0;
                
                // Limpiar campos
                documentoFecha.value = '';
                documentoArchivo.value = '';
                documentoArchivo.nextElementSibling.textContent = 'Seleccionar archivo PDF';
                document.getElementById('archivoInfo').style.display = 'none';
                guardarDocumentoBtn.disabled = true;
                documentoArchivo.disabled = true;
                document.getElementById('dropZoneContent').style.display = 'block';
                document.getElementById('dropZoneDisabled').style.display = 'none';
                document.getElementById('productosOcrBody').innerHTML = '';
                
                // Limpiar datos temporales
                datosOcrTemp = null;
            }); 

            // Configurar el modal para que funcione sin backdrop
            $('#documentosModal').modal({
                backdrop: false,
                keyboard: true,
                focus: true,
                show: false
            });

            // Manejar la apertura del modal manualmente
            $('button[data-target="#documentosModal"]').on('click', function(e) {
                e.preventDefault();
                e.stopPropagation();

                // Abrir el modal sin backdrop
                $('#documentosModal').modal('show');

                // Asegurar que el modal esté al frente
                setTimeout(function() {
                    $('#documentosModal').css('z-index', 9999);
                    $('#documentosModal .modal-dialog').css('z-index', 10000);
                    $('#documentosModal .modal-content').css('z-index', 10001);

                    // Enfocar el primer campo
                    $('#documento_fecha').focus();
                }, 100);
            });

            // Manejar el cierre del modal
            $('#documentosModal .close, #documentosModal [data-dismiss="modal"]').on('click', function(e) {
                e.preventDefault();
                $('#documentosModal').modal('hide');
            });

            // Cerrar modal al hacer clic fuera del contenido
            $('#documentosModal').on('click', function(e) {
                if (e.target === this) {
                    $('#documentosModal').modal('hide');
                }
            });

            // Asegurar que todos los elementos del modal sean interactivos
            $('#documentosModal').on('shown.bs.modal', function() {
                // Remover cualquier backdrop que pueda haber aparecido
                $('.modal-backdrop').remove();

                // Asegurar z-index correcto
                $(this).css('z-index', 9999);

                // Habilitar todos los elementos
                $(this).find('input, button, select, textarea').prop('disabled', false);

                // Ejecutar la función de toggle para el estado inicial
                toggleArchivoField();

                // Enfocar el campo de fecha
                $('#documento_fecha').focus();
            });

            // Limpiar al ocultar el modal
            $('#documentosModal').on('hidden.bs.modal', function() {
                // Remover cualquier backdrop residual
                $('.modal-backdrop').remove();
                $('body').removeClass('modal-open');
                $('body').css('padding-right', '');
            });
        });
    </script>
    @endpush
</x-adminlte-layout> 