<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Editar Documento') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.documentos.index') }}">Gestión de Documentos</a></li>
        <li class="breadcrumb-item active">Editar Documento</li>
    </x-slot>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Formulario de Edición</h3>
                </div>
                <div class="card-body">
                    <form action="{{ route('admin.documentos.update', $documento->id) }}" method="POST" enctype="multipart/form-data">
                        @csrf
                        @method('PUT')

                        <div class="form-group">
                            <label for="nombre">Nombre del documento</label>
                            <input type="text" name="nombre" id="nombre" value="{{ old('nombre', $documento->nombre) }}" class="form-control @error('nombre') is-invalid @enderror" required>
                            @error('nombre')
                                <span class="invalid-feedback" role="alert">{{ $message }}</span>
                            @enderror
                        </div>

                        <div class="form-group">
                            <label for="descripcion">Descripción (opcional)</label>
                            <textarea name="descripcion" id="descripcion" rows="3" class="form-control @error('descripcion') is-invalid @enderror">{{ old('descripcion', $documento->descripcion) }}</textarea>
                            @error('descripcion')
                                <span class="invalid-feedback" role="alert">{{ $message }}</span>
                            @enderror
                        </div>

                        <div class="form-group">
                            <label>Archivo actual</label>
                            <div class="d-flex align-items-center p-2 border rounded">
                                <div class="mr-3">
                                    @if($documento->tipo_documento == 'PDF')
                                        <i class="far fa-file-pdf text-danger fa-2x"></i>
                                    @elseif($documento->tipo_documento == 'Imagen')
                                        <i class="far fa-file-image text-info fa-2x"></i>
                                    @elseif($documento->tipo_documento == 'Word')
                                        <i class="far fa-file-word text-primary fa-2x"></i>
                                    @elseif($documento->tipo_documento == 'Excel')
                                        <i class="far fa-file-excel text-success fa-2x"></i>
                                    @else
                                        <i class="far fa-file text-secondary fa-2x"></i>
                                    @endif
                                </div>
                                <div>
                                    <div>{{ $documento->nombre }}.{{ $documento->extension }}</div>
                                    <div class="text-muted">
                                        <small>
                                            <span class="badge badge-{{ $documento->tipo_documento == 'PDF' ? 'danger' : ($documento->tipo_documento == 'Imagen' ? 'info' : ($documento->tipo_documento == 'Excel' ? 'success' : ($documento->tipo_documento == 'Word' ? 'primary' : 'secondary'))) }}">
                                                {{ $documento->tipo_documento }}
                                            </span>
                                            <span class="ml-2">{{ $documento->tamano }} KB</span>
                                        </small>
                                    </div>
                                </div>
                                <div class="ml-auto">
                                    <a href="{{ $documento->preview_url }}" target="_blank" class="btn btn-sm btn-info">
                                        <i class="fas fa-eye"></i> Ver documento
                                    </a>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="archivo">Reemplazar archivo (opcional)</label>
                            <div class="input-group">
                                <div class="custom-file">
                                    <input type="file" name="archivo" id="archivo" class="custom-file-input @error('archivo') is-invalid @enderror">
                                    <label class="custom-file-label" for="archivo">Seleccionar archivo</label>
                                </div>
                            </div>
                            <small class="form-text text-muted">Formatos permitidos: PDF, JPG, PNG, GIF, DOC, DOCX, XLS, XLSX - Máx. 10MB</small>
                            <small class="form-text text-muted">Dejar en blanco para mantener el archivo actual</small>
                            @error('archivo')
                                <span class="text-danger">{{ $message }}</span>
                            @enderror
                        </div>

                        <div class="form-group text-right mt-4">
                            <a href="{{ route('admin.documentos.index') }}" class="btn btn-secondary">
                                <i class="fas fa-arrow-left mr-1"></i> Cancelar
                            </a>
                            <button type="submit" class="btn btn-primary ml-2">
                                <i class="fas fa-save mr-1"></i> Actualizar Documento
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    @push('scripts')
    <script>
        $(document).ready(function () {
            // Actualizar el nombre del archivo seleccionado
            $('input[type="file"]').on('change', function() {
                var fileName = $(this).val().split('\\').pop();
                if (fileName) {
                    $(this).next('.custom-file-label').addClass("selected").html(fileName);
                } else {
                    $(this).next('.custom-file-label').removeClass("selected").html("Seleccionar archivo");
                }
            });
        });
    </script>
    @endpush
</x-adminlte-layout> 