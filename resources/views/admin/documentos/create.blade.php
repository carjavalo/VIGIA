<x-adminlte-layout>
    <x-slot name="header">
        <h1 class="m-0">{{ __('Subir Nuevo Documento') }}</h1>
    </x-slot>

    <x-slot name="breadcrumb">
        <li class="breadcrumb-item"><a href="{{ route('admin.documentos.index') }}">Gestión de Documentos</a></li>
        <li class="breadcrumb-item active">Subir Nuevo Documento</li>
    </x-slot>

    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">Formulario de Subida</h3>
                </div>
                <div class="card-body">
                    <form action="{{ route('admin.documentos.store') }}" method="POST" enctype="multipart/form-data">
                        @csrf

                        <div class="form-group">
                            <label for="nombre">Nombre del documento</label>
                            <input type="text" name="nombre" id="nombre" value="{{ old('nombre') }}" class="form-control @error('nombre') is-invalid @enderror" required>
                            @error('nombre')
                                <span class="invalid-feedback" role="alert">{{ $message }}</span>
                            @enderror
                        </div>

                        <div class="form-group">
                            <label for="descripcion">Descripción (opcional)</label>
                            <textarea name="descripcion" id="descripcion" rows="3" class="form-control @error('descripcion') is-invalid @enderror">{{ old('descripcion') }}</textarea>
                            @error('descripcion')
                                <span class="invalid-feedback" role="alert">{{ $message }}</span>
                            @enderror
                        </div>

                        <div class="form-group">
                            <label for="archivo">Archivo (PDF, imágenes, Word, Excel - Máx. 10MB)</label>
                            <div class="input-group">
                                <div class="custom-file">
                                    <input type="file" name="archivo" id="archivo" class="custom-file-input @error('archivo') is-invalid @enderror" required>
                                    <label class="custom-file-label" for="archivo">Seleccionar archivo</label>
                                </div>
                            </div>
                            <small class="form-text text-muted">Formatos permitidos: PDF, JPG, PNG, GIF, DOC, DOCX, XLS, XLSX</small>
                            @error('archivo')
                                <span class="text-danger">{{ $message }}</span>
                            @enderror
                        </div>

                        <div class="form-group text-right mt-4">
                            <a href="{{ route('admin.documentos.index') }}" class="btn btn-secondary">
                                <i class="fas fa-times mr-1"></i> Cancelar
                            </a>
                            <button type="submit" class="btn btn-primary ml-2">
                                <i class="fas fa-upload mr-1"></i> Subir Documento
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
                $(this).next('.custom-file-label').addClass("selected").html(fileName);
            });
        });
    </script>
    @endpush
</x-adminlte-layout> 