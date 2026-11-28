<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Convocatoria extends Model
{
    protected $table = 'Convocatoria';
    public $timestamps = false;

    protected $fillable = [
        'titulo',
        'descripcion',
        'requisitos',
        'fecha_publicacion',
        'fecha_inicio',
        'fecha_cierre',
        'fecha_examen',
        'lugar_presentacion',
        'estado',
        'periodo_id',
        'creado_por_ci',
    ];

    public function periodo()
    {
        return $this->belongsTo(Periodo::class, 'periodo_id');
    }

    public function creador()
    {
        return $this->belongsTo(Usuario::class, 'creado_por_ci', 'ci');
    }
}

