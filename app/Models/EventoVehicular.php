<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Carbon\Carbon;

class EventoVehicular extends Model
{
    use HasFactory;

    /**
     * Nombre de la tabla asociada al modelo.
     *
     * @var string
     */
    protected $table = 'procedimientos_v';

    /**
     * Los atributos que pueden asignarse masivamente.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'placa_vehiculo',
        'fechahora_procedimiento',
        'observacion',
    ];

    /**
     * Los atributos que deben ser convertidos.
     *
     * @var array<string, string>
     */
    protected $casts = [
        'fechahora_procedimiento' => 'datetime',
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
    ];

    /**
     * Relación con el modelo Vehiculo.
     * Un evento vehicular pertenece a un vehículo.
     */
    public function vehiculo()
    {
        return $this->belongsTo(Vehiculo::class, 'placa_vehiculo', 'placa');
    }

    /**
     * Scope para filtrar por placa de vehículo.
     */
    public function scopeByPlaca($query, $placa)
    {
        if ($placa) {
            return $query->where('placa_vehiculo', 'like', "%{$placa}%");
        }
        return $query;
    }

    /**
     * Scope para filtrar por rango de fechas.
     */
    public function scopeByDateRange($query, $fechaInicio, $fechaFin)
    {
        if ($fechaInicio && $fechaFin) {
            return $query->whereBetween('fechahora_procedimiento', [
                Carbon::parse($fechaInicio)->startOfDay(),
                Carbon::parse($fechaFin)->endOfDay()
            ]);
        }
        return $query;
    }

    /**
     * Scope para filtrar por observaciones.
     */
    public function scopeByObservacion($query, $observacion)
    {
        if ($observacion) {
            return $query->where('observacion', 'like', "%{$observacion}%");
        }
        return $query;
    }

    /**
     * Accessor para formatear la fecha y hora del procedimiento en formato colombiano.
     */
    public function getFechaHoraFormateadaAttribute()
    {
        return $this->fechahora_procedimiento ?
            $this->fechahora_procedimiento->toColombianDateTimeFormat() : '';
    }

    /**
     * Accessor para obtener solo la fecha en formato colombiano.
     */
    public function getFechaFormateadaAttribute()
    {
        return $this->fechahora_procedimiento ?
            $this->fechahora_procedimiento->toColombianDateFormat() : '';
    }

    /**
     * Accessor para obtener solo la hora en formato colombiano.
     */
    public function getHoraFormateadaAttribute()
    {
        return $this->fechahora_procedimiento ?
            $this->fechahora_procedimiento->toColombianTimeFormat() : '';
    }

    /**
     * Accessor para obtener observación truncada.
     */
    public function getObservacionTruncadaAttribute()
    {
        return strlen($this->observacion) > 50 ? 
            substr($this->observacion, 0, 50) . '...' : 
            $this->observacion;
    }

    /**
     * Accessor para obtener información completa del vehículo.
     */
    public function getVehiculoCompletoAttribute()
    {
        if ($this->vehiculo) {
            return "{$this->vehiculo->marca} {$this->vehiculo->modelo}";
        }
        return 'Vehículo no encontrado';
    }

    /**
     * Scope para incluir información del vehículo en consultas.
     */
    public function scopeWithVehiculo($query)
    {
        return $query->with(['vehiculo:id,placa,marca,modelo,estado']);
    }

    /**
     * Scope para ordenar por fecha más reciente.
     */
    public function scopeRecientes($query)
    {
        return $query->orderBy('fechahora_procedimiento', 'desc');
    }

    /**
     * Validar que la fecha no sea futura.
     */
    public static function validarFechaNoFutura($fecha)
    {
        return Carbon::parse($fecha)->lte(Carbon::now());
    }

    /**
     * Obtener eventos vehiculares paginados con filtros.
     */
    public static function obtenerEventosPaginados($filtros = [], $perPage = 25)
    {
        $query = self::withVehiculo()->recientes();

        // Aplicar filtros
        if (isset($filtros['placa'])) {
            $query->byPlaca($filtros['placa']);
        }

        if (isset($filtros['fecha_inicio']) && isset($filtros['fecha_fin'])) {
            $query->byDateRange($filtros['fecha_inicio'], $filtros['fecha_fin']);
        }

        if (isset($filtros['observacion'])) {
            $query->byObservacion($filtros['observacion']);
        }

        return $query->paginate($perPage);
    }
}
