<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ObjetoPerdido extends Model
{
    protected $table = 'Objeto_perdido';
    public $timestamps = false;

    protected $fillable = [
        'nombre',
        'descripcion_objeto',
        'estado_devolucion',
        'fecha_hallazgo',
        'fecha_entrega',
        'laboratorio_id',
        'usuario_registra_ci',
        'usuario_entrega_ci',
        'nombre_reclamador',
        'codigo_reclamador',
        'foto',
    ];

    protected $casts = [
        'estado_devolucion' => 'boolean',
    ];

    public function laboratorio()
    {
        return $this->belongsTo(Laboratorio::class, 'laboratorio_id');
    }

    public function usuarioRegistra()
    {
        return $this->belongsTo(Usuario::class, 'usuario_registra_ci', 'ci');
    }

    public function usuarioEntrega()
    {
        return $this->belongsTo(Usuario::class, 'usuario_entrega_ci', 'ci');
    }
}
