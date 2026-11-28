<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class PeriodoCierreLaboratorio extends Model
{
    protected $table = 'periodo_cierre_laboratorio';
    public $timestamps = false;
    protected $fillable = ['periodo_id', 'cierre_laboratorio_id'];

    // Relaciones
    public function periodo() { return $this->belongsTo(Periodo::class, 'periodo_id'); }
    public function cierreLaboratorio() { return $this->belongsTo(CierreLaboratorio::class, 'cierre_laboratorio_id'); }
}