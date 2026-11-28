<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Rol;

class RolSeeder extends Seeder
{
    public function run()
    {
        Rol::create(['nombre' => 'Decano']);
        Rol::create(['nombre' => 'Director']);
        Rol::create(['nombre' => 'Encargado']);
        Rol::create(['nombre' => 'Auxiliar']);
        Rol::create(['nombre' => 'Docente']);
        Rol::create(['nombre' => 'Universitario']);
    }
}