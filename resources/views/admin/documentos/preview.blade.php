<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ $documento->nombre }} - Vista previa</title>
    <link href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css" rel="stylesheet">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/pdf.js/2.11.338/pdf.min.js"></script>
    <style>
        .pdf-container { 
            height: calc(100vh - 100px); 
            width: 100%; 
            overflow: hidden;
        }
        .pdf-viewer {
            width: 100%;
            height: 100%;
            border: none;
        }
    </style>
</head>
<body class="bg-gray-100">
    <div class="container mx-auto p-4">
        <div class="bg-white rounded-lg shadow-lg">
            <div class="p-4 border-b flex justify-between items-center">
                <h1 class="text-xl font-semibold">{{ $documento->nombre }}</h1>
                <div class="space-x-2">
                    <a href="{{ $documento->download_url }}" download="{{ $documento->nombre }}.{{ $documento->extension }}" class="bg-green-500 hover:bg-green-700 text-white py-1 px-4 rounded inline-flex items-center">
                        <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4"></path>
                        </svg>
                        Descargar
                    </a>
                    <a href="{{ route('admin.documentos.index') }}" class="bg-gray-500 hover:bg-gray-700 text-white py-1 px-4 rounded inline-flex items-center">
                        <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"></path>
                        </svg>
                        Volver
                    </a>
                </div>
            </div>
            <div class="p-0 bg-gray-100 pdf-container">
                <!-- Método primario usando object -->
                <object class="pdf-viewer" data="{{ asset('storage/' . $documento->ruta_archivo) }}" type="application/pdf">
                    <!-- Método alternativo si object no funciona -->
                    <embed class="pdf-viewer" src="{{ asset('storage/' . $documento->ruta_archivo) }}" type="application/pdf">
                        <p>Tu navegador no puede mostrar el PDF. Puedes <a href="{{ $documento->download_url }}" download="{{ $documento->nombre }}.{{ $documento->extension }}">descargarlo aquí</a>.</p>
                    </embed>
                </object>
            </div>
        </div>
    </div>
</body>
</html> 