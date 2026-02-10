<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Prueba de Cierre de Sesión') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg">
                <div class="p-6 bg-white border-b border-gray-200">
                    <h3 class="font-bold text-lg mb-4">Prueba 1: Botón de Submit</h3>
                    <form method="POST" action="{{ route('logout') }}" class="mb-6">
                        @csrf
                        <button type="submit" class="inline-flex items-center px-4 py-2 bg-red-600 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-red-700">
                            Cerrar Sesión (Botón Submit)
                        </button>
                    </form>

                    <h3 class="font-bold text-lg mb-4">Prueba 2: Enlace con JavaScript</h3>
                    <form method="POST" action="{{ route('logout') }}" id="logout-form-2" class="mb-6">
                        @csrf
                    </form>
                    <a href="#" onclick="event.preventDefault(); document.getElementById('logout-form-2').submit();" 
                       class="inline-flex items-center px-4 py-2 bg-blue-600 border border-transparent rounded-md font-semibold text-xs text-white uppercase tracking-widest hover:bg-blue-700">
                        Cerrar Sesión (Enlace con JS)
                    </a>

                    <h3 class="font-bold text-lg mb-4">Prueba 3: Componente Dropdown Link</h3>
                    <form method="POST" action="{{ route('logout') }}" class="mb-6">
                        @csrf
                        <x-dropdown-link :href="route('logout')"
                                onclick="event.preventDefault();
                                            this.closest('form').submit();">
                            {{ __('Cerrar Sesión (Dropdown Link)') }}
                        </x-dropdown-link>
                    </form>
                </div>
            </div>
        </div>
    </div>
</x-app-layout> 