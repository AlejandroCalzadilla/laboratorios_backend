<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class CierreLaboratorio extends Model
{
    protected $table = 'cierre_laboratorio';
    public $timestamps = false;
    protected $fillable = ['motivo', 'fecha', 'hora_inicio', 'hora_fin'];

    // Relaciones
    public function periodos() { return $this->belongsToMany(Periodo::class, 'periodo_cierre_laboratorio', 'cierre_laboratorio_id', 'periodo_id'); }
    public function periodoCierresLaboratorio() { return $this->hasMany(PeriodoCierreLaboratorio::class, 'cierre_laboratorio_id'); }
}