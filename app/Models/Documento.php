<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Documento extends Model
{
    use HasFactory;
    
    /**
     * Los atributos que son asignables masivamente.
     *
     * @var array
     */
    protected $fillable = [
        'nombre',
        'descripcion',
        'tipo_documento',
        'ruta_archivo',
        'extension',
        'tamano',
        'user_id',
    ];

    /**
     * Obtiene el usuario que cargó el documento.
     */
    public function user()
    {
        return $this->belongsTo(User::class);
    }
    
    /**
     * Obtiene la URL para la vista previa del documento.
     */
    public function getPreviewUrlAttribute()
    {
        return route('admin.documentos.preview', $this->id);
    }
    
    /**
     * Obtiene la URL para descargar el documento.
     */
    public function getDownloadUrlAttribute()
    {
        return asset('storage/' . $this->ruta_archivo);
    }
}
