<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recordatorio: RTM próximo a vencer</title>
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
            border-bottom: 3px solid #dc3545;
            padding-bottom: 20px;
            margin-bottom: 30px;
        }
        .logo {
            font-size: 28px;
            font-weight: bold;
            color: #dc3545;
            margin-bottom: 10px;
        }
        .subtitle {
            color: #666;
            font-size: 16px;
        }
        .alert {
            padding: 15px;
            border-radius: 5px;
            margin: 20px 0;
            font-weight: bold;
        }
        .alert-warning {
            background-color: #fff3cd;
            border: 1px solid #ffeaa7;
            color: #856404;
        }
        .alert-danger {
            background-color: #f8d7da;
            border: 1px solid #f5c6cb;
            color: #721c24;
        }
        .alert-info {
            background-color: #d1ecf1;
            border: 1px solid #bee5eb;
            color: #0c5460;
        }
        .vehicle-details {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin: 20px 0;
            border-left: 4px solid #dc3545;
        }
        .detail-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            padding: 8px 0;
            border-bottom: 1px solid #e9ecef;
        }
        .detail-label {
            font-weight: bold;
            color: #495057;
            min-width: 140px;
        }
        .detail-value {
            color: #212529;
            flex: 1;
            text-align: right;
        }
        .time-remaining {
            background-color: #fff3cd;
            padding: 15px;
            border-radius: 8px;
            text-align: center;
            margin: 20px 0;
            border: 2px solid #ffc107;
        }
        .time-remaining.critical {
            background-color: #f8d7da;
            border-color: #dc3545;
            color: #721c24;
        }
        .benefits-list {
            background-color: #d4edda;
            padding: 20px;
            border-radius: 8px;
            margin: 20px 0;
            border-left: 4px solid #28a745;
        }
        .benefits-list h4 {
            color: #155724;
            margin-top: 0;
        }
        .benefits-list ul {
            margin: 10px 0;
            padding-left: 20px;
        }
        .benefits-list li {
            margin-bottom: 8px;
            color: #155724;
        }
        .footer {
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #dee2e6;
            text-align: center;
            color: #6c757d;
            font-size: 14px;
        }
        .btn {
            display: inline-block;
            padding: 12px 24px;
            background-color: #dc3545;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin: 10px 0;
            font-weight: bold;
        }
        .btn:hover {
            background-color: #c82333;
        }
        .important-note {
            background-color: #e2e3e5;
            padding: 15px;
            border-radius: 5px;
            border-left: 4px solid #6c757d;
            margin: 15px 0;
            font-style: italic;
        }
        @media (max-width: 600px) {
            body {
                padding: 10px;
            }
            .container {
                padding: 20px;
            }
            .detail-row {
                flex-direction: column;
            }
            .detail-value {
                text-align: left;
                margin-top: 5px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <div class="header">
            <div class="logo">🚗 Sistema VIGIA</div>
            <div class="subtitle">Sistema de Gestión de Vehículos e Insumos</div>
        </div>

        <!-- Saludo personalizado -->
        <p style="font-size: 18px; margin-bottom: 20px;">
            Hola <strong>{{ $user->name }}</strong>,
        </p>

        <!-- Mensaje principal según especificación -->
        <p style="font-size: 16px; margin-bottom: 20px;">
            Te recordamos que el RTM del vehículo de placas <strong>{{ $vehiculo->placa }}</strong> está próximo a vencer el día <strong>{{ $rtmExpirationDate }}</strong>.
        </p>

        <!-- Detalles del vehículo -->
        <div class="vehicle-details">
            <h3 style="margin-top: 0; color: #dc3545;">🚙 Detalles del Vehículo</h3>
            
            <div class="detail-row">
                <span class="detail-label">🚗 Placa:</span>
                <span class="detail-value"><strong>{{ $vehiclePlate }}</strong></span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">📅 RTM Vence:</span>
                <span class="detail-value"><strong>{{ $rtmExpirationDate }}</strong></span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">🏭 Marca:</span>
                <span class="detail-value"><strong>{{ $vehiculo->marca }}</strong></span>
            </div>

            <div class="detail-row">
                <span class="detail-label">📋 Modelo:</span>
                <span class="detail-value"><strong>{{ $vehiculo->modelo }}</strong></span>
            </div>
        </div>

        <!-- Mensaje de importancia según especificación -->
        <p style="font-size: 16px; margin-bottom: 15px;">
            Es importante que lo renueves antes de la fecha de vencimiento para evitar:
        </p>

        <!-- Lista de consecuencias -->
        <div class="benefits-list">
            <ul style="margin: 15px 0; padding-left: 20px;">
                <li style="margin-bottom: 8px;">✅ Multas o sanciones por circular sin el seguro obligatorio</li>
                <li style="margin-bottom: 8px;">✅ La inmovilización del vehículo</li>
                <li style="margin-bottom: 8px;">✅ Falta de cobertura ante un accidente</li>
            </ul>
        </div>

        <p style="font-size: 16px; margin: 20px 0;">
            Puedes renovarlo de forma rápida y segura en línea o en tu punto autorizado más cercano.
        </p>

        <!-- Nota importante -->
        <div class="important-note" style="background-color: #e8f4fd; border-radius: 8px; padding: 15px; margin: 20px 0; border-left: 5px solid #3498db;">
            <p style="margin: 0; font-style: italic; color: #2c3e50;">
                <strong>👉 Si ya realizaste la renovación, por favor ignora este mensaje.</strong>
            </p>
        </div>

        <p style="font-size: 16px; margin: 20px 0;">
            Ante cualquier duda, estamos a tu disposición para ayudarte con el proceso.
        </p>

        <!-- Footer -->
        <div class="footer">
            <p><strong>Gracias por tu atención,</strong></p>
            <p><strong>[Sistema de Notificaciones]</strong></p>
            <hr style="margin: 15px 0; border: none; border-top: 1px solid #dee2e6;">
            <p>Este es un mensaje automático, por favor no responda a este correo.</p>
            <p>Si tiene alguna pregunta, contacte al administrador del sistema.</p>
            <p style="font-size: 12px; color: #adb5bd;">
                Enviado el {{ \App\Helpers\ColombianDateHelper::formatDateTime(now('America/Bogota')) }} (Hora de Colombia)
            </p>
        </div>
    </div>
</body>
</html>
