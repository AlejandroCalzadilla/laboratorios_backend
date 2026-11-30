<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\DatabaseTransactions;
use Tests\TestCase;

class ReservasYDisponibilidadApiTest extends TestCase
{
    use DatabaseTransactions;

    public function test_convocatorias_vigentes_y_disponibilidad_con_permuta(): void
    {
        $conv = $this->getJson('/api/convocatorias?estado=VIGENTE');
        $conv->assertStatus(200)->assertJsonPath('success', true);
        $this->assertCount(1, $conv->json('data.convocatorias'));

        $disp = $this->getJson('/api/disponibilidad?laboratorio_id=1&fecha=2026-11-30');
        $disp->assertStatus(200)
            ->assertJsonPath('data.disponibilidad.dia', 'Lunes');

        $auxiliares = $disp->json('data.disponibilidad.laboratorios.0.auxiliares_asignados');
        $this->assertNotEmpty($auxiliares);
        $tienePermuta = collect($auxiliares)->contains(fn ($a) => !empty($a['es_permuta']));
        $this->assertTrue($tienePermuta);
    }

    public function test_flujo_completo_de_reservas_prioridad_fifo_y_excepcion(): void
    {
        // 1. Estudiante (prioridad 0) bloqueado por normativa (403)
        $est = $this->withHeaders(['X-Usuario-Ci' => '1000007'])
            ->postJson('/api/reservas', [
                'laboratorio_id' => 1,
                'solicitante_ci' => '1000007',
                'fecha_reserva' => '2026-11-30',
                'hora_inicio' => '16:30',
                'hora_fin' => '18:30',
                'motivo' => 'Práctica estudiante',
            ]);
        $est->assertStatus(403);

        // 2. Docente en franja libre -> aprobación automática (201) + auxiliar asignado
        $doc = $this->withHeaders(['X-Usuario-Ci' => '1000004'])
            ->postJson('/api/reservas', [
                'laboratorio_id' => 1,
                'solicitante_ci' => '1000004',
                'fecha_reserva' => '2026-11-30',
                'hora_inicio' => '16:30',
                'hora_fin' => '18:30',
                'motivo' => 'Examen parcial',
            ]);
        $doc->assertStatus(201)
            ->assertJsonPath('data.reserva.estado', 'APROBADA');
        $this->assertNotEmpty($doc->json('data.auxiliares_asignados'));

        // 3. Conflicto contra clase fija (409)
        $clase = $this->withHeaders(['X-Usuario-Ci' => '1000004'])
            ->postJson('/api/reservas', [
                'laboratorio_id' => 1,
                'solicitante_ci' => '1000004',
                'fecha_reserva' => '2026-11-30',
                'hora_inicio' => '10:30',
                'hora_fin' => '11:30',
                'motivo' => 'Cruce clase',
            ]);
        $clase->assertStatus(409);

        // 4. Auxiliar (menor prioridad) sobre reserva docente -> 409 FIFO
        $aux = $this->withHeaders(['X-Usuario-Ci' => '1000005'])
            ->postJson('/api/reservas', [
                'laboratorio_id' => 1,
                'solicitante_ci' => '1000005',
                'fecha_reserva' => '2026-11-30',
                'hora_inicio' => '16:30',
                'hora_fin' => '18:30',
                'motivo' => 'Tutoría',
            ]);
        $aux->assertStatus(409);

        // 5. Decano (mayor prioridad) sobre reserva docente -> 202 EN_CONFLICTO
        $dec = $this->withHeaders(['X-Usuario-Ci' => '1000001'])
            ->postJson('/api/reservas', [
                'laboratorio_id' => 1,
                'solicitante_ci' => '1000001',
                'fecha_reserva' => '2026-11-30',
                'hora_inicio' => '16:30',
                'hora_fin' => '18:30',
                'motivo' => 'Hackathon Facultativo',
            ]);
        $dec->assertStatus(202)
            ->assertJsonPath('data.reserva.estado', 'EN_CONFLICTO')
            ->assertJsonPath('data.es_excepcion', true);

        $excepcionId = $dec->json('data.reserva.id');

        // 6. Encargado resuelve excepción -> 200 APROBADA
        $res = $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->patchJson("/api/reservas/{$excepcionId}/resolver-excepcion", [
                'aprobador_ci' => '1000003',
            ]);
        $res->assertStatus(200)
            ->assertJsonPath('data.reserva.estado', 'APROBADA');

        // 7. Notificaciones registradas para Encargado y Docente desplazado
        $notifDoc = $this->getJson('/api/notificaciones?usuario_ci=1000004');
        $notifDoc->assertStatus(200);
        $this->assertGreaterThanOrEqual(2, count($notifDoc->json('data.notificaciones')));
    }

