<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class Labarotario extends Model
{
    protected $table = 'labarotario';
    public $timestamps = false;
    protected $fillable = ['nombre', 'hora_apertura', 'hora_cierre'];

    // Relaciones
    public function horarios() { return $this->hasMany(Horario::class, 'labarotario_id'); }
    public function itemsInventario() { return $this->hasMany(ItemInventario::class, 'labarotario_id'); }
    public function objetosPerdidos() { return $this->hasMany(ObjetoPerdido::class, 'labarotario_id'); }
}