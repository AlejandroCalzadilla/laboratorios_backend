<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;

class RolPrivilegio extends Model
{
    protected $table = 'rol_privilegio';
    public $timestamps = false;
    public $incrementing = false;
    protected $primaryKey = null;
    protected $fillable = ['rol_id', 'privilegio_id', 'nivel'];

    // Relaciones
    public function rol() { return $this->belongsTo(Rol::class, 'rol_id'); }
    public function privilegio() { return $this->belongsTo(Privilegio::class, 'privilegio_id'); }
}