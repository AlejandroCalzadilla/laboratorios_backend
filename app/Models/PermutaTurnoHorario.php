<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class PermutaTurnoHorario extends Model
{
    protected $table = 'permuta_turno_horario';
    public $timestamps = false;
    public $incrementing = false;
    protected $primaryKey = null;
    protected $fillable = ['permuta_turno_id', 'horario_id'];

    // Relaciones
    public function permutaTurno() { return $this->belongsTo(PermutaTurno::class, 'permuta_turno_id'); }
    public function horario() { return $this->belongsTo(Horario::class, 'horario_id'); }
}