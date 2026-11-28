<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class GrupoPeriodo extends Model
{
    protected $table = 'Grupo_periodo';
    public $timestamps = false;

    protected $fillable = ['grupo_id', 'periodo_id', 'docente'];

    public function grupo()
    {
        return $this->belongsTo(Grupo::class, 'grupo_id');
    }

    public function periodo()
    {
        return $this->belongsTo(Periodo::class, 'periodo_id');
    }

    public function horariosLaboratorio()
    {
        return $this->hasMany(HorarioLaboratorio::class, 'grupo_periodo_id');
    }
}

