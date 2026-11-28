<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Bitacora extends Model
{
    protected $table = 'bitacora';
    public $timestamps = false;

    protected $fillable = [
        'fecha',
        'hora',
        'tipo_evento',
        'direccion_ip',
        'usuario_ci',
    ];

    public function usuario()
    {
        return $this->belongsTo(Usuario::class, 'usuario_ci', 'ci');
    }
}
