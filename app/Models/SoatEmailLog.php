<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class SoatEmailLog extends Model
{
    use HasFactory;

    /**
     * Nombre de la tabla asociada al modelo.
     *
     * @var string
     */
    protected $table = 'soat_email_logs';

    /**
     * Los atributos que pueden asignarse masivamente.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'placa_vehiculo',
        'user_id',
        'soat_vence',
        'fecha_envio',
        'dias_antes_vencimiento',
        'estado_envio',
        'mensaje_error',
    ];

    /**
     * Los atributos que deben ser convertidos.
     *
     * @var array<string, string>
     */
    protected $casts = [
        'soat_vence' => 'date',
        'fecha_envio' => 'date',
        'dias_antes_vencimiento' => 'integer',
    ];

    /**
     * Obtener el vehículo asociado al log.
     */
    public function vehiculo()
    {
        return $this->belongsTo(Vehiculo::class, 'placa_vehiculo', 'placa');
    }

    /**
     * Obtener el usuario asociado al log.
     */
    public function user()
    {
        return $this->belongsTo(User::class);
    }

    /**
     * Verificar si ya se envió un email para un vehículo, usuario y día específico.
     *
     * @param string $placa
     * @param int $userId
     * @param string $fecha
     * @param int $diasAntes
     * @return bool
     */
    public static function yaEnviado(string $placa, int $userId, string $fecha, int $diasAntes): bool
    {
        return self::where('placa_vehiculo', $placa)
            ->where('user_id', $userId)
            ->where('fecha_envio', $fecha)
            ->where('dias_antes_vencimiento', $diasAntes)
            ->where('estado_envio', 'enviado')
            ->exists();
    }
}
