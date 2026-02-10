<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Detalles del Insumo') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.insumos.index') }}">Administración de Insumos</a></li>
        <li class="breadcrumb-item active">Detalles</li>
    </x-slot>

    <div class="row">
        <div class="col-md-12">
            <div class="card card-primary card-outline">
                <div class="card-header">
                    <h3 class="card-title">Información del Insumo: {{ $insumo->nombre }} ({{ $insumo->codigo }})</h3>
                    <div class="card-tools">
                        <a href="{{ route('admin.insumos.edit', $insumo) }}" class="btn btn-info btn-sm mr-2">
                            <i class="fas fa-edit mr-1"></i> Editar
                        </a>
                        <a href="{{ route('admin.insumos.index') }}" class="btn btn-secondary btn-sm">
                            <i class="fas fa-arrow-left mr-1"></i> Volver
                        </a>
                    </div>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-6">
                            <p><strong>Código:</strong> {{ $insumo->codigo }}</p>
                            <p><strong>Nombre:</strong> {{ $insumo->nombre }}</p>
                            <p><strong>Tipo de Insumo:</strong> {{ $insumo->tipo_insumo }}</p>
                            <p><strong>Marca:</strong> {{ $insumo->marca ?? 'N/A' }}</p>
                        </div>
                        <div class="col-md-6">
                            <p><strong>Costo Unitario:</strong> ${{ number_format($insumo->costo_unitario, 0, ',', '.') }}</p>
                            <p><strong>Estado:</strong> 
                                <span class="badge {{ $insumo->estado == 'Activo' ? 'badge-success' : 'badge-danger' }}">
                                    {{ $insumo->estado }}
                                </span>
                            </p>
                            <p><strong>Fecha de creación:</strong> {{ $insumo->created_at->format('d/m/Y H:i') }}</p>
                            <p><strong>Última actualización:</strong> {{ $insumo->updated_at->format('d/m/Y H:i') }}</p>
                        </div>
                        <div class="col-md-12 mt-3">
                            <p><strong>Descripción:</strong></p>
                            <p>{{ $insumo->descripcion ?? 'No hay descripción disponible.' }}</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</x-adminlte-layout> 