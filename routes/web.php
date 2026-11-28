<?php

use Illuminate\Support\Facades\Route;

// Ruta base opcional solo para verificar que el servidor Laravel está encendido
Route::get('/', function () {
    return response()->json([
        'proyecto' => 'API Sistema Gestión de Laboratorios',
        'estado'   => 'Activo'
    ]);
});