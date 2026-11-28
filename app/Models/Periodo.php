<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Periodo extends Model
{
    protected $table = 'Periodo';
    public $timestamps = false;

    protected $fillable = [
        'gestion',
        'semestre',
        'fecha_apertura',
        'fecha_finalizacion',
        'activo',
        'carrera_id',
    ];

    protected $casts = [
        'gestion'  => 'integer',
        'semestre' => 'integer',
        'activo'   => 'boolean',
    ];

    public function carrera()
    {
        return $this->belongsTo(Carrera::class, 'carrera_id');
    }

    public function gruposPeriodo()
    {
        return $this->hasMany(GrupoPeriodo::class, 'periodo_id');
    }

    public function convocatorias()
    {
        return $this->hasMany(Convocatoria::class, 'periodo_id');
    }
}
