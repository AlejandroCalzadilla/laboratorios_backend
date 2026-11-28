<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class HorarioLaboratorio extends Model
{
    protected $table = 'horario_laboratorio';
    public $timestamps = false;

    protected $fillable = [
        'dia_semana',
        'hora_inicio',
        'hora_fin',
        'grupo_periodo_id',
        'laboratorio_id',
    ];

    public function grupoPeriodo()
    {
        return $this->belongsTo(GrupoPeriodo::class, 'grupo_periodo_id');
    }

    public function laboratorio()
    {
        return $this->belongsTo(Laboratorio::class, 'laboratorio_id');
    }
}

