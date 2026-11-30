<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\DatabaseTransactions;
use Tests\TestCase;

class InventarioApiTest extends TestCase
{
    use DatabaseTransactions;

    public function test_eliminar_item_con_tickets_asociados_retorna_409_y_item_libre_200(): void
    {
        // Ítem 1 tiene ticket asociado en seeder.sql -> 409 Conflict
        $conflict = $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->deleteJson('/api/inventario/items/1');
        $conflict->assertStatus(409)->assertJsonPath('success', false);

        // Ítem inexistente -> 404 Not Found
        $notFound = $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->deleteJson('/api/inventario/items/999999');
        $notFound->assertStatus(404)->assertJsonPath('success', false);

        // Crear ítem sin tickets y eliminarlo correctamente
        $creado = $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->postJson('/api/inventario/items', [
                'codigo' => 'TEST-EQ-99',
                'nombre' => 'Teclado USB Logitech',
                'descripcion' => 'Repuesto prueba',
                'stock' => 5,
            ]);
        $creado->assertStatus(201)->assertJsonPath('data.item.codigo', 'TEST-EQ-99');

        $id = $creado->json('data.item.id');
        $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->deleteJson("/api/inventario/items/{$id}")->assertStatus(200);
    }

    public function test_crud_tickets_y_objetos_perdidos_y_rbac_decano(): void
    {
        $ticket = $this->withHeaders(['X-Usuario-Ci' => '1000004'])
            ->postJson('/api/inventario/tickets', [
                'asunto' => 'Mouse dañado en PC-05',
                'descripcion' => 'Botón izquierdo no responde',
                'prioridad' => 'MEDIA',
                'laboratorio_id' => 1,
                'item_inventario_id' => 1,
                'usuario_reporta_ci' => '1000004',
            ]);
        $ticket->assertStatus(201);
        $ticketId = $ticket->json('data.ticket.id');

        // Decano NO debe poder resolver tickets (403)
        $this->withHeaders(['X-Usuario-Ci' => '1000001'])
            ->putJson("/api/inventario/tickets/{$ticketId}", [
                'estado' => 'RESUELTO',
                'solucion_aplicada' => 'Intento Decano',
                'usuario_atiende_ci' => '1000001',
            ])->assertStatus(403)
            ->assertJsonPath('message', 'No tiene permisos para resolver incidencias.');

        // Encargado / Auxiliar SÍ puede resolver tickets (200)
        $this->withHeaders(['X-Usuario-Ci' => '1000005'])
            ->putJson("/api/inventario/tickets/{$ticketId}", [
                'estado' => 'RESUELTO',
                'solucion_aplicada' => 'Mouse reemplazado',
                'usuario_atiende_ci' => '1000005',
            ])->assertStatus(200)->assertJsonPath('data.ticket.estado', 'RESUELTO');

        $obj = $this->withHeaders(['X-Usuario-Ci' => '1000005'])
            ->postJson('/api/inventario/objetos-perdidos', [
                'nombre' => 'Cuaderno de apuntes',
                'descripcion_objeto' => 'Tapa azul',
                'laboratorio_id' => 1,
                'usuario_registra_ci' => '1000005',
            ]);
        $obj->assertStatus(201);
        $objId = $obj->json('data.objeto.id');

        $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->putJson("/api/inventario/objetos-perdidos/{$objId}", [
                'usuario_entrega_ci' => '1000003',
                'nombre_reclamador' => 'Alejandra Paz',
                'codigo_reclamador' => '1000007',
            ])->assertStatus(200);
    }

    public function test_composite_pc_con_componentes_y_filtros(): void
    {
        $pcRes = $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->postJson('/api/inventario/items', [
                'codigo' => 'TEST-PC-41',
                'nombre' => 'PC Prueba Lab 41',
                'descripcion' => 'i7 16GB',
                'stock' => 1,
                'tipo' => 'PC',
                'estado' => 'OPERATIVO',
                'ubicacion' => 'LABORATORIO',
                'laboratorio_id' => 1,
            ]);
        $pcRes->assertStatus(201)->assertJsonPath('data.item.tipo', 'PC');
        $pcId = $pcRes->json('data.item.id');

        $compRes = $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->postJson('/api/inventario/items', [
                'codigo' => 'TEST-MON-41',
                'nombre' => 'Monitor Prueba 24',
                'stock' => 1,
                'tipo' => 'COMPONENTE',
                'ubicacion' => 'LABORATORIO',
                'laboratorio_id' => 1,
                'item_padre_id' => $pcId,
            ]);
        $compRes->assertStatus(201)->assertJsonPath('data.item.item_padre_id', $pcId);

        $list = $this->getJson('/api/inventario/items?tipo=PC&laboratorio_id=1');
        $list->assertStatus(200);
        $items = collect($list->json('data.items'));
        $pc = $items->firstWhere('id', $pcId);

        $this->assertNotNull($pc);
        $this->assertSame(1, $pc['componentes_count']);
        $this->assertCount(1, $pc['componentes']);
        $this->assertSame('TEST-MON-41', $pc['componentes'][0]['codigo']);

        // Crear ticket ALTA sobre el componente hijo -> PC padre debe quedar CON_INCIDENCIA
        $monId = $pc['componentes'][0]['id'];
        $tRes = $this->withHeaders(['X-Usuario-Ci' => '1000004'])
            ->postJson('/api/inventario/tickets', [
                'asunto' => 'Monitor no enciende',
                'descripcion' => 'Sin señal HDMI',
                'prioridad' => 'ALTA',
                'item_inventario_id' => $monId,
                'usuario_reporta_ci' => '1000004',
            ]);
        $tRes->assertStatus(201);
        $tId = $tRes->json('data.ticket.id');

        $listInc = collect($this->getJson('/api/inventario/items?tipo=PC&laboratorio_id=1')->json('data.items'))
            ->firstWhere('id', $pcId);
        $this->assertSame('CON_INCIDENCIA', $listInc['estado_efectivo']);
        $this->assertSame(1, $listInc['tickets_abiertos_count']);
        $this->assertSame('Monitor no enciende', $listInc['incidencia_activa']['asunto']);

        // Resolver ticket -> PC vuelve a OPERATIVO
        $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->putJson("/api/inventario/tickets/{$tId}", [
                'estado' => 'RESUELTO',
                'solucion_aplicada' => 'Cable HDMI reemplazado',
                'estado_equipo_destino' => 'OPERATIVO',
            ])->assertStatus(200);

        $listOk = collect($this->getJson('/api/inventario/items?tipo=PC&laboratorio_id=1')->json('data.items'))
            ->firstWhere('id', $pcId);
        $this->assertSame('OPERATIVO', $listOk['estado_efectivo']);
        $this->assertSame('OPERATIVO', $listOk['estado']);
        $this->assertSame(0, $listOk['tickets_abiertos_count']);
    }

    public function test_rechaza_ubicacion_laboratorio_sin_lab_y_pc_con_padre(): void
    {
        $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->postJson('/api/inventario/items', [
                'codigo' => 'TEST-INV-LOC',
                'nombre' => 'Sin Lab',
                'stock' => 1,
                'ubicacion' => 'LABORATORIO',
            ])->assertStatus(422);

        $this->withHeaders(['X-Usuario-Ci' => '1000003'])
            ->postJson('/api/inventario/items', [
                'codigo' => 'TEST-INV-PC',
                'nombre' => 'PC con padre',
                'stock' => 1,
                'tipo' => 'PC',
                'ubicacion' => 'LABORATORIO',
                'laboratorio_id' => 1,
                'item_padre_id' => 1,
            ])->assertStatus(422);
    }
}

