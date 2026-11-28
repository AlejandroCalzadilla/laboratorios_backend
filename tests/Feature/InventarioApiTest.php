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
        $conflict = $this->deleteJson('/api/inventario/items/1');
        $conflict->assertStatus(409)->assertJsonPath('success', false);

        // Ítem inexistente -> 404 Not Found
        $notFound = $this->deleteJson('/api/inventario/items/999999');
        $notFound->assertStatus(404)->assertJsonPath('success', false);

        // Crear ítem sin tickets y eliminarlo correctamente
        $creado = $this->postJson('/api/inventario/items', [
            'codigo' => 'TEST-EQ-99',
            'nombre' => 'Teclado USB Logitech',
            'descripcion' => 'Repuesto prueba',
            'stock' => 5,
        ]);
        $creado->assertStatus(201)->assertJsonPath('data.item.codigo', 'TEST-EQ-99');

        $id = $creado->json('data.item.id');
        $this->deleteJson("/api/inventario/items/{$id}")->assertStatus(200);
    }

    public function test_crud_tickets_y_objetos_perdidos(): void
    {
        $ticket = $this->postJson('/api/inventario/tickets', [
            'asunto' => 'Mouse dañado en PC-05',
            'descripcion' => 'Botón izquierdo no responde',
            'prioridad' => 'MEDIA',
            'laboratorio_id' => 1,
            'item_inventario_id' => 1,
            'usuario_reporta_ci' => '1000005',
        ]);
        $ticket->assertStatus(201);
        $ticketId = $ticket->json('data.ticket.id');

        $this->putJson("/api/inventario/tickets/{$ticketId}", [
            'estado' => 'RESUELTO',
            'solucion_aplicada' => 'Mouse reemplazado',
            'usuario_atiende_ci' => '1000003',
        ])->assertStatus(200)->assertJsonPath('data.ticket.estado', 'RESUELTO');

        $obj = $this->postJson('/api/inventario/objetos-perdidos', [
            'nombre' => 'Cuaderno de apuntes',
            'descripcion_objeto' => 'Tapa azul',
            'laboratorio_id' => 1,
            'usuario_registra_ci' => '1000005',
        ]);
        $obj->assertStatus(201);
        $objId = $obj->json('data.objeto.id');

        $this->putJson("/api/inventario/objetos-perdidos/{$objId}", [
            'usuario_entrega_ci' => '1000003',
            'nombre_reclamador' => 'Alejandra Paz',
            'codigo_reclamador' => '1000007',
        ])->assertStatus(200);
    }
}

