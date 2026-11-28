<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Grupo extends Model
{
    protected $table = 'Grupo';
    public $timestamps = false;

    protected $fillable = ['codigo', 'materia_id'];

    public function materia()
    {
        return $this->belongsTo(Materia::class, 'materia_id');
    }

    public function periodos()
    {
        return $this->hasMany(GrupoPeriodo::class, 'grupo_id');
    }
}
