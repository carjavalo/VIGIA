<aside class="main-sidebar elevation-4" style="background-color: #2c4370;">
    <!-- Brand Logo -->
    <a href="{{ route('dashboard') }}" class="brand-link" style="background-color: #1f2e4d; color: #ffffff;">
        <img src="{{ asset('images/evaristo.jpeg') }}" alt="Evaristo Logo" class="brand-image elevation-3" style="max-height: 40px; margin-left: 5px; opacity: 1;">
        <span class="brand-text font-weight-light">VIGIARISTO</span>
    </a>

    <!-- Sidebar -->
    <div class="sidebar" style="background-color: #2c4370;">
        <!-- Sidebar user panel (optional) -->
        <div class="user-panel mt-3 pb-3 mb-3 d-flex" style="border-bottom: 1px solid rgba(255, 255, 255, 0.1);">
            <div class="image">
                <img src="https://ui-avatars.com/api/?name={{ urlencode(Auth::user()->name) }}&background=random" class="img-circle elevation-2" alt="User Image">
            </div>
            <div class="info">
                <a href="{{ route('profile.edit') }}" class="d-block" style="color: #ffffff;">{{ Auth::user()->name }}</a>
            </div>
        </div>

        <style>
            /* Fondo de sidebar */
            .sidebar {
                background-color: #2c4370 !important;
            }
            
            /* Logo/Brand area */
            .brand-link {
                background-color: #1f2e4d !important;
                color: #ffffff !important;
                border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;
            }
            
            .brand-link:hover {
                color: #ffffff !important;
            }
            
            /* Panel de usuario */
            .user-panel {
                border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;
            }
            
            .user-panel .info a {
                color: #ffffff !important;
            }
            
            .user-panel .info a:hover {
                color: #e0e0e0 !important;
            }
            
            /* Ítems principales del menú */
            .nav-sidebar > .nav-item > .nav-link {
                color: #ffffff !important;
                background-color: #2c4370 !important;
                margin-bottom: 5px;
                border-radius: 4px;
            }
            
            /* Ítem activo */
            .nav-sidebar > .nav-item > .nav-link.active {
                background-color: #1f2e4d !important;
                font-weight: 600;
            }
            
            /* Hover en ítems principales */
            .nav-sidebar > .nav-item > .nav-link:hover {
                background-color: #3a5491 !important;
            }
            
            /* Sub-menú (treeview) */
            .nav-treeview > .nav-item > .nav-link {
                background-color: transparent !important;
                color: #c2c7d0 !important;
                padding-left: 2.5rem !important;
            }
            
            .nav-treeview > .nav-item > .nav-link.active {
                background-color: rgba(255, 255, 255, 0.1) !important;
                color: #ffffff !important;
                font-weight: 500;
            }
            
            .nav-treeview > .nav-item > .nav-link:hover {
                background-color: rgba(255, 255, 255, 0.05) !important;
                color: #ffffff !important;
            }
            
            /* Iconos del menú */
            .nav-icon {
                color: #ffffff !important;
            }
        </style>

        <!-- Sidebar Menu -->
        <nav class="mt-2">
            <ul class="nav nav-pills nav-sidebar flex-column" data-widget="treeview" role="menu" data-accordion="false">
                <!-- Dashboard -->
                <li class="nav-item">
                    <a href="{{ route('dashboard') }}" class="nav-link {{ request()->routeIs('dashboard') ? 'active' : '' }}">
                        <i class="nav-icon fas fa-tachometer-alt"></i>
                        <p>Tablero</p>
                    </a>
                </li>

                <!-- Configuración - Solo visible para Administradores y Operadores -->
                @if(Auth::user()->role && Auth::user()->role->nombre !== 'Proveedor')
                <li class="nav-item">
                    <a href="#" class="nav-link {{ request()->routeIs('admin.users.*') || request()->routeIs('admin.vehiculos.*') || request()->routeIs('admin.insumos.*') || request()->routeIs('admin.centros-costos.*') || request()->routeIs('eventos-vehiculares.*') ? 'active' : '' }}">
                        <i class="nav-icon fas fa-cogs"></i>
                        <p>
                            Configuración
                            <i class="right fas fa-angle-left"></i>
                        </p>
                    </a>
                    <ul class="nav nav-treeview">
                        <li class="nav-item">
                            <a href="{{ route('admin.users.index') }}" class="nav-link {{ request()->routeIs('admin.users.*') ? 'active' : '' }}">
                                <i class="far fa-circle nav-icon"></i>
                                <p>Administrar Usuarios</p>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="{{ route('admin.vehiculos.index') }}" class="nav-link {{ request()->routeIs('admin.vehiculos.*') ? 'active' : '' }}">
                                <i class="far fa-circle nav-icon"></i>
                                <p>Administrar Vehículos</p>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="{{ route('admin.insumos.index') }}" class="nav-link {{ request()->routeIs('admin.insumos.*') ? 'active' : '' }}">
                                <i class="far fa-circle nav-icon"></i>
                                <p>Administrar Insumos</p>
                            </a>
                        </li>

                        @if(Auth::user()->role && Auth::user()->role->nombre === 'Administrador')
                        <li class="nav-item">
                            <a href="{{ route('admin.centros-costos.index') }}" class="nav-link {{ request()->routeIs('admin.centros-costos.*') ? 'active' : '' }}">
                                <i class="far fa-circle nav-icon"></i>
                                <p>Centros de Costos</p>
                            </a>
                        </li>
                        @endif
                        <li class="nav-item">
                            <a href="{{ route('eventos-vehiculares.index') }}" class="nav-link {{ request()->routeIs('eventos-vehiculares.*') ? 'active' : '' }}">
                                <i class="far fa-circle nav-icon"></i>
                                <p>Eventos Vehiculares</p>
                            </a>
                        </li>
                    </ul>
                </li>
                @endif

                <!-- Centro de Consultas - Visible para Operadores y Administradores -->
                @if(Auth::user()->role && (Auth::user()->role->nombre === 'Operador' || Auth::user()->role->nombre === 'Administrador'))
                <li class="nav-item">
                    <a href="#" class="nav-link {{ request()->routeIs('admin.consultas.*') || request()->routeIs('admin.vista-detallada.*') ? 'active' : '' }}">
                        <i class="nav-icon fas fa-search-plus"></i>
                        <p>
                            Centro de Consultas
                            <i class="right fas fa-angle-left"></i>
                        </p>
                    </a>
                    <ul class="nav nav-treeview">
                        <li class="nav-item">
                            <a href="{{ route('admin.consultas.index') }}" class="nav-link {{ request()->routeIs('admin.consultas.index') ? 'active' : '' }}">
                                <i class="far fa-circle nav-icon"></i>
                                <p>Consultas</p>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="{{ route('admin.consultas.dashboard') }}" class="nav-link {{ request()->routeIs('admin.consultas.dashboard') ? 'active' : '' }}">
                                <i class="far fa-circle nav-icon"></i>
                                <p>Consultas por Insumo</p>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="{{ route('admin.vista-detallada.index') }}" class="nav-link {{ request()->routeIs('admin.vista-detallada.*') ? 'active' : '' }}">
                                <i class="far fa-circle nav-icon"></i>
                                <p>Vista Detallada</p>
                            </a>
                        </li>
                    </ul>
                </li>
                @endif
                
                <!-- Documentos -->
                @if(Auth::user()->role && Auth::user()->role->nombre === 'Proveedor')
                    {{-- Para usuarios Proveedor: Solo acceso directo a documentos --}}
                    <li class="nav-item">
                        <a href="{{ route('admin.documentos.index') }}" class="nav-link {{ request()->routeIs('admin.documentos.*') ? 'active' : '' }}">
                            <i class="nav-icon fas fa-file-pdf"></i>
                            <p>Gestión de Documentos</p>
                        </a>
                    </li>
                @else
                    {{-- Para Administradores y Operadores: Menú completo --}}
                    <li class="nav-item">
                        <a href="#" class="nav-link {{ request()->routeIs('admin.facturas.*') || request()->routeIs('admin.documentos.*') || request()->routeIs('admin.carga-combustible.*') ? 'active' : '' }}">
                            <i class="nav-icon fas fa-file-invoice"></i>
                            <p>
                                Documentos
                                <i class="right fas fa-angle-left"></i>
                            </p>
                        </a>
                        <ul class="nav nav-treeview">
                            <li class="nav-item">
                                <a href="{{ route('admin.facturas.index') }}" class="nav-link {{ request()->routeIs('admin.facturas.index') ? 'active' : '' }}">
                                    <i class="far fa-circle nav-icon"></i>
                                    <p>Ver Facturas</p>
                                </a>
                            </li>
                            <li class="nav-item">
                                <a href="{{ route('admin.documentos.index') }}" class="nav-link {{ request()->routeIs('admin.documentos.*') ? 'active' : '' }}">
                                    <i class="far fa-file-pdf nav-icon"></i>
                                    <p>Carga de Documentos</p>
                                </a>
                            </li>
                            <li class="nav-item">
                                <a href="{{ route('admin.carga-combustible.index') }}" class="nav-link {{ request()->routeIs('admin.carga-combustible.*') ? 'active' : '' }}">
                                    <i class="fas fa-gas-pump nav-icon"></i>
                                    <p>Carga de Combustible</p>
                                </a>
                            </li>
                        </ul>
                    </li>
                @endif
                
                <!-- Seguimiento -->
                <li class="nav-item">
                    <a href="#" class="nav-link {{ request()->routeIs('user.logins') || request()->routeIs('admin.access-logs.*') || request()->routeIs('admin.activity-logs.*') ? 'active' : '' }}">
                        <i class="nav-icon fas fa-chart-line"></i>
                        <p>
                            Seguimiento
                            <i class="right fas fa-angle-left"></i>
                        </p>
                    </a>
                    <ul class="nav nav-treeview">
                        <li class="nav-item">
                            <a href="{{ route('user.logins') }}" class="nav-link {{ request()->routeIs('user.logins') ? 'active' : '' }}">
                                <i class="far fa-circle nav-icon"></i>
                                <p>Historial de Accesos</p>
                            </a>
                        </li>
                        @if(Auth::user()->role && Auth::user()->role->nombre === 'Administrador')
                        <li class="nav-item">
                            <a href="{{ route('admin.access-logs.index') }}" class="nav-link {{ request()->routeIs('admin.access-logs.*') ? 'active' : '' }}">
                                <i class="far fa-circle nav-icon"></i>
                                <p>Accesos Generales</p>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a href="{{ route('admin.activity-logs.index') }}" class="nav-link {{ request()->routeIs('admin.activity-logs.*') ? 'active' : '' }}">
                                <i class="far fa-circle nav-icon"></i>
                                <p>Registro de Actividades</p>
                            </a>
                        </li>
                        @endif
                    </ul>
                </li>
            </ul>
        </nav>
        <!-- /.sidebar-menu -->
    </div>
    <!-- /.sidebar -->
</aside> 