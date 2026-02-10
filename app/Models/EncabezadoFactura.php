<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class EncabezadoFactura extends Model
{
    use HasFactory;
    
    protected $table = 'encabezado_factura';
    
    protected $fillable = [
        'codigo_factura',
        'proveedor_name',
        'fecha',
        'proveedor_tel',
        'recibio_cliente',
        'total_pagar',
        'pdf_url',
    ];
    
    protected $casts = [
        'fecha' => 'datetime',
        'total_pagar' => 'decimal:2',
    ];
    
    public function proveedor()
    {
        return $this->belongsTo(User::class, 'proveedor_name', 'name');
    }
    
    public function cliente()
    {
        return $this->belongsTo(User::class, 'recibio_cliente', 'name');
    }
    
    /**
     * Obtener los detalles asociados a esta factura.
     */
    public function detalles()
    {
        return $this->hasMany(DetalleFactura::class, 'cod_factura', 'codigo_factura');
    }
} 