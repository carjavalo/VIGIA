<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Gestión de Documentos') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item active">Gestión de Documentos</li>
    </x-slot>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Listado de Documentos</h3>
                    <div class="card-tools">
                        <a href="{{ route('admin.documentos.create') }}" class="btn btn-primary">
                            <i class="fas fa-plus mr-1"></i> Subir Nuevo Documento
                        </a>
                    </div>
                </div>
                <div class="card-body">
                    @if(session('success'))
                        <div class="alert alert-success alert-dismissible">
                            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">×</button>
                            <h5><i class="icon fas fa-check"></i> ¡Éxito!</h5>
                            {{ session('success') }}
                        </div>
                    @endif
                    
                    @if(session('error'))
                        <div class="alert alert-danger alert-dismissible">
                            <button type="button" class="close" data-dismiss="alert" aria-hidden="true">×</button>
                            <h5><i class="icon fas fa-ban"></i> ¡Error!</h5>
                            {{ session('error') }}
                        </div>
                    @endif

                    <div class="table-responsive">
                        <table id="documentos-table" class="table table-bordered table-striped dataTable">
                            <thead>
                                <tr>
                                    <th>Nombre</th>
                                    <th>Descripción</th>
                                    <th>Tipo</th>
                                    <th>Tamaño</th>
                                    <th>Subido por</th>
                                    <th>Fecha</th>
                                    <th style="width: 15%;">Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                @forelse($documentos as $documento)
                                <tr>
                                    <td>{{ $documento->nombre }}</td>
                                    <td>{{ Str::limit($documento->descripcion, 50) }}</td>
                                    <td>
                                        <span class="badge badge-{{ $documento->tipo_documento == 'PDF' ? 'danger' : ($documento->tipo_documento == 'Imagen' ? 'info' : ($documento->tipo_documento == 'Excel' ? 'success' : ($documento->tipo_documento == 'Word' ? 'primary' : 'secondary'))) }}">
                                            {{ $documento->tipo_documento }}
                                        </span>
                                    </td>
                                    <td>{{ $documento->tamano }} KB</td>
                                    <td>{{ $documento->user->name ?? ($documento->user->nombre . ' ' . $documento->user->apellido1) }}</td>
                                    <td>{{ $documento->created_at->format('d/m/Y H:i') }}</td>
                                    <td>
                                        <div class="btn-group">
                                            {{-- Acciones permitidas para todos los roles --}}
                                            <a href="{{ $documento->preview_url }}" target="_blank" class="btn btn-info btn-sm" title="Ver documento">
                                                <i class="fas fa-eye"></i>
                                            </a>
                                            <a href="{{ $documento->download_url }}" download="{{ $documento->nombre }}.{{ $documento->extension }}" class="btn btn-success btn-sm" title="Descargar documento">
                                                <i class="fas fa-download"></i>
                                            </a>
                                            <a href="{{ route('admin.documentos.edit', $documento->id) }}" class="btn btn-warning btn-sm" title="Editar documento">
                                                <i class="fas fa-edit"></i>
                                            </a>

                                            {{-- Botón eliminar: Solo visible para Administradores y Operadores --}}
                                            @if(auth()->user()->role && auth()->user()->role->nombre !== 'Proveedor')
                                                <form action="{{ route('admin.documentos.destroy', $documento->id) }}" method="POST" onsubmit="return confirm('¿Estás seguro de que deseas eliminar este documento?');" class="d-inline">
                                                    @csrf
                                                    @method('DELETE')
                                                    <button type="submit" class="btn btn-danger btn-sm" title="Eliminar documento">
                                                        <i class="fas fa-trash"></i>
                                                    </button>
                                                </form>
                                            @endif
                                        </div>
                                    </td>
                                </tr>
                                @empty
                                <tr>
                                    <td colspan="7" class="text-center">No hay documentos disponibles</td>
                                </tr>
                                @endforelse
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
            $('#documentos-table').DataTable({
                responsive: true,
                autoWidth: false,
                language: {
                    url: '{{ asset('js/datatables/i18n/es-ES.json') }}',
                },
                columnDefs: [
                    { orderable: false, targets: 6 }
                ],
                order: [[5, 'desc']] // Ordenar por fecha de forma descendente
            });
        });
    </script>
    @endpush
</x-adminlte-layout> 