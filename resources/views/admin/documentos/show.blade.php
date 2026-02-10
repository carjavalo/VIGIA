@extends('layouts.app')

@section('title', 'Ver Documento')

@section('content')
<div class="container-fluid">
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h3 class="card-title">
                        <i class="fas fa-file-pdf mr-1"></i>
                        Detalles del Documento
                    </h3>
                    <div class="card-tools">
                        <a href="{{ route('admin.documentos.index') }}" class="btn btn-secondary btn-sm">
                            <i class="fas fa-arrow-left mr-1"></i> Volver
                        </a>
                    </div>
                </div>
                
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-6">
                            <table class="table table-borderless">
                                <tr>
                                    <th width="30%">Nombre:</th>
                                    <td>{{ $documento->nombre }}</td>
                                </tr>
                                <tr>
                                    <th>Descripción:</th>
                                    <td>{{ $documento->descripcion ?? 'Sin descripción' }}</td>
                                </tr>
                                <tr>
                                    <th>Tipo:</th>
                                    <td>
                                        <span class="badge badge-info">{{ $documento->tipo_documento }}</span>
                                    </td>
                                </tr>
                                <tr>
                                    <th>Tamaño:</th>
                                    <td>{{ number_format($documento->tamano / 1024, 2) }} KB</td>
                                </tr>
                                <tr>
                                    <th>Subido por:</th>
                                    <td>{{ $documento->user->name ?? ($documento->user->nombre . ' ' . $documento->user->apellido1) }}</td>
                                </tr>
                                <tr>
                                    <th>Fecha de subida:</th>
                                    <td>{{ $documento->created_at->format('d/m/Y H:i:s') }}</td>
                                </tr>
                                @if($documento->updated_at != $documento->created_at)
                                <tr>
                                    <th>Última modificación:</th>
                                    <td>{{ $documento->updated_at->format('d/m/Y H:i:s') }}</td>
                                </tr>
                                @endif
                            </table>
                        </div>
                        
                        <div class="col-md-6">
                            <div class="text-center">
                                <h5>Vista previa</h5>
                                @if(in_array(strtolower($documento->extension), ['jpg', 'jpeg', 'png', 'gif']))
                                    <img src="{{ $documento->preview_url }}" alt="{{ $documento->nombre }}" class="img-fluid" style="max-height: 300px;">
                                @elseif(strtolower($documento->extension) === 'pdf')
                                    <iframe src="{{ $documento->preview_url }}" width="100%" height="400px" frameborder="0">
                                        <p>Su navegador no soporta iframes. <a href="{{ $documento->preview_url }}" target="_blank">Haga clic aquí para ver el documento</a>.</p>
                                    </iframe>
                                @else
                                    <div class="alert alert-info">
                                        <i class="fas fa-info-circle"></i>
                                        Vista previa no disponible para este tipo de archivo.
                                    </div>
                                @endif
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="card-footer">
                    <div class="btn-group">
                        <a href="{{ $documento->preview_url }}" target="_blank" class="btn btn-info">
                            <i class="fas fa-eye mr-1"></i> Ver en nueva ventana
                        </a>
                        <a href="{{ $documento->download_url }}" download="{{ $documento->nombre }}.{{ $documento->extension }}" class="btn btn-success">
                            <i class="fas fa-download mr-1"></i> Descargar
                        </a>
                        <a href="{{ route('admin.documentos.edit', $documento) }}" class="btn btn-warning">
                            <i class="fas fa-edit mr-1"></i> Editar
                        </a>
                        
                        {{-- Botón eliminar: Solo visible para Administradores y Operadores --}}
                        @if(auth()->user()->role && auth()->user()->role->nombre !== 'Proveedor')
                            <form action="{{ route('admin.documentos.destroy', $documento) }}" method="POST" class="d-inline" onsubmit="return confirm('¿Estás seguro de que deseas eliminar este documento?');">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-danger">
                                    <i class="fas fa-trash mr-1"></i> Eliminar
                                </button>
                            </form>
                        @endif
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
