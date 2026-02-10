<x-app-layout>
    <x-slot name="header">
        <div class="flex justify-between">
            <h2 class="font-semibold text-xl text-gray-800 leading-tight">
                {{ __('Detalles del Vehículo') }}
            </h2>
            <div class="flex space-x-2">
                <a href="{{ route('admin.vehiculos.edit', $vehiculo) }}" class="inline-flex items-center px-4 py-2 bg-indigo-600 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-indigo-700 active:bg-indigo-800 focus:outline-none focus:border-indigo-700 focus:shadow-outline-indigo disabled:opacity-25 transition ease-in-out duration-150">
                    {{ __('Editar') }}
                </a>
                <a href="{{ route('admin.vehiculos.index') }}" class="inline-flex items-center px-4 py-2 bg-gray-600 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-gray-700 active:bg-gray-800 focus:outline-none focus:border-gray-700 focus:shadow-outline-gray disabled:opacity-25 transition ease-in-out duration-150">
                    {{ __('Volver a la lista') }}
                </a>
            </div>
        </div>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg">
                <div class="p-6 text-gray-900">
                    <div class="mb-6">
                        <h3 class="text-lg font-semibold border-b pb-2">{{ __('Información del Vehículo') }}</h3>
                        
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mt-4">
                            <div>
                                <h4 class="font-medium text-gray-500">{{ __('ID') }}</h4>
                                <p class="mt-1">{{ $vehiculo->id }}</p>
                            </div>
                            
                            <div>
                                <h4 class="font-medium text-gray-500">{{ __('Placa') }}</h4>
                                <p class="mt-1">{{ $vehiculo->placa }}</p>
                            </div>
                            
                            <div>
                                <h4 class="font-medium text-gray-500">{{ __('Marca') }}</h4>
                                <p class="mt-1">{{ $vehiculo->marca }}</p>
                            </div>
                            
                            <div>
                                <h4 class="font-medium text-gray-500">{{ __('Tipo de Vehículo') }}</h4>
                                <p class="mt-1">{{ $vehiculo->tipo_vehiculo ?? 'No especificado' }}</p>
                            </div>
                            
                            <div>
                                <h4 class="font-medium text-gray-500">{{ __('Año del Vehículo') }}</h4>
                                <p class="mt-1">{{ $vehiculo->modelo }}</p>
                            </div>
                            
                            <div>
                                <h4 class="font-medium text-gray-500">{{ __('Tipo de Combustible') }}</h4>
                                <p class="mt-1">{{ $vehiculo->combustible }}</p>
                            </div>
                            
                            <div>
                                <h4 class="font-medium text-gray-500">{{ __('Fecha Vencimiento RTM') }}</h4>
                                <p class="mt-1">{{ $vehiculo->RTM_Vence ? $vehiculo->RTM_Vence->format('d/m/Y') : 'No especificado' }}</p>
                            </div>
                            
                            <div>
                                <h4 class="font-medium text-gray-500">{{ __('Fecha Vencimiento SOAT') }}</h4>
                                <p class="mt-1">{{ $vehiculo->SOAT_Vence ? $vehiculo->SOAT_Vence->format('d/m/Y') : 'No especificado' }}</p>
                            </div>
                            
                            <div>
                                <h4 class="font-medium text-gray-500">{{ __('Centro de Costo') }}</h4>
                                <p class="mt-1">{{ $vehiculo->centroCosto ? $vehiculo->centroCosto->codigo_cent_costo . ' - ' . $vehiculo->centroCosto->nom_cent_costo : 'No asignado' }}</p>
                            </div>
                            
                            <div>
                                <h4 class="font-medium text-gray-500">{{ __('Estado') }}</h4>
                                <p class="mt-1">
                                    @if ($vehiculo->estado == 'Activo')
                                        <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-green-100 text-green-800">
                                            {{ $vehiculo->estado }}
                                        </span>
                                    @elseif ($vehiculo->estado == 'Inactivo')
                                        <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-red-100 text-red-800">
                                            {{ $vehiculo->estado }}
                                        </span>
                                    @else
                                        <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-yellow-100 text-yellow-800">
                                            {{ $vehiculo->estado }}
                                        </span>
                                    @endif
                                </p>
                            </div>
                            
                            <div>
                                <h4 class="font-medium text-gray-500">{{ __('Fecha de Registro') }}</h4>
                                <p class="mt-1">{{ $vehiculo->created_at->format('d/m/Y H:i') }}</p>
                            </div>
                            
                            <div>
                                <h4 class="font-medium text-gray-500">{{ __('Última Actualización') }}</h4>
                                <p class="mt-1">{{ $vehiculo->updated_at->format('d/m/Y H:i') }}</p>
                            </div>
                        </div>
                    </div>
                    
                    <div class="flex mt-6 space-x-2">
                        <a href="{{ route('admin.vehiculos.edit', $vehiculo) }}" class="inline-flex items-center px-4 py-2 bg-indigo-600 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-indigo-700 active:bg-indigo-800 focus:outline-none focus:border-indigo-700 focus:shadow-outline-indigo disabled:opacity-25 transition ease-in-out duration-150">
                            {{ __('Editar') }}
                        </a>
                        
                        <form action="{{ route('admin.vehiculos.destroy', $vehiculo) }}" method="POST" class="inline-block">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="inline-flex items-center px-4 py-2 bg-red-600 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-red-700 active:bg-red-800 focus:outline-none focus:border-red-700 focus:shadow-outline-red disabled:opacity-25 transition ease-in-out duration-150" onclick="return confirm('¿Está seguro de eliminar este vehículo?')">
                                {{ __('Eliminar') }}
                            </button>
                        </form>
                        
                        <a href="{{ route('admin.vehiculos.index') }}" class="inline-flex items-center px-4 py-2 bg-gray-600 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-gray-700 active:bg-gray-800 focus:outline-none focus:border-gray-700 focus:shadow-outline-gray disabled:opacity-25 transition ease-in-out duration-150">
                            {{ __('Volver a la lista') }}
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</x-app-layout> 