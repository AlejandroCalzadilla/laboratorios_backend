<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class GrupoHorario extends Model
{
    protected $table = 'grupo_horario';
    public $timestamps = false;
    public $incrementing = false;
    protected $primaryKey = null;
    protected $fillable = ['grupo_id', 'horario_id', 'estado', 'es_parcial', 'fecha_parcial'];

    // Relaciones
    public function grupo() { return $this->belongsTo(Grupo::class, 'grupo_id'); }
    public function horario() { return $this->belongsTo(Horario::class, 'horario_id'); }
}