<nav x-data="{ open: false }" class="bg-white border-b border-gray-100">
    <!-- Primary Navigation Menu -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between h-16">
            <div class="flex">
                <!-- Logo -->
                <div class="shrink-0 flex items-center">
                    <a href="{{ route('dashboard') }}">
                        <x-application-logo class="block h-12 w-auto" />
                    </a>
                </div>

                <!-- Navigation Links -->
                <div class="hidden space-x-8 sm:-my-px sm:ms-10 sm:flex">
                    <x-nav-link :href="route('dashboard')" :active="request()->routeIs('dashboard')">
                        {{ __('Tablero') }}
                    </x-nav-link>
                    <x-nav-link :href="route('user.logins')" :active="request()->routeIs('user.logins')">
                        {{ __('Historial de Accesos') }}
                    </x-nav-link>

                    <!-- Configuración Dropdown -->
                    <div class="hidden sm:flex">
                        <x-dropdown align="right" width="48">
                            <x-slot name="trigger">
                                <button class="inline-flex items-center px-1 pt-1 border-b-2 border-transparent text-sm font-medium leading-5 text-gray-500 hover:text-gray-700 hover:border-gray-300 focus:outline-none focus:text-gray-700 focus:border-gray-300 transition duration-150 ease-in-out">
                                    {{ __('Configuración') }}
                                    <div class="ms-1">
                                        <svg class="fill-current h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20">
                                            <path fill-rule="evenodd" d="M5.293 7.293a1 1 0 011.414 0L10 10.586l3.293-3.293a1 1 0 111.414 1.414l-4 4a1 1 0 01-1.414 0l-4-4a1 1 0 010-1.414z" clip-rule="evenodd" />
                                        </svg>
                                    </div>
                                </button>
                            </x-slot>

                            <x-slot name="content">
                                <x-dropdown-link :href="route('admin.users.index')">
                                    {{ __('Administrar Usuarios') }}
                                </x-dropdown-link>
                                <x-dropdown-link :href="route('admin.vehiculos.index')">
                                    {{ __('Administrar Vehículos') }}
                                </x-dropdown-link>
                                <x-dropdown-link :href="route('admin.insumos.index')">
                                    {{ __('Administrar Insumos') }}
                                </x-dropdown-link>
                                @if(Auth::user()->role && Auth::user()->role->nombre === 'Administrador')
                                <x-dropdown-link :href="route('admin.centros-costos.index')">
                                    {{ __('Administrar Centros de Costos') }}
                                </x-dropdown-link>
                                @endif
                                @if(Auth::user()->role && Auth::user()->role->nombre === 'Proveedor')
                                <x-dropdown-link :href="route('admin.facturas.index')">
                                    {{ __('Gestionar Facturas') }}
                                </x-dropdown-link>
                                @endif
                                @if(Auth::user()->role && (Auth::user()->role->nombre === 'Administrador' || Auth::user()->role->nombre === 'Operador'))
                                <x-dropdown-link :href="route('admin.facturas.index')">
                                    {{ __('Ver Facturas') }}
                                </x-dropdown-link>
                                @endif
                                @if(Auth::user()->role && Auth::user()->role->nombre === 'Administrador')
                                <x-dropdown-link :href="route('admin.access-logs.index')">
                                    {{ __('Accesos Generales') }}
                                </x-dropdown-link>
                                <x-dropdown-link :href="route('admin.activity-logs.index')">
                                    {{ __('Registro de Actividades') }}
                                </x-dropdown-link>
                                @endif
                            </x-slot>
                        </x-dropdown>
                    </div>

                    <!-- Centro de Consultas Dropdown -->
                    @if(Auth::user()->role && Auth::user()->role->nombre === 'Administrador')
                    <div class="hidden sm:flex">
                        <x-dropdown align="right" width="48">
                            <x-slot name="trigger">
                                <button class="inline-flex items-center px-1 pt-1 border-b-2 border-transparent text-sm font-medium leading-5 text-gray-500 hover:text-gray-700 hover:border-gray-300 focus:outline-none focus:text-gray-700 focus:border-gray-300 transition duration-150 ease-in-out">
                                    {{ __('Centro de Consultas') }}
                                    <div class="ms-1">
                                        <svg class="fill-current h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20">
                                            <path fill-rule="evenodd" d="M5.293 7.293a1 1 0 011.414 0L10 10.586l3.293-3.293a1 1 0 111.414 1.414l-4 4a1 1 0 01-1.414 0l-4-4a1 1 0 010-1.414z" clip-rule="evenodd" />
                                        </svg>
                                    </div>
                                </button>
                            </x-slot>

                            <x-slot name="content">
                                <x-dropdown-link :href="route('admin.consultas.index')">
                                    {{ __('Consultas') }}
                                </x-dropdown-link>
                                <x-dropdown-link :href="route('admin.vista-detallada.index')">
                                    {{ __('Vista Detallada') }}
                                </x-dropdown-link>
                                <x-dropdown-link :href="route('admin.documentos.index')">
                                    {{ __('Carga de Documentos') }}
                                </x-dropdown-link>
                            </x-slot>
                        </x-dropdown>
                    </div>
                    @endif
                </div>
            </div>

            <!-- Settings Dropdown -->
            <div class="hidden sm:flex sm:items-center sm:ms-6">
                <x-dropdown align="right" width="48">
                    <x-slot name="trigger">
                        <button class="inline-flex items-center px-3 py-2 border border-transparent text-sm leading-4 font-medium rounded-md text-gray-500 bg-white hover:text-gray-700 focus:outline-none transition ease-in-out duration-150">
                            <div>{{ Auth::user()->name }}</div>

                            <div class="ms-1">
                                <svg class="fill-current h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20">
                                    <path fill-rule="evenodd" d="M5.293 7.293a1 1 0 011.414 0L10 10.586l3.293-3.293a1 1 0 111.414 1.414l-4 4a1 1 0 01-1.414 0l-4-4a1 1 0 010-1.414z" clip-rule="evenodd" />
                                </svg>
                            </div>
                        </button>
                    </x-slot>

                    <x-slot name="content">
                        <x-dropdown-link :href="route('profile.edit')">
                            {{ __('Perfil') }}
                        </x-dropdown-link>

                        <!-- Authentication -->
                        <form method="POST" action="{{ route('logout') }}">
                            @csrf
                            <button type="submit" class="block w-full px-4 py-2 text-start text-sm leading-5 text-gray-700 hover:bg-gray-100 focus:outline-none focus:bg-gray-100 transition duration-150 ease-in-out">
                                {{ __('Cerrar Sesión') }}
                            </button>
                        </form>
                    </x-slot>
                </x-dropdown>
            </div>

            <!-- Hamburger -->
            <div class="-me-2 flex items-center sm:hidden">
                <button @click="open = ! open" class="inline-flex items-center justify-center p-2 rounded-md text-gray-400 hover:text-gray-500 hover:bg-gray-100 focus:outline-none focus:bg-gray-100 focus:text-gray-500 transition duration-150 ease-in-out">
                    <svg class="h-6 w-6" stroke="currentColor" fill="none" viewBox="0 0 24 24">
                        <path :class="{'hidden': open, 'inline-flex': ! open }" class="inline-flex" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
                        <path :class="{'hidden': ! open, 'inline-flex': open }" class="hidden" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                    </svg>
                </button>
            </div>
        </div>
    </div>

    <!-- Responsive Navigation Menu -->
    <div :class="{'block': open, 'hidden': ! open}" class="hidden sm:hidden">
        <div class="pt-2 pb-3 space-y-1">
            <x-responsive-nav-link :href="route('dashboard')" :active="request()->routeIs('dashboard')">
                {{ __('Tablero') }}
            </x-responsive-nav-link>
            <x-responsive-nav-link :href="route('user.logins')" :active="request()->routeIs('user.logins')">
                {{ __('Historial de Accesos') }}
            </x-responsive-nav-link>
            
            <!-- Responsive Configuración Submenú -->
            <div class="pt-2 pb-1 border-t border-gray-200">
                <div class="px-4 font-medium text-base text-gray-800">{{ __('Configuración') }}</div>
                <div class="mt-2 space-y-1">
                    <x-responsive-nav-link :href="route('admin.users.index')" :active="request()->routeIs('admin.users.*')">
                        {{ __('Administrar Usuarios') }}
                    </x-responsive-nav-link>
                    <x-responsive-nav-link :href="route('admin.vehiculos.index')" :active="request()->routeIs('admin.vehiculos.*')">
                        {{ __('Administrar Vehículos') }}
                    </x-responsive-nav-link>
                    <x-responsive-nav-link :href="route('admin.insumos.index')" :active="request()->routeIs('admin.insumos.*')">
                        {{ __('Administrar Insumos') }}
                    </x-responsive-nav-link>
                    @if(Auth::user()->role && Auth::user()->role->nombre === 'Administrador')
                    <x-responsive-nav-link :href="route('admin.centros-costos.index')" :active="request()->routeIs('admin.centros-costos.*')">
                        {{ __('Administrar Centros de Costos') }}
                    </x-responsive-nav-link>
                    @endif
                    @if(Auth::user()->role && Auth::user()->role->nombre === 'Proveedor')
                    <x-responsive-nav-link :href="route('admin.facturas.index')" :active="request()->routeIs('admin.facturas.*')">
                        {{ __('Gestionar Facturas') }}
                    </x-responsive-nav-link>
                    @endif
                    @if(Auth::user()->role && (Auth::user()->role->nombre === 'Administrador' || Auth::user()->role->nombre === 'Operador'))
                    <x-responsive-nav-link :href="route('admin.facturas.index')" :active="request()->routeIs('admin.facturas.*')">
                        {{ __('Ver Facturas') }}
                    </x-responsive-nav-link>
                    @endif
                    @if(Auth::user()->role && Auth::user()->role->nombre === 'Administrador')
                    <x-responsive-nav-link :href="route('admin.access-logs.index')" :active="request()->routeIs('admin.access-logs.*')">
                        {{ __('Accesos Generales') }}
                    </x-responsive-nav-link>
                    <x-responsive-nav-link :href="route('admin.activity-logs.index')" :active="request()->routeIs('admin.activity-logs.*')">
                        {{ __('Registro de Actividades') }}
                    </x-responsive-nav-link>
                    @endif
                </div>
            </div>
            
            <!-- Responsive Centro de Consultas Submenú -->
            @if(Auth::user()->role && Auth::user()->role->nombre === 'Administrador')
            <div class="pt-2 pb-1 border-t border-gray-200">
                <div class="px-4 font-medium text-base text-gray-800">{{ __('Centro de Consultas') }}</div>
                <div class="mt-2 space-y-1">
                    <x-responsive-nav-link :href="route('admin.consultas.index')" :active="request()->routeIs('admin.consultas.*')">
                        {{ __('Consultas') }}
                    </x-responsive-nav-link>
                    <x-responsive-nav-link :href="route('admin.vista-detallada.index')" :active="request()->routeIs('admin.vista-detallada.*')">
                        {{ __('Vista Detallada') }}
                    </x-responsive-nav-link>
                    <x-responsive-nav-link :href="route('admin.documentos.index')" :active="request()->routeIs('admin.documentos.*')">
                        {{ __('Carga de Documentos') }}
                    </x-responsive-nav-link>
                </div>
            </div>
            @endif
        </div>

        <!-- Responsive Settings Options -->
        <div class="pt-4 pb-1 border-t border-gray-200">
            <div class="px-4">
                <div class="font-medium text-base text-gray-800">{{ Auth::user()->name }}</div>
                <div class="font-medium text-sm text-gray-500">{{ Auth::user()->email }}</div>
            </div>

            <div class="mt-3 space-y-1">
                <x-responsive-nav-link :href="route('profile.edit')">
                    {{ __('Perfil') }}
                </x-responsive-nav-link>

                <!-- Authentication -->
                <form method="POST" action="{{ route('logout') }}">
                    @csrf
                    <button type="submit" class="block w-full ps-3 pe-4 py-2 border-l-4 border-transparent text-start text-base font-medium text-gray-600 hover:text-gray-800 hover:bg-gray-50 hover:border-gray-300 focus:outline-none focus:text-gray-800 focus:bg-gray-50 focus:border-gray-300 transition duration-150 ease-in-out">
                        {{ __('Cerrar Sesión') }}
                    </button>
                </form>
            </div>
        </div>
    </div>
</nav>
