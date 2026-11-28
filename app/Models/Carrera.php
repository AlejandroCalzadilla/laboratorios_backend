<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Carrera extends Model
{
    protected $table = 'Carrera';
    public $timestamps = false;

    protected $fillable = ['codigo', 'nombre', 'sigla'];

    public function periodos()
    {
        return $this->hasMany(Periodo::class, 'carrera_id');
    }

    public function usuarios()
    {
        return $this->belongsToMany(Usuario::class, 'Carrera_usuario', 'carrera_id', 'usuario_ci');
    }
}
