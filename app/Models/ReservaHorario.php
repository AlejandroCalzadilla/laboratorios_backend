<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class ReservaHorario extends Model
{
    protected $table = 'reserva_horario';
    public $timestamps = false;
    public $incrementing = false;
    protected $primaryKey = null;
    protected $fillable = ['reserva_id', 'horario_id', 'fecha_uso', 'estado', 'motivo'];

    // Relaciones
    public function reserva() { return $this->belongsTo(Reserva::class, 'reserva_id'); }
    public function horario() { return $this->belongsTo(Horario::class, 'horario_id'); }
}