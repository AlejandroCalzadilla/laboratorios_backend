<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ContadorPagina extends Model
{
    protected $table = 'contador_pagina';
    public $timestamps = false;

    protected $fillable = ['nombre', 'cantidad'];

    protected $casts = ['cantidad' => 'integer'];
}
