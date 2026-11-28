<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class UsuarioCarrera extends Model
{
    protected $table = 'usuario_carrera';
    public $timestamps = false;
    public $incrementing = false;
    protected $primaryKey = null;
    protected $fillable = ['usuario_id', 'carrera_id'];

    // Relaciones
    public function usuario() { return $this->belongsTo(Usuario::class, 'usuario_id'); }
    public function carrera() { return $this->belongsTo(Carrera::class, 'carrera_id'); }
}