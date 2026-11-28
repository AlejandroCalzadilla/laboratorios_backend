<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Reserva extends Model
{
    protected $table = 'Reserva';
    public $timestamps = false;

    protected $fillable = [
        'fecha_solicitud',
        'fecha_reserva',
        'hora_inicio',
        'hora_fin',
        'motivo',
        'prioridad',
        'es_excepcion',
        'estado',
        'observacion_resolucion',
        'laboratorio_id',
        'solicitante_ci',
        'aprobador_ci',
        'desplazada_por_id',
    ];

    protected $casts = [
        'prioridad'    => 'integer',
        'es_excepcion' => 'boolean',
    ];

    public function laboratorio()
    {
        return $this->belongsTo(Laboratorio::class, 'laboratorio_id');
    }

    public function solicitante()
    {
        return $this->belongsTo(Usuario::class, 'solicitante_ci', 'ci');
    }

    public function aprobador()
    {
        return $this->belongsTo(Usuario::class, 'aprobador_ci', 'ci');
    }

    public function desplazadaPor()
    {
        return $this->belongsTo(self::class, 'desplazada_por_id');
    }
}
