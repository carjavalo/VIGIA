<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Vehiculo extends Model
{
    use HasFactory;

    /**
     * Nombre de la tabla asociada al modelo.
     *
     * @var string
     */
    protected $table = 'vehiculoshuv';

    /**
     * Los atributos que pueden asignarse masivamente.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'placa',
        'marca',
        'modelo',
        'estado',
        'combustible',
        'tipo_vehiculo',
        'RTM_Vence',
        'SOAT_Vence',
        'serv_centro_costo',
    ];

    /**
     * Los atributos que deben ser convertidos.
     *
     * @var array<string, string>
     */
    protected $casts = [
        'RTM_Vence' => 'date',
        'SOAT_Vence' => 'date',
    ];

    /**
     * Obtener el centro de costo asociado al vehículo.
     */
    public function centroCosto()
    {
        return $this->belongsTo(CentroCosto::class, 'serv_centro_costo', 'codigo_cent_costo');
    }
}
