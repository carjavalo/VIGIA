<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SOAT próximo a vencer</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
            color: #333;
            max-width: 600px;
            margin: 0 auto;
            padding: 20px;
            background-color: #f4f4f4;
        }
        .container {
            background-color: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
        }
        .header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 3px solid #e74c3c;
        }
        .header h1 {
            color: #e74c3c;
            margin: 0;
            font-size: 24px;
            font-weight: bold;
        }
        .alert-box {
            background-color: #fff3cd;
            border: 1px solid #ffeaa7;
            border-radius: 8px;
            padding: 20px;
            margin: 20px 0;
            border-left: 5px solid #f39c12;
        }
        .vehicle-info {
            background-color: #f8f9fa;
            border-radius: 8px;
            padding: 20px;
            margin: 20px 0;
            border-left: 5px solid #3498db;
        }
        .vehicle-info h3 {
            color: #2c3e50;
            margin-top: 0;
            font-size: 18px;
        }
        .info-row {
            display: flex;
            justify-content: space-between;
            margin: 10px 0;
            padding: 8px 0;
            border-bottom: 1px solid #ecf0f1;
        }
        .info-label {
            font-weight: bold;
            color: #34495e;
        }
        .info-value {
            color: #2c3e50;
        }
        .warning-list {
            background-color: #fdf2e9;
            border-radius: 8px;
            padding: 20px;
            margin: 20px 0;
        }
        .warning-list h3 {
            color: #d35400;
            margin-top: 0;
            font-size: 18px;
        }
        .warning-item {
            display: flex;
            align-items: center;
            margin: 12px 0;
            padding: 8px 0;
        }
        .warning-item::before {
            content: "✅";
            margin-right: 10px;
            font-size: 16px;
        }
        .cta-section {
            background-color: #e8f5e8;
            border-radius: 8px;
            padding: 20px;
            margin: 20px 0;
            text-align: center;
            border-left: 5px solid #27ae60;
        }
        .cta-section p {
            margin: 10px 0;
            font-size: 16px;
        }
        .cta-button {
            display: inline-block;
            background-color: #27ae60;
            color: white;
            padding: 12px 25px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            margin: 10px 0;
        }
        .footer {
            text-align: center;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 2px solid #ecf0f1;
            color: #7f8c8d;
            font-size: 14px;
        }
        .footer p {
            margin: 5px 0;
        }
        .highlight {
            background-color: #fff3cd;
            padding: 2px 6px;
            border-radius: 3px;
            font-weight: bold;
        }
        .urgent {
            color: #e74c3c;
            font-weight: bold;
        }
        @media (max-width: 600px) {
            body {
                padding: 10px;
            }
            .container {
                padding: 20px;
            }
            .info-row {
                flex-direction: column;
            }
            .info-label, .info-value {
                margin: 2px 0;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <div class="header">
            <h1>🚗 SOAT Próximo a Vencer</h1>
        </div>

        <!-- Saludo personalizado -->
        <p style="font-size: 18px; margin-bottom: 20px;">
            Hola <strong>{{ $user->name }}</strong>,
        </p>

        <!-- Alerta principal -->
        <div class="alert-box">
            <p style="margin: 0; font-size: 16px;">
                <strong>⚠️ RECORDATORIO IMPORTANTE:</strong><br>
                Te recordamos que el SOAT del vehículo de placas 
                <span class="highlight">{{ $vehiculo->placa }}</span> 
                está próximo a vencer el día 
                <span class="highlight urgent">{{ $vehiculo->SOAT_Vence->format('d/m/Y') }}</span>.
            </p>
            @if($diasRestantes <= 1)
                <p style="color: #e74c3c; font-weight: bold; margin-top: 15px; font-size: 16px;">
                    🚨 ¡URGENTE! {{ $diasRestantes == 0 ? 'Vence HOY' : 'Vence MAÑANA' }}
                </p>
            @else
                <p style="color: #f39c12; font-weight: bold; margin-top: 15px; font-size: 16px;">
                    ⏰ Faltan {{ $diasRestantes }} días para el vencimiento
                </p>
            @endif
        </div>

        <!-- Información del vehículo -->
        <div class="vehicle-info">
            <h3>📋 Información del Vehículo</h3>
            <div class="info-row">
                <span class="info-label">Placa:</span>
                <span class="info-value">{{ $vehiculo->placa }}</span>
            </div>
            <div class="info-row">
                <span class="info-label">Marca:</span>
                <span class="info-value">{{ $vehiculo->marca ?? 'No especificada' }}</span>
            </div>
            <div class="info-row">
                <span class="info-label">Modelo:</span>
                <span class="info-value">{{ $vehiculo->modelo ?? 'No especificado' }}</span>
            </div>
            <div class="info-row">
                <span class="info-label">Fecha de Vencimiento SOAT:</span>
                <span class="info-value urgent">{{ $vehiculo->SOAT_Vence->format('d/m/Y') }}</span>
            </div>
        </div>

        <!-- Lista de consecuencias -->
        <div class="warning-list">
            <h3>⚠️ Es importante que lo renueves antes de la fecha de vencimiento para evitar:</h3>
            <div class="warning-item">
                Multas o sanciones por circular sin el seguro obligatorio
            </div>
            <div class="warning-item">
                La inmovilización del vehículo
            </div>
            <div class="warning-item">
                Falta de cobertura ante un accidente
            </div>
        </div>

        <!-- Call to Action -->
        <div class="cta-section">
            <p><strong>💡 ¡Renueva tu SOAT fácilmente!</strong></p>
            <p>Puedes renovarlo de forma rápida y segura en línea o en tu punto autorizado más cercano.</p>
        </div>

        <!-- Nota importante -->
        <div style="background-color: #e8f4fd; border-radius: 8px; padding: 15px; margin: 20px 0; border-left: 5px solid #3498db;">
            <p style="margin: 0; font-style: italic; color: #2c3e50;">
                👉 <strong>Si ya realizaste la renovación, por favor ignora este mensaje.</strong>
            </p>
        </div>

        <!-- Mensaje de soporte -->
        <p style="text-align: center; margin: 25px 0; font-size: 16px;">
            Ante cualquier duda, estamos a tu disposición para ayudarte con el proceso.
        </p>

        <!-- Footer -->
        <div class="footer">
            <p><strong>Gracias por su atención,</strong></p>
            <p>Sistema de Notificaciones - VEIHUV</p>
            <p style="margin-top: 15px; font-size: 12px;">
                Este es un mensaje automático, por favor no responder a este correo.
            </p>
        </div>
    </div>
</body>
</html>
