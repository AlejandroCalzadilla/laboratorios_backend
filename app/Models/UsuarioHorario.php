<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class UsuarioHorario extends Model
{
    protected $table = 'usuario_horario';
    public $timestamps = false;
    public $incrementing = false;
    protected $primaryKey = null;
    protected $fillable = ['usuario_id', 'horario_id', 'tipo_turno'];

    // Relaciones
    public function usuario() { return $this->belongsTo(Usuario::class, 'usuario_id'); }
    public function horario() { return $this->belongsTo(Horario::class, 'horario_id'); }
}