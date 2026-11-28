<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Privilegio extends Model
{
    protected $table = 'privilegio';

    public $timestamps = false;

    protected $fillable = [
        'codigo',
        'nombre',
        'descripcion',
        'ruta',
        'icono',
        'orden',
    ];

    protected $casts = [
        'orden' => 'integer',
    ];

    public function roles()
    {
        return $this->belongsToMany(Rol::class, 'rol_privilegio', 'privilegio_id', 'rol_id')
            ->withPivot('nivel');
    }
}