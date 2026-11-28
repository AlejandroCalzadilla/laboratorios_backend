<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class Rol extends Model
{
    protected $table = 'rol';
    public $timestamps = false;
    protected $fillable = ['nombre'];

    // Relaciones
    public function usuarios() {
        return $this->belongsToMany(Usuario::class, 'usuario_rol', 'rol_id', 'usuario_id')->withPivot('es_principal');
    }
    public function privilegios() {
        return $this->belongsToMany(Privilegio::class, 'rol_privilegio', 'rol_id', 'privilegio_id')->withPivot('nivel');
    }
}