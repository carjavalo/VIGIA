<x-app-layout>
    <x-slot name="header">
        <div class="flex justify-between">
            <h2 class="font-semibold text-xl text-gray-800 leading-tight">
                {{ __('Crear Vehículo') }}
            </h2>
            <a href="{{ route('admin.vehiculos.index') }}" class="inline-flex items-center px-4 py-2 bg-gray-600 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-gray-700 active:bg-gray-800 focus:outline-none focus:border-gray-700 focus:shadow-outline-gray disabled:opacity-25 transition ease-in-out duration-150">
                {{ __('Volver') }}
            </a>
        </div>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg">
                <div class="p-6 text-gray-900">
                    <form method="POST" action="{{ route('admin.vehiculos.store') }}">
                        @csrf

                        <!-- Placa -->
                        <div class="mb-4">
                            <x-input-label for="placa" :value="__('Placa')" />
                            <x-text-input id="placa" class="block mt-1 w-full" type="text" name="placa" :value="old('placa')" required autofocus />
                            <x-input-error :messages="$errors->get('placa')" class="mt-2" />
                            <p class="text-sm text-gray-500 mt-1">Formato: Ejemplo ABC-123</p>
                        </div>

                        <!-- Marca -->
                        <div class="mb-4">
                            <x-input-label for="marca" :value="__('Marca')" />
                            <x-text-input id="marca" class="block mt-1 w-full" type="text" name="marca" :value="old('marca')" required />
                            <x-input-error :messages="$errors->get('marca')" class="mt-2" />
                        </div>

                        <!-- Tipo de Vehículo -->
                        <div class="mb-4">
                            <x-input-label for="tipo_vehiculo" :value="__('Tipo de Vehículo')" />
                            <x-text-input id="tipo_vehiculo" class="block mt-1 w-full" type="text" name="tipo_vehiculo" :value="old('tipo_vehiculo')" />
                            <x-input-error :messages="$errors->get('tipo_vehiculo')" class="mt-2" />
                        </div>

                        <!-- Modelo (ahora almacena el año) -->
                        <div class="mb-4">
                            <x-input-label for="modelo" :value="__('Año del Vehículo')" />
                            <x-text-input id="modelo" class="block mt-1 w-full" type="number" name="modelo" :value="old('modelo')" required min="1900" max="{{ date('Y') + 1 }}" />
                            <x-input-error :messages="$errors->get('modelo')" class="mt-2" />
                        </div>

                        <!-- RTM Vence -->
                        <div class="mb-4">
                            <x-input-label for="RTM_Vence" :value="__('Fecha Vencimiento RTM')" />
                            <x-text-input id="RTM_Vence" class="block mt-1 w-full" type="date" name="RTM_Vence" :value="old('RTM_Vence')" />
                            <x-input-error :messages="$errors->get('RTM_Vence')" class="mt-2" />
                        </div>

                        <!-- SOAT Vence -->
                        <div class="mb-4">
                            <x-input-label for="SOAT_Vence" :value="__('Fecha Vencimiento SOAT')" />
                            <x-text-input id="SOAT_Vence" class="block mt-1 w-full" type="date" name="SOAT_Vence" :value="old('SOAT_Vence')" />
                            <x-input-error :messages="$errors->get('SOAT_Vence')" class="mt-2" />
                        </div>

                        <!-- Estado -->
                        <div class="mb-4">
                            <x-input-label for="estado" :value="__('Estado')" />
                            <select id="estado" name="estado" class="border-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm block mt-1 w-full" required>
                                <option value="">{{ __('Seleccione un estado') }}</option>
                                <option value="Activo" {{ old('estado') == 'Activo' ? 'selected' : '' }}>{{ __('Activo') }}</option>
                                <option value="Inactivo" {{ old('estado') == 'Inactivo' ? 'selected' : '' }}>{{ __('Inactivo') }}</option>
                                <option value="En Mantenimiento" {{ old('estado') == 'En Mantenimiento' ? 'selected' : '' }}>{{ __('En Mantenimiento') }}</option>
                            </select>
                            <x-input-error :messages="$errors->get('estado')" class="mt-2" />
                        </div>

                        <!-- Combustible -->
                        <div class="mb-4">
                            <x-input-label for="combustible" :value="__('Tipo de Combustible')" />
                            <select id="combustible" name="combustible" class="border-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm block mt-1 w-full" required>
                                <option value="">{{ __('Seleccione un tipo de combustible') }}</option>
                                <option value="Gasolina" {{ old('combustible') == 'Gasolina' ? 'selected' : '' }}>{{ __('Gasolina') }}</option>
                                <option value="Diesel" {{ old('combustible') == 'Diesel' ? 'selected' : '' }}>{{ __('Diesel') }}</option>
                                <option value="UREA - Diesel" {{ old('combustible') == 'UREA - Diesel' ? 'selected' : '' }}>{{ __('UREA - Diesel') }}</option>
                            </select>
                            <x-input-error :messages="$errors->get('combustible')" class="mt-2" />
                        </div>

                        <!-- Centro de Costo -->
                        <div class="mb-4">
                            <x-input-label for="serv_centro_costo" :value="__('Centro de Costo')" />
                            <select id="serv_centro_costo" name="serv_centro_costo" class="border-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm block mt-1 w-full">
                                <option value="">{{ __('Seleccione un centro de costo') }}</option>
                                @foreach($centrosCostos as $centroCosto)
                                    <option value="{{ $centroCosto->codigo_cent_costo }}" {{ old('serv_centro_costo') == $centroCosto->codigo_cent_costo ? 'selected' : '' }}>
                                        {{ $centroCosto->codigo_cent_costo }} - {{ $centroCosto->nom_cent_costo }}
                                    </option>
                                @endforeach
                            </select>
                            <x-input-error :messages="$errors->get('serv_centro_costo')" class="mt-2" />
                        </div>

                        <div class="flex items-center justify-end mt-4">
                            <x-secondary-button class="mr-4" onclick="window.location='{{ route('admin.vehiculos.index') }}'">
                                {{ __('Cancelar') }}
                            </x-secondary-button>
                            <x-primary-button>
                                {{ __('Guardar') }}
                            </x-primary-button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</x-app-layout> 