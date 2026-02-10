<x-app-layout>
    <x-slot name="header">
        <div class="flex justify-between items-center">
            <h2 class="font-semibold text-xl text-gray-800 leading-tight">
                {{ __('Editar Detalle de Factura') }}
            </h2>
        </div>
    </x-slot>

    @push('styles')
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/select2/4.0.13/css/select2.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/select2-bootstrap4-theme/1.0.0/select2-bootstrap4.min.css">
    <style>
        .select2-container--bootstrap4.select2-container--focus .select2-selection {
            border-color: #6875f5;
            box-shadow: 0 0 0 0.2rem rgba(104, 117, 245, 0.25);
        }
        .select2-container--bootstrap4 .select2-selection {
            height: calc(1.5em + 0.75rem + 2px);
            padding: 0.375rem 0.75rem;
            font-size: 1rem;
            border-radius: 0.375rem;
        }
        .select2-container--bootstrap4 .select2-selection--single .select2-selection__rendered {
            line-height: 1.5;
            padding-left: 0;
        }
    </style>
    @endpush

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg">
                <div class="p-6 text-gray-900">
                    <div class="mb-4">
                        <p class="text-lg font-semibold">Factura: {{ $factura->codigo_factura }}</p>
                        <p>Proveedor: {{ $factura->proveedor_name }}</p>
                        <p>Fecha: {{ $factura->fecha->format('d/m/Y') }}</p>
                    </div>

                    <form method="POST" action="{{ route('admin.detalles-factura.update', [$factura->id, $detalle->id]) }}">
                        @csrf
                        @method('PUT')

                        <!-- Campo insumo -->
                        <div class="mb-4">
                            <x-input-label for="cod_insumo" :value="__('Insumo')" />
                            <select id="cod_insumo" name="cod_insumo" class="select2 block mt-1 w-full border-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm" required onchange="actualizarValorUnitario()">
                                <option value="">Seleccione un insumo</option>
                                @foreach($insumos as $insumo)
                                    <option value="{{ $insumo->codigo }}" data-valor="{{ $insumo->costo_unitario }}" {{ $detalle->cod_insumo == $insumo->codigo ? 'selected' : '' }}>
                                        {{ $insumo->nombre }} ({{ $insumo->codigo }})
                                    </option>
                                @endforeach
                            </select>
                            <small class="text-gray-500">Puede escribir para buscar por nombre o código</small>
                            <x-input-error :messages="$errors->get('cod_insumo')" class="mt-2" />
                        </div>

                        <!-- Campo vehículo -->
                        <div class="mb-4">
                            <x-input-label for="placa_vehiculo" :value="__('Vehículo')" />
                            <select id="placa_vehiculo" name="placa_vehiculo" class="select2 block mt-1 w-full border-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm" required>
                                <option value="">Seleccione un vehículo</option>
                                @foreach($vehiculos as $vehiculo)
                                    <option value="{{ $vehiculo->placa }}" {{ $detalle->placa_vehiculo == $vehiculo->placa ? 'selected' : '' }}>
                                        {{ $vehiculo->placa }} - {{ $vehiculo->marca }} {{ $vehiculo->modelo }}
                                    </option>
                                @endforeach
                            </select>
                            <small class="text-gray-500">Puede escribir para buscar por placa o marca</small>
                            <x-input-error :messages="$errors->get('placa_vehiculo')" class="mt-2" />
                        </div>

                        <!-- Cantidad -->
                        <div class="mb-4">
                            <x-input-label for="cantidad" :value="__('Cantidad')" />
                            <x-text-input id="cantidad" class="block mt-1 w-full" type="text" name="cantidad" :value="old('cantidad', number_format($detalle->cantidad, 3, '.', ''))" required placeholder="0.000" onblur="formatearCantidad()" />
                            <small class="text-gray-500">Ingrese la cantidad con hasta 3 decimales (por ejemplo: 1.500)</small>
                            <!--<x-input-error :messages="$errors->get('cantidad')" class="mt-2" />-->
                        </div>

                        <!-- Valor Unitario -->
                        <div class="mb-4">
                            <x-input-label for="valor_unit" :value="__('Valor Unitario')" />
                            <x-text-input id="valor_unit" class="block mt-1 w-full" type="number" name="valor_unit" :value="old('valor_unit', $detalle->valor_unit)" required step="0.01" min="0" oninput="calcularTotalParcial()" />
                            <x-input-error :messages="$errors->get('valor_unit')" class="mt-2" />
                        </div>

                        <!-- Total Parcial (cálculo automático) -->
                        <div class="mb-4">
                            <x-input-label for="total_parcial" :value="__('Total Parcial')" />
                            <x-text-input id="total_parcial" class="block mt-1 w-full bg-gray-100" type="number" name="total_parcial" :value="old('total_parcial', number_format($detalle->total_parcial, 3, '.', ''))" step="0.001" min="0" readonly />
                        </div>

                        <!-- IVA (editable) -->
                        <div class="mb-4">
                            <x-input-label for="iva" :value="__('IVA')" />
                            <x-text-input id="iva" class="block mt-1 w-full" type="number" name="iva" :value="old('iva', number_format($detalle->iva ?? 0, 3, '.', ''))" step="0.001" min="0" oninput="calcularTotalParcial()" />
                            <x-input-error :messages="$errors->get('iva')" class="mt-2" />
                        </div>

                        <div class="flex items-center justify-end mt-4">
                            <a href="{{ route('admin.facturas.show', $factura->id) }}" class="bg-gray-500 hover:bg-gray-700 text-white font-bold py-2 px-4 rounded mr-2">
                                {{ __('Cancelar') }}
                            </a>
                            <x-primary-button class="ml-4">
                                {{ __('Actualizar Detalle') }}
                            </x-primary-button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    @push('scripts')
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.0/jquery.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/select2/4.0.13/js/select2.full.min.js"></script>
    <script>
        $(document).ready(function() {
            // Inicializar Select2 para el selector de insumos
            $('#cod_insumo').select2({
                theme: 'bootstrap4',
                placeholder: 'Seleccione o escriba un insumo',
                allowClear: true,
                width: '100%'
            });
            
            // Inicializar Select2 para el selector de vehículos
            $('#placa_vehiculo').select2({
                theme: 'bootstrap4',
                placeholder: 'Seleccione o escriba una placa',
                allowClear: true,
                width: '100%'
            });
        });
        
        function actualizarValorUnitario() {
            // Obtener el valor del insumo seleccionado
            const insumoSelect = $('#cod_insumo');
            const selectedOption = insumoSelect.find('option:selected');
            
            const inputValorUnit = document.getElementById('valor_unit');
            if(selectedOption.length > 0 && selectedOption.data('valor')) {
                inputValorUnit.value = parseFloat(selectedOption.data('valor')).toFixed(2);
            } else {
                inputValorUnit.value = '';
            }
            calcularTotalParcial();
        }
        
        function formatearCantidad() {
            const cantidadInput = document.getElementById('cantidad');
            // Asegurar que se use punto como separador decimal y formatear a 3 decimales
            const valor = cantidadInput.value.replace(',', '.');
            if (!isNaN(parseFloat(valor))) {
                cantidadInput.value = parseFloat(valor).toFixed(3);
            } else {
                cantidadInput.value = '0.000';
            }
            calcularTotalParcial();
        }
        
        function calcularTotalParcial() {
            // Usar parseFloat para mantener decimales precisos
            const cantidadInput = document.getElementById('cantidad');
            const cantidad = parseFloat(cantidadInput.value.replace(',', '.')) || 0;
            const valorUnit = parseFloat(document.getElementById('valor_unit').value) || 0;
            const iva = parseFloat(document.getElementById('iva').value) || 0;
            
            // Cálculo con precisión decimal completa
            const subtotal = parseFloat((cantidad * valorUnit).toFixed(4));
            const totalParcial = parseFloat((subtotal + iva).toFixed(4));
            
            // Mostrar con 3 decimales en la interfaz
            document.getElementById('total_parcial').value = totalParcial.toFixed(3);
        }
        
        // Calcular el total parcial al cargar la página
        document.addEventListener('DOMContentLoaded', function() {
            // Formatear cantidad con 3 decimales al cargar
            formatearCantidad();
            
            // Permitir sólo números y punto decimal en el campo cantidad
            document.getElementById('cantidad').addEventListener('input', function(e) {
                let valor = this.value;
                
                // Reemplazar coma por punto (para permitir ambos separadores)
                valor = valor.replace(',', '.');
                
                // Permitir solo un punto decimal
                const puntos = valor.match(/\./g) || [];
                if (puntos.length > 1) {
                    valor = valor.substring(0, valor.lastIndexOf('.'));
                }
                
                // Actualizar el valor y calcular
                this.value = valor;
                calcularTotalParcial();
            });
            
            // Agregar eventos para recalcular cuando cambien los valores
            document.getElementById('valor_unit').addEventListener('input', calcularTotalParcial);
            document.getElementById('iva').addEventListener('input', calcularTotalParcial);
        });
    </script>
    @endpush
</x-app-layout> 