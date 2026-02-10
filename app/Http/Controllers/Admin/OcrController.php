<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Log;
use Exception;

class OcrController extends Controller
{
    /**
     * Procesar archivo PDF con OCR para extraer datos de factura
     */
    public function procesarFacturaPdf(Request $request): JsonResponse
    {
        try {
            // Aumentar tiempo de ejecución máximo para proceso OCR (5 minutos)
            set_time_limit(300);
            
            // Aumentar límite de memoria si es necesario
            ini_set('memory_limit', '512M');
            
            // Verificar configuración de API Key
            $apiKey = env('OCR_SPACE_API_KEY');
            if (!$apiKey || $apiKey === 'your_api_key_here') {
                return response()->json([
                    'success' => false,
                    'message' => 'OCR no configurado. Por favor configura OCR_SPACE_API_KEY en el archivo .env con tu clave de API de OCR.space'
                ], 400);
            }

            // Validar la solicitud
            $request->validate([
                'archivo' => 'required|file|mimes:pdf|max:5120', // 5MB máximo
                'fecha' => 'required|date',
            ]);

            $archivo = $request->file('archivo');
            $fecha = $request->input('fecha');
            
            // Log inicio del procesamiento
            Log::info('=== INICIO PROCESAMIENTO OCR ===', [
                'archivo' => $archivo->getClientOriginalName(),
                'tamaño' => $archivo->getSize(),
                'fecha' => $fecha,
                'memoria_actual' => memory_get_usage(true) / 1024 / 1024 . ' MB',
                'tiempo_inicio' => now()->toDateTimeString()
            ]);

            // Crear directorio temporal si no existe
            $directorioTemp = storage_path('app/temp/ocr');
            if (!file_exists($directorioTemp)) {
                mkdir($directorioTemp, 0755, true);
            }

            // Guardar archivo temporalmente con nombre único
            $nombreArchivo = uniqid() . '_' . $archivo->getClientOriginalName();
            $rutaCompleta = $directorioTemp . DIRECTORY_SEPARATOR . $nombreArchivo;
            
            // Mover el archivo
            $archivo->move($directorioTemp, $nombreArchivo);
            
            Log::info('Archivo guardado para OCR', [
                'ruta' => $rutaCompleta,
                'existe' => file_exists($rutaCompleta),
                'tamaño' => file_exists($rutaCompleta) ? filesize($rutaCompleta) : 0
            ]);

            // Llamar a la API de OCR.space directamente
            $resultado = $this->llamarApiOcrSpace($rutaCompleta, $apiKey);

            // Limpiar archivo temporal
            @unlink($rutaCompleta);

            // Verificar si el OCR fue exitoso
            if (!$resultado || !isset($resultado['ParsedResults'])) {
                // Determinar mensaje de error específico
                $mensajeError = 'Error al procesar el archivo PDF con OCR';
                $detallesError = [];
                
                // Verificar las últimas líneas del log para determinar el tipo de error
                $logPath = storage_path('logs/laravel.log');
                if (file_exists($logPath)) {
                    $logLines = file($logPath);
                    $ultimasLineas = array_slice($logLines, -20); // Últimas 20 líneas
                    $logReciente = implode('', $ultimasLineas);
                    
                    if (strpos($logReciente, 'Operation timed out') !== false || 
                        strpos($logReciente, 'Timeout en API de OCR.space') !== false) {
                        $mensajeError = 'Tiempo de espera agotado al procesar el archivo';
                        $detallesError = [
                            'causa_probable' => 'La API de OCR.space no responde o el archivo es demasiado grande',
                            'soluciones' => [
                                '1. Verifica que OCR_SPACE_API_KEY esté configurado correctamente en el archivo .env',
                                '2. Obtén una API Key gratuita en: https://ocr.space/ocrapi',
                                '3. Reduce el tamaño del archivo PDF (máximo recomendado: 2MB)',
                                '4. Intenta nuevamente en unos minutos si el servicio está experimentando problemas'
                            ]
                        ];
                    }
                }
                
                return response()->json([
                    'success' => false,
                    'message' => $mensajeError,
                    'detalles' => $detallesError
                ], 400);
            }

            // Extraer texto del resultado
            $textoExtraido = '';
            foreach ($resultado['ParsedResults'] as $pagina) {
                if (isset($pagina['ParsedText'])) {
                    $textoExtraido .= $pagina['ParsedText'] . "\n";
                }
            }

            // Procesar texto con Groq AI para extracción inteligente
            $datosFactura = $this->procesarConGroqAI($textoExtraido, $fecha);
            
            // Log fin exitoso del procesamiento
            Log::info('=== FIN PROCESAMIENTO OCR (EXITOSO) ===', [
                'archivo' => $archivo->getClientOriginalName(),
                'proveedor' => $datosFactura['proveedor'] ?? 'N/A',
                'numero_factura' => $datosFactura['numero_factura'] ?? 'N/A',
                'total_items' => count($datosFactura['items'] ?? []),
                'memoria_final' => memory_get_usage(true) / 1024 / 1024 . ' MB',
                'tiempo_fin' => now()->toDateTimeString()
            ]);

            return response()->json([
                'success' => true,
                'message' => 'Factura procesada exitosamente',
                'datos' => $datosFactura,
                'texto_completo' => $textoExtraido
            ]);

        } catch (Exception $e) {
            Log::error('=== ERROR EN PROCESAMIENTO OCR ===', [
                'mensaje' => $e->getMessage(),
                'archivo' => $e->getFile(),
                'linea' => $e->getLine(),
                'trace' => $e->getTraceAsString(),
                'memoria_actual' => memory_get_usage(true) / 1024 / 1024 . ' MB'
            ]);

            return response()->json([
                'success' => false,
                'message' => 'Error al procesar la factura: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * Procesar texto de factura con Groq AI para extracción inteligente
     */
    private function procesarConGroqAI(string $texto, string $fecha): array
    {
        $groqApiKey = env('GROQ_API_KEY');
        $groqModel = env('GROQ_MODEL', 'llama-3.3-70b-versatile');

        if (!$groqApiKey) {
            Log::warning('Groq API Key no configurada, usando extracción con regex');
            return $this->extraerDatosFactura($texto, $fecha);
        }

        // Preparar el prompt para Groq
        $prompt = $this->construirPromptGroq($texto);

        // Log del texto enviado a Groq (primeros 500 caracteres)
        Log::info('Texto enviado a Groq AI', [
            'longitud' => strlen($texto),
            'inicio' => substr($texto, 0, 500),
            'contiene_FMCR7658' => strpos($texto, 'FMCR7658') !== false,
            'contiene_FMCR765' => strpos($texto, 'FMCR765') !== false
        ]);

        try {
            // Llamar a Groq API
            $response = $this->llamarGroqAPI($groqApiKey, $groqModel, $prompt);

            if ($response && isset($response['choices'][0]['message']['content'])) {
                $contenido = $response['choices'][0]['message']['content'];
                
                // Log de la respuesta completa de Groq
                Log::info('Respuesta de Groq AI', [
                    'contenido' => substr($contenido, 0, 1000)
                ]);
                
                // Parsear la respuesta JSON de Groq, pasando el texto original para validación
                $datosExtraidos = $this->parsearRespuestaGroq($contenido, $texto);
                
                // Agregar fecha y texto original
                $datosExtraidos['fecha_documento'] = $fecha;
                $datosExtraidos['texto_original'] = $texto;
                
                Log::info('Datos extraídos con Groq AI', [
                    'proveedor' => $datosExtraidos['proveedor'] ?? 'No detectado',
                    'numero_factura' => $datosExtraidos['numero_factura'] ?? 'No detectado',
                    'total' => $datosExtraidos['total'] ?? 0,
                    'total_items' => count($datosExtraidos['items'] ?? [])
                ]);
                
                return $datosExtraidos;
            }
        } catch (Exception $e) {
            Log::error('Error al procesar con Groq AI: ' . $e->getMessage());
            Log::info('Fallback a extracción con regex');
        }

        // Fallback a extracción con regex si Groq falla
        return $this->extraerDatosFactura($texto, $fecha);
    }

    /**
     * Construir prompt optimizado para Groq AI
     */
    private function construirPromptGroq(string $texto): string
    {
        return <<<PROMPT
Eres un experto en procesamiento de facturas electrónicas colombianas. Analiza el siguiente texto extraído de una factura PDF y extrae EXACTAMENTE la siguiente información en formato JSON:

**INSTRUCCIONES CRÍTICAS - SIGUE EXACTAMENTE ESTOS PASOS:**

1. **PROVEEDOR (Nombre de la Empresa):**
   - Busca en la parte SUPERIOR del documento
   - El proveedor es el NOMBRE DE LA EMPRESA, ESTABLECIMIENTO o ESTACIÓN DE SERVICIO
   - Ejemplos: "ESTACIÓN DE SERVICIO LA 25", "Cadena S.A.", "Ferretería Colombia S.A.S"
   - **NO extraigas nombres de personas** como "HENRY GOMEZ MARTINEZ", "Juan Pérez", etc.
   - El nombre de la empresa usualmente contiene palabras como: "S.A.", "S.A.S", "LTDA", "ESTACIÓN", "FERRETERÍA", "ALMACÉN", etc.
   - Si hay un nombre de empresa Y un nombre de persona, extrae SOLO el nombre de la EMPRESA

2. **CÓDIGO DE FACTURA (Número Completo - CRÍTICO):**
   - Busca después de "Prefijo:", "Número:", "FACTURA ELECTRÓNICA DE VENTA"
   - **MUY IMPORTANTE:** Captura el código COMPLETO con TODOS los dígitos (mínimo 4-8 dígitos después de las letras)
   - Formatos comunes: FMCR7658, FMCR7656, FMCR7655 (4 dígitos después de FMCR)
   - **REGLA OBLIGATORIA:** Si el prefijo es "FMCR", DEBE tener 4 dígitos después (ej: FMCR7655, no FMCR765)
   - Lee TODOS los caracteres después del prefijo sin truncar
   - Ejemplo CORRECTO: "Número: FMCR7655" → extraer "FMCR7655"
   - Ejemplo INCORRECTO: "Número: FMCR7655" → extraer "FMCR765" ❌ (le faltan dígitos)
   - Si hay espacios o puntos, ignóralos: "FMCR 7655" → "FMCR7655"

3. **TOTAL:**
   - Después de "TOTAL" o "TOTAL A PAGAR" o "VALOR TOTAL"
   - Captura el número completo después del símbolo \$

4. **PLACA DEL VEHÍCULO:**
   - Busca en la PARTE INFERIOR IZQUIERDA del documento
   - Después de las palabras "PLACA", "Placa:", "VEHICULO PLACA", o similar
   - Cerca de "FIRMA Y SELLO" o al final del documento
   - Formato: 6 caracteres alfanuméricos SIN ESPACIOS (ej: ABC123, XYZ789)
   - **CRÍTICO:** Los 3 primeros caracteres SIEMPRE son LETRAS (no números)
   - Si ves "0JZ122", debe ser "OJZ122" (0→O)
   - Si ves "0KZ750", debe ser "OKZ750" (0→O)
   - Remover cualquier espacio: "ABC 123" → "ABC123"
   - **IMPORTANTE:** Esta placa se debe aplicar a TODOS los productos/items de la factura
   - Si no se encuentra placa, usar null

5. **PRODUCTOS/ITEMS:**
   - Tabla con columnas: CÓDIGO, DESCRIPCIÓN, CANTIDAD, VALOR UNITARIO, VALOR TOTAL
   - Extrae TODOS los productos listados
   - **CRÍTICO:** Cada producto debe incluir la PLACA extraída del pie de página

**EJEMPLO DE ANÁLISIS CORRECTO:**
```
Texto: "ESTACIÓN DE SERVICIO LA 25
        HENRY GOMEZ MARTINEZ
        NIT: 123456789
        FACTURA ELECTRÓNICA DE VENTA
        Prefijo: FMCR Rango: 7650 - 7700
        Número: FMCR7655"

✅ CORRECTO:
   proveedor: "ESTACIÓN DE SERVICIO LA 25" (nombre de la empresa)
   numero_factura: "FMCR7655" (4 dígitos completos después de FMCR)

❌ INCORRECTO:
   proveedor: "HENRY GOMEZ MARTINEZ" ❌ (es una persona, no la empresa)
   numero_factura: "FMCR765" ❌ (le falta 1 dígito, debe ser FMCR7655)
   numero_factura: "FMCR76" ❌ (le faltan 2 dígitos, debe ser FMCR7655)
```

**VERIFICACIÓN FINAL ANTES DE RESPONDER:**
- ¿El proveedor es un NOMBRE DE EMPRESA o de persona? → Debe ser EMPRESA
- ¿El código tiene 4 dígitos después del prefijo FMCR? → Ej: FMCR7655 (cuenta: 7-6-5-5 = 4 dígitos ✓)
- ¿La placa tiene 3 LETRAS al inicio? → Ej: OKZ122 (O-K-Z = letras ✓)

Devuelve ÚNICAMENTE un objeto JSON con esta estructura exacta (sin texto adicional):

```json
{
  "proveedor": "nombre completo del proveedor (ej: 'Cadena S.A.', 'Ferretería Colombia S.A.S')",
  "numero_factura": "código COMPLETO de la factura (ej: 'FMCR7655', 'FMCR7656', 'FMCR7658')",
  "total": 1234.56,
  "placa_vehiculo": "ABC123",
  "items": [
    {
      "codigo": "código del producto o null si no hay",
      "descripcion": "descripción completa del producto",
      "placa": "ABC123",
      "cantidad": 1.0,
      "valor_unitario": 100.00,
      "valor_total": 100.00
    }
  ]
}
```

**NOTA IMPORTANTE SOBRE LA PLACA:**
- Extrae la placa UNA VEZ del pie de página (parte inferior del documento)
- La placa SIEMPRE SIN ESPACIOS: "ABC123" NO "ABC 123"
- Los 3 primeros caracteres SIEMPRE LETRAS: Si ves "0JZ122" escribe "OJZ122"
- Copia esa MISMA placa en TODOS los items del array
- Si hay 3 productos, los 3 deben tener la misma placa exacta
- Ejemplos correctos: "ABC123", "OJZ750", "XYZ789"
- Ejemplos INCORRECTOS: "ABC 123", "0JZ122", "abc123"

**REGLAS IMPORTANTES:**
- **Proveedor:** SIEMPRE extrae el nombre de la EMPRESA, nunca nombres de personas
- **Código de factura:** Captura el número COMPLETO sin truncar - prefijo FMCR + 4 dígitos (ej: FMCR7655, FMCR7656, FMCR7658)
- Si no encuentras un dato, usa null para strings y 0 para números
- Los números deben ser float sin separadores de miles
- Extrae TODOS los productos de la tabla
- Lee TODO el texto cuidadosamente antes de responder
- NO inventes datos que no estén en el texto
- NO truncar o acortar códigos de factura
- Devuelve SOLO el JSON, sin explicaciones ni texto adicional

**VERIFICACIÓN OBLIGATORIA ANTES DE RESPONDER:**
1. ¿El proveedor es un nombre de EMPRESA? (no una persona) → Debe ser EMPRESA
2. ¿El código tiene el formato correcto? → Para FMCR debe ser: FMCR + 4 dígitos (ej: FMCR7655)
3. ¿Contaste los dígitos del código? → FMCR7655 = F-M-C-R-7-6-5-5 (4 dígitos después de FMCR ✓)
4. ¿Los datos corresponden exactamente al texto proporcionado? → Verificar contra texto original

**TEXTO DE LA FACTURA:**
$texto

Responde ÚNICAMENTE con el JSON:
PROMPT;
    }

    /**
     * Llamar a la API de Groq
     */
    private function llamarGroqAPI(string $apiKey, string $model, string $prompt): ?array
    {
        $url = 'https://api.groq.com/openai/v1/chat/completions';

        // Agregar ID único para evitar caché
        $requestId = uniqid('factura_', true);

        $data = [
            'model' => $model,
            'messages' => [
                [
                    'role' => 'system',
                    'content' => 'Eres un experto en procesamiento de facturas electrónicas colombianas. REGLAS CRÍTICAS: 1) El PROVEEDOR es el nombre de la EMPRESA/ESTABLECIMIENTO (nunca nombres de personas). 2) El CÓDIGO DE FACTURA debe tener TODOS los dígitos completos sin truncar - para prefijo FMCR debe tener exactamente 4 dígitos después (ej: FMCR7655, FMCR7656, FMCR7658). 3) Lee TODO el texto antes de responder. 4) NO truncar números. Request ID: ' . $requestId
                ],
                [
                    'role' => 'user',
                    'content' => $prompt
                ]
            ],
            'temperature' => 0.1,  // Temperatura baja para máxima precisión y seguir instrucciones
            'max_tokens' => 2000,
            'top_p' => 0.9,
            'response_format' => ['type' => 'json_object']  // Forzar respuesta JSON
        ];

        $ch = curl_init();
        curl_setopt_array($ch, [
            CURLOPT_URL => $url,
            CURLOPT_POST => true,
            CURLOPT_POSTFIELDS => json_encode($data),
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_SSL_VERIFYPEER => false,
            CURLOPT_TIMEOUT => 60,              // Aumentar timeout a 60 segundos para Groq
            CURLOPT_CONNECTTIMEOUT => 10,       // Timeout de conexión
            CURLOPT_HTTPHEADER => [
                'Authorization: Bearer ' . $apiKey,
                'Content-Type: application/json'
            ]
        ]);

        $response = curl_exec($ch);
        $httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
        $curlError = curl_error($ch);
        curl_close($ch);

        if ($curlError) {
            Log::error('Error de cURL en Groq: ' . $curlError);
            return null;
        }

        if ($httpCode !== 200) {
            Log::error('Error HTTP en Groq', ['httpCode' => $httpCode, 'response' => substr($response, 0, 500)]);
            return null;
        }

        $resultado = json_decode($response, true);
        
        if (!$resultado) {
            Log::error('No se pudo decodificar respuesta de Groq');
            return null;
        }

        return $resultado;
    }

    /**
     * Parsear respuesta JSON de Groq y validar contra texto OCR original
     */
    private function parsearRespuestaGroq(string $contenido, string $textoOriginal = ''): array
    {
        // Intentar extraer JSON si viene con texto adicional
        if (preg_match('/```json\s*(.*?)\s*```/s', $contenido, $matches)) {
            $contenido = $matches[1];
        } elseif (preg_match('/\{.*\}/s', $contenido, $matches)) {
            $contenido = $matches[0];
        }

        $datos = json_decode($contenido, true);

        if (!$datos) {
            Log::error('No se pudo parsear JSON de Groq', ['contenido' => substr($contenido, 0, 500)]);
            return [
                'proveedor' => null,
                'numero_factura' => null,
                'total' => 0,
                'items' => []
            ];
        }

        // Asegurar estructura correcta
        $placaVehiculo = $datos['placa_vehiculo'] ?? null;
        
        // Normalizar placa del vehículo
        if ($placaVehiculo) {
            $placaVehiculo = $this->normalizarPlaca($placaVehiculo);
        }
        
        $items = $datos['items'] ?? [];
        
        // Si hay placa_vehiculo pero los items no la tienen, agregarla
        if ($placaVehiculo && !empty($items)) {
            foreach ($items as &$item) {
                if (!isset($item['placa']) || empty($item['placa'])) {
                    $item['placa'] = $placaVehiculo;
                } else {
                    // Normalizar placa del item también
                    $item['placa'] = $this->normalizarPlaca($item['placa']);
                }
            }
            unset($item); // Romper referencia
        }
        
        // Obtener número de factura y validar contra texto original
        $numeroFactura = $datos['numero_factura'] ?? null;
        
        // Validar y corregir número de factura si está incompleto
        if ($numeroFactura && $textoOriginal) {
            $numeroFactura = $this->validarNumeroFactura($numeroFactura, $textoOriginal);
        }
        
        return [
            'proveedor' => $datos['proveedor'] ?? null,
            'numero_factura' => $numeroFactura,
            'total' => floatval($datos['total'] ?? 0),
            'placa_vehiculo' => $placaVehiculo,
            'items' => $items
        ];
    }
    
    /**
     * Validar y corregir número de factura buscando en texto original
     */
    private function validarNumeroFactura(?string $numeroGroq, string $textoOriginal): ?string
    {
        if (!$numeroGroq) {
            return null;
        }
        
        // Extraer prefijo (letras) del número de Groq
        preg_match('/^([A-Z]+)(\d+)$/i', $numeroGroq, $matchesGroq);
        
        if (!$matchesGroq) {
            // Si no tiene formato esperado, retornar tal cual
            return $numeroGroq;
        }
        
        $prefijoGroq = strtoupper($matchesGroq[1]); // Ej: "FMCR"
        $digitosGroq = $matchesGroq[2];              // Ej: "765"
        
        // Buscar en texto original el patrón: Prefijo seguido de dígitos
        // Patrones comunes: "Número: FMCR7655", "FMCR 7655", "FMCR7655"
        $patron = '/' . preg_quote($prefijoGroq, '/') . '\s*(\d{4,8})/i';
        
        if (preg_match($patron, $textoOriginal, $matchesTexto)) {
            $digitosTexto = $matchesTexto[1];
            
            // Si el número en texto tiene más dígitos, usar ese
            if (strlen($digitosTexto) > strlen($digitosGroq)) {
                $numeroCompleto = $prefijoGroq . $digitosTexto;
                
                Log::info('Número de factura corregido', [
                    'groq_extrajo' => $numeroGroq,
                    'texto_contiene' => $numeroCompleto,
                    'corregido_a' => $numeroCompleto
                ]);
                
                return $numeroCompleto;
            }
        }
        
        // Si no se encontró mejor opción, retornar el de Groq
        return $numeroGroq;
    }

    /**
     * Normalizar placa de vehículo:
     * - Remover espacios
     * - Los 3 primeros caracteres SIEMPRE son LETRAS (convertir 0→O, 1→I, etc.)
     * - Convertir a mayúsculas
     */
    private function normalizarPlaca(?string $placa): ?string
    {
        if (!$placa) {
            return null;
        }

        // Remover espacios y convertir a mayúsculas
        $placa = strtoupper(str_replace(' ', '', trim($placa)));

        // Si la placa tiene al menos 6 caracteres
        if (strlen($placa) >= 6) {
            // Convertir los 3 primeros caracteres: números a letras
            $primerosTres = substr($placa, 0, 3);
            $ultimosTres = substr($placa, 3);

            // Reemplazar números comunes por letras en los primeros 3 caracteres
            $primerosTres = str_replace(
                ['0', '1', '5'],
                ['O', 'I', 'S'],
                $primerosTres
            );

            $placa = $primerosTres . $ultimosTres;
        }

        return $placa;
    }

    /**
     * Extraer datos específicos de la factura del texto OCR (FALLBACK)
     */
    private function extraerDatosFactura(string $texto, string $fecha): array
    {
        $datos = [
            'fecha_documento' => $fecha,
            'numero_factura' => null,
            'proveedor' => null,
            'total' => null,
            'placa_vehiculo' => null,
            'items' => [],
            'texto_original' => $texto
        ];

        // Normalizar texto: remover espacios extras y saltos de línea múltiples
        $texto = preg_replace('/\s+/', ' ', $texto);
        $texto = preg_replace('/\n+/', "\n", $texto);

        // 1. EXTRAER PROVEEDOR (parte superior izquierda, antes de "FACTURA ELECTRÓNICA")
        $patronesProveedor = [
            '/^([A-ZÁÉÍÓÚÑ][A-Za-zÁÉÍÓÚáéíóúñÑ\s&\.\-]+?)(?:\s*(?:NIT|RUT|CC)|\s*FACTURA)/im',
            '/^(.+?)(?=\s*(?:NIT|FACTURA|ELECTR))/im',
            '/([A-ZÁÉÍÓÚÑ][A-Za-zÁÉÍÓÚáéíóúñÑ\s&]+(?:S\.A\.?S?|LTDA\.?|E\.U\.?))/',
        ];

        foreach ($patronesProveedor as $patron) {
            if (preg_match($patron, $texto, $matches)) {
                $proveedor = trim($matches[1]);
                // Limpiar el nombre del proveedor
                $proveedor = preg_replace('/\s+/', ' ', $proveedor);
                if (strlen($proveedor) > 5 && strlen($proveedor) < 100) {
                    $datos['proveedor'] = $proveedor;
                    break;
                }
            }
        }

        // 2. EXTRAER CÓDIGO DE FACTURA (debajo de "FACTURA ELECTRÓNICA DE VENTA")
        $patronesFactura = [
            '/FACTURA\s*ELECTR[ÓO]NICA\s*(?:DE\s*VENTA)?\s*[:\-]?\s*([A-Z0-9\-]+)/i',
            '/(?:FACTURA|FACT|F)\s*(?:NO|N[ÚU]M|#|:)?\s*[:\-]?\s*([A-Z0-9\-]{4,})/i',
            '/(?:N[ÚU]MERO|NO)\s*(?:DE\s*)?FACTURA\s*:?\s*([A-Z0-9\-]+)/i',
        ];

        foreach ($patronesFactura as $patron) {
            if (preg_match($patron, $texto, $matches)) {
                $datos['numero_factura'] = trim($matches[1]);
                break;
            }
        }

        // 3. EXTRAER TOTAL (después del símbolo $ en la sección de TOTAL)
        $patronesTotal = [
            '/TOTAL\s*(?:A\s*PAGAR)?\s*:?\s*\$?\s*([\d,\.]+)/i',
            '/(?:TOTAL|VALOR\s*TOTAL)\s*\$\s*([\d,\.]+)/i',
            '/\$\s*([\d,\.]+)\s*(?:TOTAL|COP)/i',
        ];

        foreach ($patronesTotal as $patron) {
            if (preg_match($patron, $texto, $matches)) {
                $datos['total'] = $this->limpiarNumero($matches[1]);
                break;
            }
        }

        // 4. EXTRAER PLACA DEL VEHÍCULO (parte inferior del documento, cerca de firma y sello)
        $patronesPlaca = [
            '/(?:PLACA|Placa)(?:\s+(?:del\s+)?(?:veh[íi]culo|vehiculo))?\s*:?\s*([A-Z0-9]{6})/i',
            '/(?:VEH[ÍI]CULO|VEHICULO)\s+(?:PLACA|Placa)\s*:?\s*([A-Z0-9]{6})/i',
            '/(?:FIRMA\s+Y\s+SELLO|FIRMA|SELLO).*?(?:PLACA|Placa)\s*:?\s*([A-Z0-9]{6})/is',
            '/\bPLACA\b\s*:?\s*([A-Z0-9]{6})\b/i',
        ];

        foreach ($patronesPlaca as $patron) {
            if (preg_match($patron, $texto, $matches)) {
                $datos['placa_vehiculo'] = strtoupper(trim($matches[1]));
                Log::info('Placa extraída', ['placa' => $datos['placa_vehiculo']]);
                break;
            }
        }

        // Si no se encontró placa con los patrones anteriores, buscar en la parte inferior del texto
        if (!$datos['placa_vehiculo']) {
            // Tomar las últimas líneas del texto (donde suele estar la placa)
            $lineasTexto = explode("\n", $texto);
            $ultimasLineas = array_slice($lineasTexto, -15); // Últimas 15 líneas
            $textoInferior = implode("\n", $ultimasLineas);
            
            // Buscar patrón de 6 caracteres alfanuméricos después de "PLACA"
            if (preg_match('/\bPLACA\b.*?([A-Z0-9]{6})\b/i', $textoInferior, $matches)) {
                $datos['placa_vehiculo'] = strtoupper(trim($matches[1]));
                Log::info('Placa extraída de parte inferior', ['placa' => $datos['placa_vehiculo']]);
            }
        }

        // 5. EXTRAER PRODUCTOS/ITEMS con CÓDIGO, DESCRIPCIÓN, CANTIDAD, VALOR UNITARIO y VALOR TOTAL
        // Buscar sección de productos (después de CÓDIGO o DESCRIPCIÓN)
        $lineas = explode("\n", $texto);
        $enSeccionProductos = false;
        
        // Log del texto para debugging
        Log::info('Texto normalizado para extracción:', ['lineas_totales' => count($lineas)]);
        
        foreach ($lineas as $i => $linea) {
            $linea = trim($linea);
            
            // Detectar inicio de sección de productos con más variaciones
            if (preg_match('/\b(?:C[ÓO]DIGO|DESCRIPCI[ÓO]N|PRODUCTO|ITEM|ART[IÍ]CULO|REF|DETALLE)\b/i', $linea)) {
                $enSeccionProductos = true;
                Log::info('Inicio de sección de productos detectado', ['linea' => $linea]);
                continue;
            }
            
            // Detectar fin de sección de productos
            if (preg_match('/\b(?:SUBTOTAL|TOTAL|OBSERVACIONES|NOTAS|FORMA\s+DE\s+PAGO|VALOR\s+EN\s+LETRAS)\b/i', $linea)) {
                $enSeccionProductos = false;
                Log::info('Fin de sección de productos', ['linea' => $linea]);
            }
            
            if ($enSeccionProductos && strlen($linea) > 5) {
                // Patrón 1: CÓDIGO DESC CANT VALOR_UNIT VALOR_TOTAL (5 columnas)
                if (preg_match('/^([A-Z0-9\-\.]+)\s+(.+?)\s+(\d+(?:[\.,]\d+)?)\s+\$?\s*([\d,\.]+)\s+\$?\s*([\d,\.]+)/i', $linea, $matches)) {
                    $datos['items'][] = [
                        'codigo' => trim($matches[1]),
                        'descripcion' => trim($matches[2]),
                        'placa' => $datos['placa_vehiculo'], // Agregar placa a cada item
                        'cantidad' => $this->limpiarNumero($matches[3]),
                        'valor_unitario' => $this->limpiarNumero($matches[4]),
                        'valor_total' => $this->limpiarNumero($matches[5])
                    ];
                    Log::info('Producto extraído (patrón 1)', ['producto' => $datos['items'][count($datos['items'])-1]]);
                }
                // Patrón 2: DESC CANT VALOR_UNIT VALOR_TOTAL (4 columnas)
                elseif (preg_match('/^(.+?)\s+(\d+(?:[\.,]\d+)?)\s+\$?\s*([\d,\.]+)\s+\$?\s*([\d,\.]+)$/i', $linea, $matches)) {
                    $descripcion = trim($matches[1]);
                    $codigo = null;
                    
                    // Intentar extraer código del inicio de la descripción
                    if (preg_match('/^([A-Z0-9\-\.]{2,15})\s+(.+)/', $descripcion, $codMatch)) {
                        $codigo = $codMatch[1];
                        $descripcion = $codMatch[2];
                    }
                    
                    if (strlen($descripcion) > 2) {
                        $datos['items'][] = [
                            'codigo' => $codigo,
                            'descripcion' => $descripcion,
                            'placa' => $datos['placa_vehiculo'], // Agregar placa a cada item
                            'cantidad' => $this->limpiarNumero($matches[2]),
                            'valor_unitario' => $this->limpiarNumero($matches[3]),
                            'valor_total' => $this->limpiarNumero($matches[4])
                        ];
                        Log::info('Producto extraído (patrón 2)', ['producto' => $datos['items'][count($datos['items'])-1]]);
                    }
                }
                // Patrón 3: Solo con valores numéricos (mínimo 3 números)
                elseif (preg_match('/(\d+(?:[\.,]\d+)?)\s+\$?\s*([\d,\.]+)\s+\$?\s*([\d,\.]+)/', $linea, $matches)) {
                    // Extraer descripción antes de los números
                    $descripcion = preg_replace('/\d+(?:[\.,]\d+)?\s+\$?\s*[\d,\.]+\s+\$?\s*[\d,\.]+.*$/', '', $linea);
                    $descripcion = trim($descripcion);
                    
                    if (strlen($descripcion) > 2 && !preg_match('/^(TOTAL|SUBTOTAL|IVA)/i', $descripcion)) {
                        $datos['items'][] = [
                            'codigo' => null,
                            'descripcion' => $descripcion,
                            'placa' => $datos['placa_vehiculo'], // Agregar placa a cada item
                            'cantidad' => $this->limpiarNumero($matches[1]),
                            'valor_unitario' => $this->limpiarNumero($matches[2]),
                            'valor_total' => $this->limpiarNumero($matches[3])
                        ];
                        Log::info('Producto extraído (patrón 3)', ['producto' => $datos['items'][count($datos['items'])-1]]);
                    }
                }
            }
        }
        
        Log::info('Total de productos extraídos', ['cantidad' => count($datos['items'])]);

        return $datos;
    }

    /**
     * Limpiar y convertir número extraído del texto
     */
    private function limpiarNumero(string $numero): float
    {
        // Remover caracteres no numéricos excepto puntos y comas
        $numero = preg_replace('/[^\d,\.]/', '', $numero);

        // Convertir formato colombiano (1.234.567,89) a formato PHP (1234567.89)
        if (strpos($numero, ',') !== false && strpos($numero, '.') !== false) {
            // Formato: 1.234.567,89
            $numero = str_replace('.', '', $numero);
            $numero = str_replace(',', '.', $numero);
        } elseif (strpos($numero, ',') !== false) {
            // Formato: 1234567,89
            $numero = str_replace(',', '.', $numero);
        }

        return floatval($numero);
    }

    /**
     * Llamar a la API de OCR.space usando cURL
     */
    private function llamarApiOcrSpace(string $rutaArchivo, string $apiKey): ?array
    {
        $url = 'https://api.ocr.space/parse/image';

        // Verificar que el archivo existe
        if (!file_exists($rutaArchivo)) {
            Log::error('Archivo no encontrado para OCR: ' . $rutaArchivo);
            return null;
        }

        // Preparar datos para enviar
        $postData = [
            'apikey' => $apiKey,
            'language' => 'spa',
            'isOverlayRequired' => 'false',
            'detectOrientation' => 'true',
            'isTable' => 'true',
            'scale' => 'true',
            'OCREngine' => '2',
            'filetype' => 'PDF',
            'file' => new \CURLFile($rutaArchivo, 'application/pdf', basename($rutaArchivo))
        ];

        // Inicializar cURL
        $ch = curl_init();
        
        // Obtener timeout de configuración o usar default
        $timeout = env('OCR_SPACE_TIMEOUT', 60);
        
        // Log de configuración antes de enviar
        Log::info('Configuración OCR antes de enviar solicitud', [
            'url' => $url,
            'apikey_length' => strlen($apiKey),
            'apikey_prefix' => substr($apiKey, 0, 3),
            'file_size' => filesize($rutaArchivo),
            'file_name' => basename($rutaArchivo),
            'timeout_configured' => $timeout,
            'php_version' => phpversion(),
            'curl_version' => curl_version()['version'] ?? 'unknown'
        ]);
        
        // Configurar opciones de cURL
        curl_setopt_array($ch, [
            CURLOPT_URL => $url,
            CURLOPT_POST => true,
            CURLOPT_POSTFIELDS => $postData,
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_SSL_VERIFYPEER => true,        // Cambiar a true para validación SSL apropiada
            CURLOPT_SSL_VERIFYHOST => 2,           // Verificar host SSL
            CURLOPT_TIMEOUT => $timeout,           // Usar timeout de .env
            CURLOPT_CONNECTTIMEOUT => 30,          // Timeout de conexión: 30 segundos
            CURLOPT_FOLLOWLOCATION => true,
            CURLOPT_MAXREDIRS => 5,
            CURLOPT_VERBOSE => false,              // Desactivar verbose para producción
            CURLOPT_HTTPHEADER => [
                'Expect:'  // Evitar problemas con Expect: 100-continue
            ]
        ]);

        // Ejecutar la solicitud
        $response = curl_exec($ch);
        $httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
        $curlError = curl_error($ch);
        $curlErrno = curl_errno($ch);

        // Log de información para debugging
        Log::info('Solicitud OCR enviada', [
            'archivo' => basename($rutaArchivo),
            'tamaño' => filesize($rutaArchivo),
            'httpCode' => $httpCode,
            'curlError' => $curlError,
            'curlErrno' => $curlErrno
        ]);

        if ($curlErrno) {
            curl_close($ch);
            
            // Mensaje específico para timeout
            if ($curlErrno == 28) {
                Log::error('Timeout en API de OCR.space: ' . $curlError . ' (errno: ' . $curlErrno . ')', [
                    'archivo' => basename($rutaArchivo),
                    'tamaño_bytes' => filesize($rutaArchivo),
                    'sugerencia' => 'Verificar configuración de API Key o reducir tamaño del archivo'
                ]);
            } else {
                Log::error('Error de cURL en OCR: ' . $curlError . ' (errno: ' . $curlErrno . ')');
            }
            return null;
        }

        curl_close($ch);

        // Verificar la respuesta
        if ($httpCode !== 200) {
            Log::error('Error HTTP en OCR', [
                'httpCode' => $httpCode,
                'response' => substr($response, 0, 500)  // Primeros 500 caracteres
            ]);
            return null;
        }

        // Decodificar JSON
        $resultado = json_decode($response, true);

        if (!$resultado) {
            Log::error('No se pudo decodificar JSON de OCR.space: ' . substr($response, 0, 500));
            return null;
        }

        // Verificar si hay error en la respuesta de la API
        if (isset($resultado['IsErroredOnProcessing']) && $resultado['IsErroredOnProcessing']) {
            $errorMsg = isset($resultado['ErrorMessage']) ? $resultado['ErrorMessage'][0] : 'Error desconocido';
            Log::error('Error en procesamiento de OCR.space: ' . $errorMsg);
            return null;
        }

        if (!isset($resultado['ParsedResults'])) {
            Log::error('Respuesta de OCR.space sin ParsedResults', ['response' => $resultado]);
            return null;
        }

        return $resultado;
    }
}
