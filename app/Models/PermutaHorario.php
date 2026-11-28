<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class PermutaHorario extends Model
{
    protected $table = 'Permuta_horario';
    public $timestamps = false;

    protected $fillable = [
        'fecha_solicitud',
        'fecha_permuta',
        'motivo',
        'estado',
        'horario_origen_id',
        'horario_destino_id',
    ];

    public function horarioOrigen()
    {
        return $this->belongsTo(HorarioAuxiliar::class, 'horario_origen_id');
    }

    public function horarioDestino()
    {
        return $this->belongsTo(HorarioAuxiliar::class, 'horario_destino_id');
    }
}

