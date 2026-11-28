<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Notificacion extends Model
{
    protected $table = 'Notificacion';
    public $timestamps = false;

    protected $fillable = [
        'titulo',
        'mensaje',
        'fecha_envio',
    ];

    public function usuarios()
    {
        return $this->belongsToMany(Usuario::class, 'Notificacion_usuario', 'notificacion_id', 'usuario_ci')
            ->withPivot('leida');
    }
}

