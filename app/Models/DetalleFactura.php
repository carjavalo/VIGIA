<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class DetalleFactura extends Model
{
    use HasFactory;

    /**
     * Nombre de la tabla asociada al modelo.
     *
     * @var string
     */
    protected $table = 'deta_factura';

    /**
     * Atributos que son asignables masivamente.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'cod_factura',
        'cod_insumo',
        'placa_vehiculo',
        'cantidad',
        'valor_unit',
        'total_parcial',
        'iva',
        'subtotal',
    ];

    /**
     * Los atributos que deben ser convertidos.
     *
     * @var array<string, string>
     */
    protected $casts = [
        'cantidad' => 'decimal:3',
        'valor_unit' => 'decimal:2',
        'total_parcial' => 'decimal:2',
        'iva' => 'decimal:2',
        'subtotal' => 'decimal:2',
    ];

    /**
     * Accesor para obtener el precio del detalle
     * 
     * @return float
     */
    public function getPrecioAttribute()
    {
        return $this->valor_unit;
    }

    /**
     * Nota: El accessor getSubtotalAttribute() fue eliminado
     * para permitir que Laravel use el valor real del campo 'subtotal'
     * almacenado en la base de datos, el cual considera descuentos
     * del 19% para productos con IVA y otros cálculos complejos.
     */

    /**
     * Obtener la factura asociada al detalle.
     */
    public function encabezadoFactura()
    {
        return $this->belongsTo(EncabezadoFactura::class, 'cod_factura', 'codigo_factura');
    }
    
    /**
     * Alias para encabezadoFactura()
     * Esta relación devuelve el mismo resultado que encabezadoFactura()
     */
    public function encabezado()
    {
        return $this->encabezadoFactura();
    }

    /**
     * Obtener el insumo asociado al detalle.
     */
    public function insumo()
    {
        return $this->belongsTo(Insumo::class, 'cod_insumo', 'codigo');
    }

    /**
     * Obtener el vehículo asociado al detalle.
     */
    public function vehiculo()
    {
        return $this->belongsTo(Vehiculo::class, 'placa_vehiculo', 'placa');
    }
}
