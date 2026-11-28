<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class CarreraMateria extends Model
{
    protected $table = 'carrera_materia';
    public $timestamps = false;
    public $incrementing = false;
    protected $primaryKey = null;
    protected $fillable = ['carrera_id', 'materia_id', 'nivel_academico'];

    // Relaciones
    public function carrera() { return $this->belongsTo(Carrera::class, 'carrera_id'); }
    public function materia() { return $this->belongsTo(Materia::class, 'materia_id'); }
}