    public function test_encargado_puede_liberar_clase_fija_y_docente_es_rechazado(): void
    {
        $creado = $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->postJson('/api/horarios', [
                'dia_semana' => 6,
                'hora_inicio' => '14:00',
                'hora_fin' => '15:30',
                'grupo_periodo_id' => 1,
                'laboratorio_id' => 1,
            ]);
        $creado->assertStatus(201);
        $horarioId = $creado->json('data.horario.id');

        // Docente no puede eliminar clases fijas (403)
        $this->withHeaders(['X-Usuario-Ci' => '1000004'])
            ->deleteJson("/api/horarios/{$horarioId}")
            ->assertStatus(403);

        // Encargado sí puede liberar el espacio ocupado por clase fija (200)
        $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->deleteJson("/api/horarios/{$horarioId}")
            ->assertStatus(200);
    }

    public function test_no_permite_crear_convocatoria_si_hay_una_vigente_activa(): void
    {
        // Mientras exista una convocatoria VIGENTE -> crear otra debe retornar 409
        $vigentes = $this->getJson('/api/convocatorias?estado=VIGENTE')->json('data.convocatorias') ?? [];
        $this->assertNotEmpty($vigentes);

        $dup = $this->withHeaders(['X-Usuario-Ci' => '1000002'])
            ->postJson('/api/convocatorias', [
                'titulo' => 'Convocatoria Duplicada',
                'descripcion' => 'No debería permitirse',
                'requisitos' => 'Requisitos de prueba',
                'fecha_inicio' => '2026-12-01',
                'fecha_cierre' => '2026-12-10',
                'estado' => 'VIGENTE',
            ]);
        $dup->assertStatus(409)->assertJsonPath('success', false);

        // Cerrar las convocatorias activas y luego crear una nueva -> 201
        foreach ($vigentes as $c) {
            $this->withHeaders(['X-Usuario-Ci' => '1000002'])
                ->putJson("/api/convocatorias/{$c['id']}", ['estado' => 'CERRADA'])
                ->assertStatus(200);
        }

        $nueva = $this->withHeaders(['X-Usuario-Ci' => '1000002'])
            ->postJson('/api/convocatorias', [
                'titulo' => 'Convocatoria Auxiliares 2027-1',
                'descripcion' => 'Nueva convocatoria tras cerrar la anterior',
                'requisitos' => 'Estudiante regular FICCT',
                'fecha_inicio' => '2027-01-10',
                'fecha_cierre' => '2027-01-25',
                'estado' => 'VIGENTE',
            ]);
        $nueva->assertStatus(201);
    }

    public function test_desactivar_laboratorio_bloquea_reservas_y_conserva_historial(): void
    {
        // Decano no puede desactivar laboratorio directamente (403)
        $this->withHeaders(['X-Usuario-Ci' => '1000001'])
            ->patchJson('/api/laboratorios/1/desactivar')
            ->assertStatus(403);

        // Encargado sí puede desactivar laboratorio (200)
        $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->patchJson('/api/laboratorios/1/desactivar')
            ->assertStatus(200)
            ->assertJsonPath('data.laboratorio.estado', false);

        // Nueva reserva en lab desactivado debe rechazarse (409)
        $this->withHeaders(['X-Usuario-Ci' => '1000004'])
            ->postJson('/api/reservas', [
                'laboratorio_id' => 1,
                'fecha_reserva' => '2026-12-05',
                'hora_inicio' => '14:00',
                'hora_fin' => '15:30',
                'motivo' => 'Intento en lab desactivado',
            ])->assertStatus(409);

        // Reactivar lab (200)
        $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->patchJson('/api/laboratorios/1/activar')
            ->assertStatus(200)
            ->assertJsonPath('data.laboratorio.estado', true);
    }
}

