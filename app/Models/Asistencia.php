<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class Asistencia extends Model
{
    protected $table = 'asistencia';
    public $timestamps = false;
    protected $fillable = ['fecha', 'estado_asistencia', 'justificacion', 'es_falta_justificada', 'usuario_id', 'horario_id'];

    // Relaciones
    public function usuario() { return $this->belongsTo(Usuario::class, 'usuario_id'); }
    public function horario() { return $this->belongsTo(Horario::class, 'horario_id'); }
}