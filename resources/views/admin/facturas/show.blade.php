<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Detalles de Factura') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.facturas.index') }}">Administración de Facturas</a></li>
        <li class="breadcrumb-item active">Detalles</li>
    </x-slot>

    <div class="row">
        <div class="col-md-12">
            @if(session('success'))
                <div class="alert alert-success alert-dismissible">
                    <button type="button" class="close" data-dismiss="alert" aria-hidden="true">×</button>
                    <h5><i class="icon fas fa-check"></i> ¡Éxito!</h5>
                    {{ session('success') }}
                </div>
            @endif

            <div class="card card-primary card-outline">
                <div class="card-header">
                    <h3 class="card-title">Información de la Factura</h3>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-6">
                            <p><strong>Código de Factura:</strong> {{ $factura->codigo_factura }}</p>
                            <p><strong>Fecha y Hora:</strong> {{ $factura->fecha->setTimezone('America/Bogota')->format('d/m/Y H:i') }}</p>
                            <p><strong>Total a Pagar:</strong> {{ \App\Helpers\ColombianDateHelper::formatCurrency($factura->total_pagar, 2) }}</p>
                            <div class="bg-light p-2 my-2 border rounded">
                                <p class="mb-0 font-weight-bold">
                                    <i class="fas fa-list-ol text-primary mr-1"></i> 
                                    <span class="text-primary">Total Items Facturados:</span> 
                                    <span class="badge badge-primary">{{ $factura->detalles->count() }}</span>
                                </p>
                            </div>
                            
                            @if($factura->pdf_url)
                            <div class="mt-3">
                                <a href="{{ asset($factura->pdf_url) }}" target="_blank" class="btn btn-info">
                                    <i class="fas fa-eye mr-1"></i> Ver Documento
                                </a>
                                <a href="{{ asset($factura->pdf_url) }}" download="factura_{{ $factura->codigo_factura }}.pdf" class="btn btn-success ml-2">
                                    <i class="fas fa-download mr-1"></i> Descargar
                                </a>
                            </div>
                            @endif
                        </div>
                        <div class="col-md-6">
                            <p><strong>Proveedor:</strong> {{ $factura->proveedor_name }}</p>
                            <p><strong>Teléfono del Proveedor:</strong> {{ $factura->proveedor_tel }}</p>
                            <p><strong>Recibido por:</strong> {{ $factura->recibio_cliente }}</p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Detalles de la Factura</h3>
                    <div class="card-tools">
                        <a href="{{ route('admin.detalles-factura.create', $factura->id) }}" class="btn btn-success btn-sm">
                            <i class="fas fa-plus mr-1"></i> Añadir Detalle
                        </a>
                    </div>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table id="detalles-table" class="table table-striped">
                            <thead>
                                <tr>
                                    <th>Insumo</th>
                                    <th>Placa Vehículo</th>
                                    <th class="text-right">Cantidad</th>
                                    <th class="text-right">Valor Unit.</th>
                                    <th class="text-right">Subtotal</th>
                                    <th class="text-right">IVA</th>
                                    <th class="text-right">Total Parcial</th>
                                    <th class="text-center">Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                @forelse($factura->detalles as $detalle)
                                    <tr>
                                        <td>
                                            {{ optional($detalle->insumo)->nombre ?? 'N/A' }}
                                            <small class="d-block text-muted">{{ $detalle->cod_insumo }}</small>
                                        </td>
                                        <td>{{ $detalle->placa_vehiculo }}</td>
                                        <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatNumber($detalle->cantidad, 2) }}</td>
                                        <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatCurrency($detalle->valor_unit, 2) }}</td>
                                        <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatCurrency($detalle->subtotal, 2) }}</td>
                                        <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatCurrency($detalle->iva, 2) }}</td>
                                        <td class="text-right">{{ \App\Helpers\ColombianDateHelper::formatCurrency($detalle->total_parcial, 2) }}</td>
                                        <td class="text-center">
                                            <div class="btn-group">
                                                <a href="{{ route('admin.detalles-factura.edit', [$factura->id, $detalle->id]) }}" class="btn btn-info btn-sm">
                                                    <i class="fas fa-edit"></i>
                                                </a>
                                                <form action="{{ route('admin.detalles-factura.destroy', [$factura->id, $detalle->id]) }}" method="POST" class="d-inline" onsubmit="return confirm('¿Está seguro que desea eliminar este detalle?')">
                                                    @csrf
                                                    @method('DELETE')
                                                    <button type="submit" class="btn btn-danger btn-sm">
                                                        <i class="fas fa-trash"></i>
                                                    </button>
                                                </form>
                                            </div>
                                        </td>
                                    </tr>
                                @empty
                                    <tr>
                                        <td colspan="8" class="text-center text-muted py-3">
                                            No hay detalles para esta factura.
                                        </td>
                                    </tr>
                                @endforelse
                            </tbody>
                            <tfoot>
                                <tr class="bg-light">
                                    <td colspan="4" class="text-right font-weight-bold">Subtotal:</td>
                                    <td class="text-right font-weight-bold">{{ \App\Helpers\ColombianDateHelper::formatCurrency($factura->detalles->sum('subtotal'), 2) }}</td>
                                    <td></td>
                                    <td></td>
                                    <td></td>
                                </tr>
                                <tr class="bg-light">
                                    <td colspan="5" class="text-right font-weight-bold">Total IVA:</td>
                                    <td class="text-right font-weight-bold">{{ \App\Helpers\ColombianDateHelper::formatCurrency($factura->detalles->sum('iva'), 2) }}</td>
                                    <td></td>
                                    <td></td>
                                </tr>
                                <tr class="bg-light">
                                    <td colspan="6" class="text-right font-weight-bold">Total a Pagar:</td>
                                    <td class="text-right font-weight-bold">{{ \App\Helpers\ColombianDateHelper::formatCurrency($factura->total_pagar, 2) }}</td>
                                    <td></td>
                                </tr>
                                <tr class="bg-light">
                                    <td colspan="6" class="text-right font-weight-bold">
                                        <i class="fas fa-list-ol mr-1"></i> Total Items Facturados:
                                    </td>
                                    <td class="text-right font-weight-bold">
                                        <span class="badge badge-primary" style="font-size: 1rem;">{{ $factura->detalles->count() }}</span>
                                    </td>
                                    <td></td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>

            <div class="mt-4 d-flex justify-content-end">
                <a href="{{ route('admin.facturas.index') }}" class="btn btn-secondary mr-2">
                    <i class="fas fa-arrow-left mr-1"></i> Volver
                </a>
                
                @if((Auth::user()->role && Auth::user()->role->nombre === 'Proveedor' && $factura->proveedor_name === Auth::user()->name) || 
                        in_array(Auth::user()->role->nombre, ['Administrador', 'Operador']))
                    <a href="{{ route('admin.facturas.edit', $factura) }}" class="btn btn-info mr-2">
                        <i class="fas fa-edit mr-1"></i> Editar Factura
                    </a>
                    <form action="{{ route('admin.facturas.destroy', $factura) }}" method="POST" class="d-inline" onsubmit="return confirm('¿Está seguro que desea eliminar esta factura?')">
                        @csrf
                        @method('DELETE')
                        <button type="submit" class="btn btn-danger">
                            <i class="fas fa-trash mr-1"></i> Eliminar Factura
                        </button>
                    </form>
                @endif
            </div>
        </div>
    </div>
    
    @push('scripts')
    <script>
        $(document).ready(function() {
            // No inicializar DataTable aquí si no es necesario (ya que no hay búsqueda/paginación en esta vista)
            // Si se quisiera añadir funcionalidades de datatable, se haría aquí:
            /*
            $('#detalles-table').DataTable({
                responsive: true,
                paging: false,
                searching: false,
                info: false,
                ordering: false,
                language: {
                    url: '//cdn.datatables.net/plug-ins/1.13.4/i18n/es-ES.json',
                }
            });
            */
        });
    </script>
    @endpush
</x-adminlte-layout> 