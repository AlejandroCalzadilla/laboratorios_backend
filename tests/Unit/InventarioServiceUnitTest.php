<?php

namespace Tests\Unit;

use App\Services\GestionInventarioService;
use DomainException;
use Illuminate\Foundation\Testing\DatabaseTransactions;
use Tests\TestCase;

class InventarioServiceUnitTest extends TestCase
{
    use DatabaseTransactions;

    private GestionInventarioService $service;

    protected function setUp(): void
    {
        parent::setUp();
        $this->service = new GestionInventarioService();
    }

    public function test_actualizar_item_inexistente_lanza_domain_exception_404(): void
    {
        $this->expectException(DomainException::class);
        $this->expectExceptionCode(404);
        $this->service->actualizarItem(999999, ['nombre' => 'No existe']);
    }

    public function test_eliminar_item_inexistente_lanza_domain_exception_404(): void
    {
        $this->expectException(DomainException::class);
        $this->expectExceptionCode(404);
        $this->service->eliminarItem(999999);
    }

    public function test_eliminar_item_con_tickets_asociados_lanza_domain_exception_409(): void
    {
        $this->expectException(DomainException::class);
        $this->expectExceptionCode(409);
        // El ítem seeded ID 1 tiene al menos 1 ticket de incidencia asociado
        $this->service->eliminarItem(1);
    }

    public function test_actualizar_ticket_inexistente_lanza_404(): void
    {
        $this->expectException(DomainException::class);
        $this->expectExceptionCode(404);
        $this->service->actualizarTicket(999999, ['estado' => 'RESUELTO']);
    }

    public function test_eliminar_objeto_inexistente_lanza_404(): void
    {
        $this->expectException(DomainException::class);
        $this->expectExceptionCode(404);
        $this->service->eliminarObjeto(999999);
    }
}

