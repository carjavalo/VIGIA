<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Insumo extends Model
{
    use HasFactory;
    
    /**
     * Los atributos que son asignables masivamente.
     *
     * @var array<string>
     */
    protected $fillable = [
        'codigo',
        'nombre',
        'tipo_insumo',
        'descripcion',
        'marca',
        'costo_unitario',
        'estado',
    ];
    
    /**
     * Los atributos que deben ser convertidos.
     *
     * @var array<string, string>
     */
    protected $casts = [
        'costo_unitario' => 'decimal:2',
    ];
    
    /**
     * Obtener los detalles de factura relacionados con este insumo.
     */
    public function detallesFactura()
    {
        return $this->hasMany(DetalleFactura::class, 'cod_insumo', 'codigo');
    }
}
