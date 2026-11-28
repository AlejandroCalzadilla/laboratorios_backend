<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class PermutaTurno extends Model
{
    protected $table = 'permuta_turno';
    public $timestamps = false;
    protected $fillable = ['fecha_ausencia', 'motivo', 'estado', 'fecha_solicitud', 'usuario_solicitante_id', 'usuario_receptor_id'];

    // Relaciones
    public function solicitante() { return $this->belongsTo(Usuario::class, 'usuario_solicitante_id'); }
    public function receptor() { return $this->belongsTo(Usuario::class, 'usuario_receptor_id'); }
    public function horarios() { return $this->belongsToMany(Horario::class, 'permuta_turno_horario', 'permuta_turno_id', 'horario_id'); }
}