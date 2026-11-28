<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class UsuarioRol extends Model
{
    protected $table = 'usuario_rol';
    public $timestamps = false;
    public $incrementing = false;
    protected $primaryKey = null;
    protected $fillable = ['usuario_id', 'rol_id', 'es_principal'];

    // Relaciones
    public function usuario() { return $this->belongsTo(Usuario::class, 'usuario_id'); }
    public function rol() { return $this->belongsTo(Rol::class, 'rol_id'); }
}