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
        $asist = $this->getJson('/api/asistencia')->assertStatus(200);
        $this->assertArrayHasKey('resumen', $asist->json('data'));

        // Decano, Director y Auxiliar NO pueden registrar asistencia manual (403)
        foreach (['1000001', '1000002', '1000005'] as $ciNoPermitido) {
            $this->withHeaders(['X-Usuario-Ci' => $ciNoPermitido])
                ->postJson('/api/asistencia/marcar', [
                    'auxiliar_ci' => '1000005',
                    'fecha' => '2026-11-28',
                    'estado' => 'PRESENTE',
                ])->assertStatus(403);
        }

        // Encargado SÍ registra asistencia manual (200)
        $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->postJson('/api/asistencia/marcar', [
                'auxiliar_ci' => '1000005',
                'fecha' => '2026-11-28',
                'estado' => 'PRESENTE',
                'observacion' => 'Prueba automática',
            ])->assertStatus(200);

        $this->getJson('/api/periodos')->assertStatus(200);
        $this->getJson('/api/carreras')->assertStatus(200);
        $this->getJson('/api/materias')->assertStatus(200);
        $this->getJson('/api/grupos')->assertStatus(200);

        // Edición de períodos permitida para Decano/Director/Encargado, bloqueada para Auxiliar (403)
        $this->withHeaders(['X-Usuario-Ci' => '1000005'])
            ->postJson('/api/periodos', [
                'gestion' => 2028,
                'semestre' => 1,
                'fecha_apertura' => '2028-02-01',
                'fecha_finalizacion' => '2028-06-30',
            ])->assertStatus(403);

        // Período duplicado (2026-2 ya sembrado) debe retornar 409 con mensaje amigable sin SQLSTATE ni pgsql
        $dupPeriodo = $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->postJson('/api/periodos', [
                'gestion' => 2026,
                'semestre' => 2,
                'fecha_apertura' => '2026-08-01',
                'fecha_finalizacion' => '2026-12-31',
            ]);
        $dupPeriodo->assertStatus(409)
            ->assertJsonPath('message', 'Ya existe un período registrado para esa gestión y semestre.');
        $this->assertStringNotContainsString('SQLSTATE', (string) $dupPeriodo->json('message'));
        $this->assertStringNotContainsString('pgsql', (string) $dupPeriodo->json('message'));

        $this->getJson('/api/reportes/dashboard')->assertStatus(200);
        $this->withHeaders(['X-Usuario-Ci' => '1000001'])->getJson('/api/reportes/reservas')->assertStatus(200);
        $this->withHeaders(['X-Usuario-Ci' => '1000001'])->getJson('/api/reportes/inventario')->assertStatus(200);
        $this->withHeaders(['X-Usuario-Ci' => '1000001'])->getJson('/api/reportes/tickets')->assertStatus(200);
        $this->withHeaders(['X-Usuario-Ci' => '1000001'])->getJson('/api/reportes/asistencia')->assertStatus(200);
        $this->withHeaders(['X-Usuario-Ci' => '1000001'])->getJson('/api/reportes/accesos')->assertStatus(200);
        $this->withHeaders(['X-Usuario-Ci' => '1000001'])->getJson('/api/reportes/objetos-perdidos')->assertStatus(200);
        $this->withHeaders(['X-Usuario-Ci' => '1000001'])->getJson('/api/reportes/usuarios')->assertStatus(200);

        // Docente puede consultar reportes limitados pero no asistencia/usuarios (403)
        $this->withHeaders(['X-Usuario-Ci' => '1000004'])->getJson('/api/reportes/reservas')->assertStatus(200);
        $this->withHeaders(['X-Usuario-Ci' => '1000004'])->getJson('/api/reportes/asistencia')->assertStatus(403);

        $excel = $this->withHeaders(['X-Usuario-Ci' => '1000001'])
            ->get('/api/reportes/exportar/inventario?formato=excel');
        $excel->assertStatus(200);
        $this->assertStringContainsString('application/vnd.ms-excel', (string) $excel->headers->get('content-type'));

        $this->withHeaders(['X-Usuario-Ci' => '1000001'])
            ->getJson('/api/bitacora')
            ->assertStatus(200);

        // Flujo completo de Toma QR: Encargado inicia y genera QR -> Auxiliar escanea -> Encargado pausa
        $toma = $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->postJson('/api/asistencia/toma', ['sesion' => 'general', 'activa' => true]);
        $toma->assertStatus(200);
        $sesion = $toma->json('data.sesion');

        $qr = $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->getJson("/api/asistencia/toma/{$sesion}/qr");
        $qr->assertStatus(200);
        $token = $qr->json('data.token');
        $this->assertNotEmpty($token);

        $this->withHeaders(['X-Usuario-Ci' => '1000005'])
            ->postJson('/api/asistencia/escanear', ['token' => $token])
            ->assertStatus(200)
            ->assertJsonPath('data.auxiliar_ci', '1000005');

        $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->postJson("/api/asistencia/toma/{$sesion}/pausar")
            ->assertStatus(200);
    }
}

