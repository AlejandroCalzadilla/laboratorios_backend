<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\DatabaseTransactions;
use Tests\TestCase;

class OperacionModulosApiTest extends TestCase
{
    use DatabaseTransactions;

    public function test_permutas_y_chat_interno(): void
    {
        $this->getJson('/api/permutas?usuario_ci=1000005')->assertStatus(200);
        $this->getJson('/api/permutas/mis-horarios?usuario_ci=1000005')->assertStatus(200);
        $this->getJson('/api/permutas/auxiliares-disponibles?usuario_ci=1000005')->assertStatus(200);

        $this->getJson('/api/chat/bandeja?usuario_ci=1000005')->assertStatus(200);
        $this->postJson('/api/chat/enviar', [
            'usuario_ci' => '1000005',
            'receptor_ci' => '1000006',
            'contenido' => 'Mensaje de prueba integración',
        ])->assertStatus(201);
    }

    public function test_asistencia_periodos_reportes_y_bitacora(): void
    {
        $this->getJson('/api/asistencia')->assertStatus(200);
        $this->postJson('/api/asistencia/marcar', [
            'auxiliar_ci' => '1000005',
            'fecha' => '2026-11-28',
            'estado' => 'PRESENTE',
            'observacion' => 'Prueba automática',
        ])->assertStatus(200);

        $this->getJson('/api/periodos')->assertStatus(200);
        $this->getJson('/api/carreras')->assertStatus(200);
        $this->getJson('/api/materias')->assertStatus(200);
        $this->getJson('/api/grupos')->assertStatus(200);

        $this->getJson('/api/reportes/dashboard')->assertStatus(200);
        $this->getJson('/api/reportes/reservas')->assertStatus(200);
        $this->getJson('/api/reportes/inventario')->assertStatus(200);
        $this->getJson('/api/reportes/tickets')->assertStatus(200);
        $this->getJson('/api/reportes/asistencia')->assertStatus(200);
        $this->getJson('/api/reportes/accesos')->assertStatus(200);

        $this->withHeaders(['X-Usuario-Ci' => '1000001'])
            ->getJson('/api/bitacora')
            ->assertStatus(200);
    }
}

