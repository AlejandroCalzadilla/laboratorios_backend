<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Materia extends Model
{
    protected $table = 'Materia';
    public $timestamps = false;

    protected $fillable = ['sigla', 'nombre', 'codigo'];

    public function grupos()
    {
        return $this->hasMany(Grupo::class, 'materia_id');
    }
}
