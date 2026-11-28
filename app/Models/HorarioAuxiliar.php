<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class HorarioAuxiliar extends Model
{
    protected $table = 'horario_auxiliares';
    public $timestamps = false;

    protected $fillable = [
        'dia_semana',
        'hora_inicio',
        'hora_fin',
        'lat',
        'long',
        'auxiliar_ci',
        'periodo_id',
        'laboratorio_id',
    ];

    public function auxiliar()
    {
        return $this->belongsTo(Usuario::class, 'auxiliar_ci', 'ci');
    }

    public function periodo()
    {
        return $this->belongsTo(Periodo::class, 'periodo_id');
    }

    public function laboratorio()
    {
        return $this->belongsTo(Laboratorio::class, 'laboratorio_id');
    }
}

