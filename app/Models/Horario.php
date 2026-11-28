<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class Horario extends Model
{
    protected $table = 'horario';
    public $timestamps = false;
    protected $fillable = ['dia', 'hora_inicio', 'hora_fin', 'labarotario_id'];

    // Relaciones
    public function labarotario() { return $this->belongsTo(Labarotario::class, 'labarotario_id'); }
    
    // Muchos a Muchos
    public function grupos() { return $this->belongsToMany(Grupo::class, 'grupo_horario', 'horario_id', 'grupo_id')->withPivot('estado', 'es_parcial', 'fecha_parcial'); }
    public function reservas() { return $this->belongsToMany(Reserva::class, 'reserva_horario', 'horario_id', 'reserva_id')->withPivot('fecha_uso', 'estado', 'motivo'); }
    public function permutas() { return $this->belongsToMany(PermutaTurno::class, 'permuta_turno_horario', 'horario_id', 'permuta_turno_id'); }
    public function usuarios() { return $this->belongsToMany(Usuario::class, 'usuario_horario', 'horario_id', 'usuario_id')->withPivot('tipo_turno'); }

    // 1 a Muchos
    public function asistencias() { return $this->hasMany(Asistencia::class, 'horario_id'); }
}