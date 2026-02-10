<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Cdsmths\LaravelOcrSpace\Facades\OcrSpace;
use Cdsmths\LaravelOcrSpace\OcrSpaceOptions;

class TestOcrCommand extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'ocr:test';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Probar la configuración y funcionalidad del OCR';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        $this->info('🔍 Probando configuración de OCR...');

        // Verificar configuración
        $apiKey = config('ocr-space.api_key');
        $apiUrl = config('ocr-space.api_url');
        $timeout = config('ocr-space.timeout');

        $this->info("API Key configurada: " . ($apiKey ? 'Sí' : 'No'));
        $this->info("API URL: " . $apiUrl);
        $this->info("Timeout: " . $timeout . " segundos");

        if (!$apiKey || $apiKey === 'your_api_key_here') {
            $this->error('❌ API Key no configurada correctamente.');
            $this->info('Por favor configura OCR_SPACE_API_KEY en tu archivo .env');
            return 1;
        }

        $this->info('✅ Configuración básica correcta.');

        // Probar con una imagen de prueba simple (URL pública)
        $this->info('🧪 Probando OCR con imagen de prueba...');

        try {
            $opciones = OcrSpaceOptions::make()
                ->language('spa')
                ->isOverlayRequired(false)
                ->detectOrientation(true);

            // Usar una imagen de prueba simple con texto
            $testImageUrl = 'https://via.placeholder.com/400x200/000000/FFFFFF?text=FACTURA+123';

            $resultado = OcrSpace::parseImageUrl($testImageUrl, $opciones);

            if ($resultado && isset($resultado['ParsedResults'])) {
                $this->info('✅ OCR funcionando correctamente!');
                $this->info('Texto extraído: ' . ($resultado['ParsedResults'][0]['ParsedText'] ?? 'No se extrajo texto'));
            } else {
                $this->error('❌ Error en el procesamiento OCR');
                $this->info('Respuesta: ' . json_encode($resultado, JSON_PRETTY_PRINT));
            }

        } catch (\Exception $e) {
            $this->error('❌ Error al probar OCR: ' . $e->getMessage());
            return 1;
        }

        $this->info('🎉 Prueba de OCR completada.');
        return 0;
    }
}
