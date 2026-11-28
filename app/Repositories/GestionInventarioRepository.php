<?php

namespace App\Repositories;

use App\Models\ItemInventario;
use App\Models\ObjetoPerdido;
use App\Models\TicketIncidencia;

/**
 * CU6. Gestión de Inventario, Incidencias y Objetos Encontrados
 * Capa de acceso a datos: solo consultas Eloquent, sin reglas de negocio.
 */
class GestionInventarioRepository
{
    /* =====================================================================
     |  INVENTARIO (item_inventario)
     * ===================================================================== */

    public function listarItems(array $filtros = [])
    {
        return ItemInventario::with('labarotario:id,nombre')
            ->when($filtros['labarotario_id'] ?? null, fn ($q, $v) => $q->where('labarotario_id', $v))
            ->when($filtros['estado_fisico'] ?? null, fn ($q, $v) => $q->where('estado_fisico', $v))
            ->orderBy('codigo')
            ->get();
    }

    public function buscarItem(int $id): ItemInventario
    {
        return ItemInventario::with(['labarotario:id,nombre', 'ticketsIncidencia'])->findOrFail($id);
    }

    public function crearItem(array $datos): ItemInventario
    {
        return ItemInventario::create($datos)->load('labarotario:id,nombre');
    }

    public function actualizarItem(ItemInventario $item, array $datos): ItemInventario
    {
        $item->update($datos);

        return $item->load('labarotario:id,nombre');
    }

    public function eliminarItem(ItemInventario $item): bool
    {
        return $item->delete();
    }

    /* =====================================================================
     |  TICKETS DE INCIDENCIA (ticket_incidencia)
     * ===================================================================== */

    public function listarTickets(array $filtros = [])
    {
        return TicketIncidencia::with([
                'reportador:id,nombres,apellido_p,apellido_m',
                'atendedor:id,nombres,apellido_p,apellido_m',
                'itemInventario:id,codigo,nombre',
            ])
            ->when($filtros['item_inventario_id'] ?? null, fn ($q, $v) => $q->where('item_inventario_id', $v))
            ->when(isset($filtros['resuelto']), function ($q) use ($filtros) {
                return filter_var($filtros['resuelto'], FILTER_VALIDATE_BOOLEAN)
                    ? $q->whereNotNull('fecha_solucion')
                    : $q->whereNull('fecha_solucion');
            })
            ->orderByDesc('fecha_incidencia')
            ->get();
    }

    public function buscarTicket(int $id): TicketIncidencia
    {
        return TicketIncidencia::with([
            'reportador:id,nombres,apellido_p,apellido_m',
            'atendedor:id,nombres,apellido_p,apellido_m',
            'itemInventario',
        ])->findOrFail($id);
    }

    public function crearTicket(array $datos): TicketIncidencia
    {
        return TicketIncidencia::create($datos)->load(['reportador:id,nombres,apellido_p,apellido_m', 'itemInventario:id,codigo,nombre']);
    }

    public function actualizarTicket(TicketIncidencia $ticket, array $datos): TicketIncidencia
    {
        $ticket->update($datos);

        return $ticket->load([
            'reportador:id,nombres,apellido_p,apellido_m',
            'atendedor:id,nombres,apellido_p,apellido_m',
            'itemInventario:id,codigo,nombre',
        ]);
    }

    public function eliminarTicket(TicketIncidencia $ticket): bool
    {
        return $ticket->delete();
    }

    /* =====================================================================
     |  OBJETOS PERDIDOS / ENCONTRADOS (objeto_perdido)
     * ===================================================================== */

    public function listarObjetos(array $filtros = [])
    {
        return ObjetoPerdido::with([
                'registrador:id,nombres,apellido_p,apellido_m',
                'reclamador:id,nombres,apellido_p,apellido_m',
                'labarotario:id,nombre',
            ])
            ->when($filtros['labarotario_id'] ?? null, fn ($q, $v) => $q->where('labarotario_id', $v))
            ->when($filtros['estado_devolucion'] ?? null, fn ($q, $v) => $q->where('estado_devolucion', $v))
            ->orderByDesc('fecha_hallazgo')
            ->get();
    }

    public function buscarObjeto(int $id): ObjetoPerdido
    {
        return ObjetoPerdido::with([
            'registrador:id,nombres,apellido_p,apellido_m',
            'reclamador:id,nombres,apellido_p,apellido_m',
            'labarotario:id,nombre',
        ])->findOrFail($id);
    }

    public function crearObjeto(array $datos): ObjetoPerdido
    {
        return ObjetoPerdido::create($datos)->load([
            'registrador:id,nombres,apellido_p,apellido_m',
            'labarotario:id,nombre',
        ]);
    }

    public function actualizarObjeto(ObjetoPerdido $objeto, array $datos): ObjetoPerdido
    {
        $objeto->update($datos);

        return $objeto->load([
            'registrador:id,nombres,apellido_p,apellido_m',
            'reclamador:id,nombres,apellido_p,apellido_m',
            'labarotario:id,nombre',
        ]);
    }

    public function eliminarObjeto(ObjetoPerdido $objeto): bool
    {
        return $objeto->delete();
    }
}