<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recordatorio de Procedimiento - Sistema VIGIA</title>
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
            border-bottom: 3px solid #007bff;
            padding-bottom: 20px;
            margin-bottom: 30px;
        }
        .logo {
            font-size: 28px;
            font-weight: bold;
            color: #007bff;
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
        .procedure-details {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin: 20px 0;
            border-left: 4px solid #007bff;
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
            background-color: #e3f2fd;
            padding: 15px;
            border-radius: 8px;
            text-align: center;
            margin: 20px 0;
            border: 2px solid #2196f3;
        }
        .time-remaining.overdue {
            background-color: #ffebee;
            border-color: #f44336;
            color: #c62828;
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
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin: 10px 0;
            font-weight: bold;
        }
        .btn:hover {
            background-color: #0056b3;
        }
        .observations {
            background-color: #fff9c4;
            padding: 15px;
            border-radius: 5px;
            border-left: 4px solid #ffc107;
            margin: 15px 0;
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
        <h2>Hola {{ $user->primer_nombre }} {{ $user->primer_apellido }},</h2>

        <!-- Mensaje de recordatorio -->
        <div class="alert 
            @if($reminderType === '2_days_before') alert-info
            @elseif($reminderType === '1_day_before') alert-warning  
            @elseif($reminderType === 'same_day') alert-danger
            @elseif($reminderType === '1_day_after') alert-danger
            @else alert-info @endif">
            {{ $reminderMessage }}
        </div>

        <!-- Tiempo restante -->
        <div class="time-remaining @if($reminderType === '1_day_after') overdue @endif">
            <strong>⏰ {{ $timeRemaining }}</strong>
        </div>

        <!-- Detalles del procedimiento -->
        <div class="procedure-details">
            <h3 style="margin-top: 0; color: #007bff;">📋 Detalles del Procedimiento</h3>
            
            <div class="detail-row">
                <span class="detail-label">🚗 Vehículo:</span>
                <span class="detail-value"><strong>{{ $vehiclePlate }}</strong></span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">📅 Fecha y Hora:</span>
                <span class="detail-value"><strong>{{ $procedureDate }}</strong></span>
            </div>
            
            <div class="detail-row">
                <span class="detail-label">📋 ID Procedimiento:</span>
                <span class="detail-value"><strong>#{{ $procedure->id }}</strong></span>
            </div>
        </div>

        <!-- Observaciones si existen -->
        @if($observations)
        <div class="observations">
            <h4 style="margin-top: 0; color: #856404;">📝 Observaciones:</h4>
            <p style="margin-bottom: 0;">{{ $observations }}</p>
        </div>
        @endif

        <!-- Botón de acción -->
        <div style="text-align: center; margin: 30px 0;">
            <a href="{{ config('app.url') }}/eventos-vehiculares" class="btn">
                Ver Detalles del Procedimiento
            </a>
        </div>

        <!-- Footer -->
        <div class="footer">
            <p><strong>Sistema VIGIA</strong> - Gestión de Vehículos e Insumos</p>
            <p>Este es un mensaje automático, por favor no responda a este correo.</p>
            <p>Si tiene alguna pregunta, contacte al administrador del sistema.</p>
            <hr style="margin: 15px 0; border: none; border-top: 1px solid #dee2e6;">
            <p style="font-size: 12px; color: #adb5bd;">
                Enviado el {{ \App\Helpers\ColombianDateHelper::formatDateTime(now('America/Bogota')) }} (Hora de Colombia)
            </p>
        </div>
    </div>
</body>
</html>
