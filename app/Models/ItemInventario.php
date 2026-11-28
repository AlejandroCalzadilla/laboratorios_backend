<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ItemInventario extends Model
{
    protected $table = 'Item_inventario';
    public $timestamps = false;

    protected $fillable = ['codigo', 'nombre', 'descripcion', 'foto', 'stock'];

    protected $casts = ['stock' => 'integer'];

    public function ticketsIncidencia()
    {
        return $this->hasMany(TicketIncidencia::class, 'item_inventario_id');
    }
}
