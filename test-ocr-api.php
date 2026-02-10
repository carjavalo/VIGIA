<?php

/**
 * Script de prueba para verificar API Key de OCR.space
 * Ejecutar: php test-ocr-api.php
 */

echo "=== TEST DE API KEY DE OCR.SPACE ===\n\n";

// Cargar configuración
$apiKey = 'K85474904788957';
echo "API Key: {$apiKey}\n\n";

// URL de prueba - imagen simple de texto
$testImageUrl = 'https://api.ocr.space/Content/Images/receipt-ocr-original.jpg';

echo "Enviando solicitud de prueba a OCR.space...\n";
echo "Imagen de prueba: {$testImageUrl}\n\n";

// Preparar datos
$postData = [
    'apikey' => $apiKey,
    'url' => $testImageUrl,
    'language' => 'spa',
    'isOverlayRequired' => 'false',
    'OCREngine' => '2'
];

// Inicializar cURL
$ch = curl_init();
curl_setopt_array($ch, [
    CURLOPT_URL => 'https://api.ocr.space/parse/image',
    CURLOPT_POST => true,
    CURLOPT_POSTFIELDS => $postData,
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_SSL_VERIFYPEER => false,
    CURLOPT_TIMEOUT => 30,
    CURLOPT_CONNECTTIMEOUT => 10
]);

echo "Esperando respuesta...\n";
$response = curl_exec($ch);
$httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
$curlError = curl_error($ch);
$curlErrno = curl_errno($ch);
curl_close($ch);

echo "\n=== RESULTADO ===\n";
echo "HTTP Code: {$httpCode}\n";
echo "cURL Error: " . ($curlError ?: 'Ninguno') . "\n";
echo "cURL Errno: {$curlErrno}\n\n";

if ($httpCode === 200) {
    echo "✅ La API Key parece VÁLIDA\n";
    $result = json_decode($response, true);
    
    if (isset($result['IsErroredOnProcessing']) && $result['IsErroredOnProcessing']) {
        echo "❌ Error en procesamiento: " . ($result['ErrorMessage'][0] ?? 'Desconocido') . "\n";
    } elseif (isset($result['ParsedResults'])) {
        echo "✅ OCR procesado exitosamente\n";
        echo "Texto extraído (primeros 100 caracteres):\n";
        echo substr($result['ParsedResults'][0]['ParsedText'] ?? '', 0, 100) . "...\n";
    }
} elseif ($httpCode === 401 || $httpCode === 403) {
    echo "❌ API Key INVÁLIDA o SIN PERMISOS\n";
    echo "Necesitas obtener una nueva API Key en: https://ocr.space/ocrapi\n";
} elseif ($httpCode === 0) {
    echo "❌ NO HAY RESPUESTA del servidor OCR.space\n";
    echo "Posibles causas:\n";
    echo "  1. La API Key es inválida y el servidor rechazó la conexión\n";
    echo "  2. Problemas de firewall o conectividad\n";
    echo "  3. El servicio OCR.space está temporalmente fuera de servicio\n";
} else {
    echo "⚠️  Código HTTP inesperado: {$httpCode}\n";
}

echo "\nRespuesta completa (primeros 500 caracteres):\n";
echo substr($response, 0, 500) . "\n";

echo "\n=== FIN DEL TEST ===\n";
