<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Editar Factura') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.facturas.index') }}">Administración de Facturas</a></li>
        <li class="breadcrumb-item active">Editar</li>
    </x-slot>

    <div class="row">
        <div class="col-md-12">
            <div class="card card-primary">
                <div class="card-header">
                    <h3 class="card-title">Información de la Factura</h3>
                </div>
                <div class="card-body">
                    <form method="POST" action="{{ route('admin.facturas.update', $factura) }}" enctype="multipart/form-data">
                        @csrf
                        @method('PUT')
                        <div class="row">
                            <!-- Código Factura -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="codigo_factura">{{ __('Código de Factura') }}</label>
                                    <input id="codigo_factura" class="form-control @error('codigo_factura') is-invalid @enderror" type="text" name="codigo_factura" value="{{ old('codigo_factura', $factura->codigo_factura) }}" required autofocus autocomplete="codigo_factura">
                                    @error('codigo_factura')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Fecha y Hora -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="fecha">{{ __('Fecha y Hora') }}</label>
                                    <input id="fecha" class="form-control @error('fecha') is-invalid @enderror" type="datetime-local" name="fecha" value="{{ old('fecha', $factura->fecha->setTimezone('America/Bogota')->format('Y-m-d\TH:i')) }}" required>
                                    @error('fecha')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                    <small class="form-text text-muted">
                                        Seleccione la fecha y hora de la factura (hora de Colombia - UTC-5).
                                    </small>
                                </div>
                            </div>

                            <!-- Proveedor -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="proveedor_name">{{ __('Proveedor') }}</label>
                                    <select id="proveedor_name" name="proveedor_name" class="form-control @error('proveedor_name') is-invalid @enderror" required>
                                        <option value="">Seleccione un proveedor</option>
                                        @foreach($proveedores as $proveedor)
                                            <option value="{{ $proveedor->name }}" data-telefono="{{ $proveedor->contacto }}" {{ old('proveedor_name', $factura->proveedor_name) === $proveedor->name ? 'selected' : '' }}>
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
                            </div>

                            <!-- Teléfono del Proveedor -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="proveedor_tel">{{ __('Teléfono del Proveedor') }}</label>
                                    <input id="proveedor_tel" class="form-control bg-light @error('proveedor_tel') is-invalid @enderror" type="text" name="proveedor_tel" value="{{ old('proveedor_tel', $factura->proveedor_tel) }}" required readonly>
                                    @error('proveedor_tel')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Cliente que recibe -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="recibio_cliente">{{ __('Recibido por') }}</label>
                                    <select id="recibio_cliente" name="recibio_cliente" class="form-control @error('recibio_cliente') is-invalid @enderror" required>
                                        <option value="">Seleccione quien recibió</option>
                                        @foreach($clientes as $cliente)
                                            <option value="{{ $cliente->name }}" {{ old('recibio_cliente', $factura->recibio_cliente) === $cliente->name ? 'selected' : '' }}>
                                                {{ $cliente->name }} ({{ $cliente->role->nombre }})
                                            </option>
                                        @endforeach
                                    </select>
                                    @error('recibio_cliente')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Total a Pagar -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="total_pagar">{{ __('Total a Pagar') }}</label>
                                    <input id="total_pagar" class="form-control @error('total_pagar') is-invalid @enderror" type="number" name="total_pagar" value="{{ old('total_pagar', number_format($factura->total_pagar, 2, '.', '')) }}" required step="0.01" min="0">
                                    @error('total_pagar')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>
                            
                            <!-- Total Items Facturados -->
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="total_items">{{ __('Total Items Facturados') }}</label>
                                    <input id="total_items" class="form-control bg-light" type="text" value="{{ $factura->detalles->count() }}" readonly>
                                    <small class="text-muted">Número de detalles en la factura</small>
                                </div>
                            </div>
                            
                            <!-- Archivo PDF de la Factura -->
                            <div class="col-md-12">
                                <div class="form-group">
                                    <label for="factura_pdf">{{ __('Factura Original (PDF)') }}</label>
                                    <div class="input-group">
                                        <div class="custom-file">
                                            <input type="file" class="custom-file-input @error('factura_pdf') is-invalid @enderror" id="factura_pdf" name="factura_pdf" accept=".pdf">
                                            <label class="custom-file-label" for="factura_pdf">{{ $factura->pdf_url ? 'Reemplazar archivo existente' : 'Seleccionar archivo' }}</label>
                                        </div>
                                    </div>
                                    <small class="text-muted">Tamaño máximo: 5MB - Formato permitido: PDF</small>
                                    @if($factura->pdf_url)
                                        <div class="mt-2">
                                            <a href="{{ asset($factura->pdf_url) }}" target="_blank" class="btn btn-sm btn-info">
                                                <i class="fas fa-eye mr-1"></i> Ver documento actual
                                            </a>
                                        </div>
                                    @endif
                                    @error('factura_pdf')
                                        <span class="invalid-feedback d-block" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>
                        </div>

                        <div class="d-flex justify-content-end mt-4">
                            <a href="{{ route('admin.facturas.index') }}" class="btn btn-secondary mr-2">
                                <i class="fas fa-times mr-1"></i> Cancelar
                            </a>
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save mr-1"></i> Actualizar Factura
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    @push('scripts')
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const proveedorSelect = document.getElementById('proveedor_name');
            const telefonoInput = document.getElementById('proveedor_tel');

            function cargarTelefonoProveedor() {
                const selectedOption = proveedorSelect.options[proveedorSelect.selectedIndex];
                telefonoInput.value = selectedOption && selectedOption.dataset.telefono ? selectedOption.dataset.telefono : '';
            }

            proveedorSelect.addEventListener('change', cargarTelefonoProveedor);
            cargarTelefonoProveedor(); // Cargar al inicio
            
            // Mostrar el nombre del archivo seleccionado
            const facturaInput = document.getElementById('factura_pdf');
            const facturaLabel = document.querySelector('label[for="factura_pdf"]');
            
            facturaInput.addEventListener('change', function(e) {
                if (this.files && this.files.length > 0) {
                    facturaLabel.textContent = this.files[0].name;
                } else {
                    facturaLabel.textContent = 'Seleccionar archivo';
                }
            });
        });
    </script>
    @endpush
</x-adminlte-layout> 