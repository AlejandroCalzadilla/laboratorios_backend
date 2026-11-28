<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class AsistenciaAuxiliar extends Model
{
    protected $table = 'Asistencia_auxiliar';
    public $timestamps = false;

    protected $fillable = [
        'fecha',
        'hora_entrada',
        'hora_salida',
        'lat',
        'long',
        'estado',
        'observacion',
        'auxiliar_ci',
    ];

    public function auxiliar()
    {
        return $this->belongsTo(Usuario::class, 'auxiliar_ci', 'ci');
    }
}

