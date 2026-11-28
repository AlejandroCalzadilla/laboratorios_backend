<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Carrera;

class CarreraSeeder extends Seeder
{
    public function run()
    {
        Carrera::create([
            'codigo' => '101',
            'nombre' => 'Ingeniería de Sistemas',
            'sigla' => 'SIS'
        ]);

        Carrera::create([
            'codigo' => '102',
            'nombre' => 'Ingeniería Informática',
            'sigla' => 'INF'
        ]);

        Carrera::create([
            'codigo' => '103',
            'nombre' => 'Ingeniería en Redes y Telecomunicaciones',
            'sigla' => 'RED'
        ]);

        Carrera::create([
            'codigo' => '104',
            'nombre' => 'Ingeniería en Robótica',
            'sigla' => 'ROB'
        ]);
    }
}