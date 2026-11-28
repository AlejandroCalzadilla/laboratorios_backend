<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Laboratorio extends Model
{
    protected $table = 'Laboratorio';
    public $timestamps = false;

    protected $fillable = [
        'codigo',
        'nombre',
        'capacidad',
        'estado',
        'edificio',
        'piso',
    ];

    protected $casts = [
        'capacidad' => 'integer',
        'estado'    => 'boolean',
        'piso'      => 'integer',
    ];

    public function horariosLaboratorio()
    {
        return $this->hasMany(HorarioLaboratorio::class, 'laboratorio_id');
    }

    public function horariosAuxiliares()
    {
        return $this->hasMany(HorarioAuxiliar::class, 'laboratorio_id');
    }

    public function reservas()
    {
        return $this->hasMany(Reserva::class, 'laboratorio_id');
    }
}

