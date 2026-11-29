<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ItemInventario extends Model
{
    protected $table = 'Item_inventario';
    public $timestamps = false;

    protected $fillable = [
        'codigo',
        'nombre',
        'descripcion',
        'foto',
        'stock',
        'tipo',
        'estado',
        'ubicacion',
        'laboratorio_id',
        'item_padre_id',
    ];

    protected $casts = [
        'stock' => 'integer',
        'laboratorio_id' => 'integer',
        'item_padre_id' => 'integer',
    ];

    public function laboratorio()
    {
        return $this->belongsTo(Laboratorio::class, 'laboratorio_id');
    }

    public function padre()
    {
        return $this->belongsTo(self::class, 'item_padre_id');
    }

    public function componentes()
    {
        return $this->hasMany(self::class, 'item_padre_id')->orderBy('codigo');
    }

    public function ticketsIncidencia()
    {
        return $this->hasMany(TicketIncidencia::class, 'item_inventario_id');
    }
}
