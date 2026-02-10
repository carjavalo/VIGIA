<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Administración de Facturas') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item active">Administración de Facturas</li>
    </x-slot>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Lista de Facturas</h3>
                    @if(Auth::user()->role && (Auth::user()->role->nombre === 'Proveedor' || Auth::user()->role->nombre === 'Administrador' || Auth::user()->role->nombre === 'Operador'))
                        <div class="card-tools">
                            <a href="{{ route('admin.facturas.create') }}" class="btn btn-primary">
                                <i class="fas fa-plus mr-1"></i> Nueva Factura
                            </a>
                            @if(Auth::user()->role->nombre === 'Administrador')
                                <a href="{{ route('admin.facturas.verificar-documentos') }}" class="btn btn-warning ml-2" onclick="return confirm('¿Está seguro de ejecutar la verificación de documentos? Esto revisará y corregirá permisos de archivos PDF.')">
                                    <i class="fas fa-tools mr-1"></i> Reparar Documentos
                                </a>
                            @endif
                        </div>
                    @endif
                </div>
                <div class="card-body">
                    @if(session('success'))
                        <div class="alert alert-success alert-dismissible">
                            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">×</button>
                            <h5><i class="icon fas fa-check"></i> ¡Éxito!</h5>
                            {{ session('success') }}
                        </div>
                    @endif

                    <div class="table-responsive">
                        <table id="facturas-table" class="table table-bordered table-striped dataTable">
                            <thead>
                                <tr>
                                    <th>{{ __('Código Factura') }}</th>
                                    <th>{{ __('Proveedor') }}</th>
                                    <th>{{ __('Fecha y Hora') }}</th>
                                    <th>{{ __('Teléfono') }}</th>
                                    <th>{{ __('Recibido por') }}</th>
                                    <th>{{ __('Total a Pagar') }}</th>
                                    <th style="width: 15%;">{{ __('Acciones') }}</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($facturas as $factura)
                                    <tr>
                                        <td>{{ $factura->codigo_factura }}</td>
                                        <td>{{ $factura->proveedor_name }}</td>
                                        <td>{{ $factura->fecha->setTimezone('America/Bogota')->format('d/m/Y H:i') }}</td>
                                        <td>{{ $factura->proveedor_tel }}</td>
                                        <td>{{ $factura->recibio_cliente }}</td>
                                        <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatCurrency($factura->total_pagar, 2) }}</td>
                                        <td>
                                            <div class="btn-group">
                                                {{-- Botones Ver y Editar: Visibles para todos los roles autorizados --}}
                                                <a href="{{ route('admin.facturas.show', $factura) }}" class="btn btn-primary btn-sm">
                                                    <i class="fas fa-eye"></i>
                                                </a>
                                                <a href="{{ route('admin.facturas.edit', $factura) }}" class="btn btn-info btn-sm">
                                                    <i class="fas fa-edit"></i>
                                                </a>

                                                {{-- Botón Eliminar: OCULTO para Operadores, visible para Administradores y Proveedores --}}
                                                @if(auth()->user()->role && auth()->user()->role->nombre !== 'Operador')
                                                    <form action="{{ route('admin.facturas.destroy', $factura) }}" method="POST" class="d-inline" onsubmit="return confirm('¿Está seguro que desea eliminar esta factura?')">
                                                        @csrf
                                                        @method('DELETE')
                                                        <button type="submit" class="btn btn-danger btn-sm">
                                                            <i class="fas fa-trash"></i>
                                                        </button>
                                                    </form>
                                                @endif
                                            </div>
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    @push('scripts')
    <script>
        $(document).ready(function() {
            $('#facturas-table').DataTable({
                responsive: true,
                autoWidth: false,
                language: {
                    url: '{{ asset('js/datatables/i18n/es-ES.json') }}',
                },
                columnDefs: [
                    { orderable: false, targets: 6 },
                    { responsivePriority: 1, targets: 0 },
                    { responsivePriority: 2, targets: 1 },
                    { responsivePriority: 3, targets: 6 },
                    { className: "text-right", "targets": [5] }
                ],
                dom: 'Blfrtip',
                buttons: [
                    'excel', 'pdf'
                ],
                lengthMenu: [[10, 25, 50, -1], [10, 25, 50, "Todos"]],
                pageLength: 10,
                order: [[2, 'desc']] // Ordenar por fecha descendente
            });
        });
    </script>
    @endpush
</x-adminlte-layout> 