<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Chat extends Model
{
    protected $table = 'Chat';
    public $timestamps = false;

    protected $fillable = [
        'contenido',
        'fecha_envio',
        'estado_lectura',
        'emisor_ci',
        'receptor_ci',
    ];

    protected $casts = [
        'estado_lectura' => 'boolean',
    ];

    public function emisor()
    {
        return $this->belongsTo(Usuario::class, 'emisor_ci', 'ci');
    }

    public function receptor()
    {
        return $this->belongsTo(Usuario::class, 'receptor_ci', 'ci');
    }
}
