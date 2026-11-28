<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class TicketIncidencia extends Model
{
    protected $table = 'Ticket_incidencia';
    public $timestamps = false;

    protected $fillable = [
        'asunto',
        'descripcion',
        'solucion_aplicada',
        'estado',
        'prioridad',
        'fecha_incidencia',
        'fecha_solucion',
        'laboratorio_id',
        'item_inventario_id',
        'usuario_reporta_ci',
        'usuario_atiende_ci',
    ];

    public function laboratorio()
    {
        return $this->belongsTo(Laboratorio::class, 'laboratorio_id');
    }

    public function itemInventario()
    {
        return $this->belongsTo(ItemInventario::class, 'item_inventario_id');
    }

    public function usuarioReporta()
    {
        return $this->belongsTo(Usuario::class, 'usuario_reporta_ci', 'ci');
    }

    public function usuarioAtiende()
    {
        return $this->belongsTo(Usuario::class, 'usuario_atiende_ci', 'ci');
    }
}
