<?php

namespace App\Services;

use App\Models\ItemInventario;
use App\Models\ObjetoPerdido;
use App\Models\TicketIncidencia;
use DomainException;

class GestionInventarioService
{
    public function listarItems(): array
    {
        return ItemInventario::withCount('ticketsIncidencia')
            ->orderBy('codigo')
            ->get()
            ->toArray();
    }

    public function crearItem(array $data): ItemInventario
    {
        return ItemInventario::create([
            'codigo'      => $data['codigo'],
            'nombre'      => $data['nombre'],
            'descripcion' => $data['descripcion'] ?? null,
            'foto'        => $data['foto'] ?? null,
            'stock'       => (int) ($data['stock'] ?? 0),
        ]);
    }

    public function actualizarItem(int $id, array $data): ItemInventario
    {
        $item = ItemInventario::find($id);
        if (!$item) throw new DomainException('Ítem no encontrado.', 404);
        $item->update($data);
        return $item->refresh();
    }

    public function eliminarItem(int $id): void
    {
        $item = ItemInventario::find($id);
        if (!$item) throw new DomainException('Ítem no encontrado.', 404);
        if ($item->ticketsIncidencia()->exists()) {
            throw new DomainException('No se puede eliminar: existen tickets de incidencia asociados a este ítem.', 409);
        }
        $item->delete();
    }

    public function listarTickets(array $filtros = []): array
    {
        $query = TicketIncidencia::with(['laboratorio', 'itemInventario', 'usuarioReporta', 'usuarioAtiende'])
            ->orderByDesc('fecha_incidencia');

        if (!empty($filtros['estado'])) {
            $query->where('estado', strtoupper((string) $filtros['estado']));
        }
        if (!empty($filtros['laboratorio_id'])) {
            $query->where('laboratorio_id', (int) $filtros['laboratorio_id']);
        }

        return $query->get()->map(fn (TicketIncidencia $t) => [
            'id'                 => $t->id,
            'asunto'             => $t->asunto,
            'descripcion'        => $t->descripcion,
            'solucion_aplicada'  => $t->solucion_aplicada,
            'estado'             => $t->estado,
            'prioridad'          => $t->prioridad,
            'fecha_incidencia'   => $t->fecha_incidencia,
            'fecha_solucion'     => $t->fecha_solucion,
            'laboratorio_id'     => $t->laboratorio_id,
            'laboratorio'        => $t->laboratorio ? "{$t->laboratorio->codigo} · {$t->laboratorio->nombre}" : null,
            'item_inventario_id' => $t->item_inventario_id,
            'item'               => $t->itemInventario?->only(['id', 'codigo', 'nombre']),
            'usuario_reporta_ci' => $t->usuario_reporta_ci,
            'reporta_nombre'     => $t->usuarioReporta?->nombre_completo,
            'usuario_atiende_ci' => $t->usuario_atiende_ci,
            'atiende_nombre'     => $t->usuarioAtiende?->nombre_completo,
        ])->values()->all();
    }

    public function crearTicket(array $data): TicketIncidencia
    {
        return TicketIncidencia::create([
            'asunto'             => $data['asunto'],
            'descripcion'        => $data['descripcion'],
            'estado'             => 'PENDIENTE',
            'prioridad'          => strtoupper($data['prioridad'] ?? 'MEDIA'),
            'fecha_incidencia'   => now(),
            'laboratorio_id'     => $data['laboratorio_id'] ?? null,
            'item_inventario_id' => $data['item_inventario_id'] ?? null,
            'usuario_reporta_ci' => (string) $data['usuario_reporta_ci'],
        ]);
    }

    public function actualizarTicket(int $id, array $data): TicketIncidencia
    {
        $t = TicketIncidencia::find($id);
        if (!$t) throw new DomainException('Ticket no encontrado.', 404);

        if (!empty($data['solucion_aplicada']) && ($data['estado'] ?? '') === 'RESUELTO' && empty($data['fecha_solucion'])) {
            $data['fecha_solucion'] = now();
        }
        $t->update($data);
        return $t->refresh();
    }

    public function eliminarTicket(int $id): void
    {
        $t = TicketIncidencia::find($id);
        if (!$t) throw new DomainException('Ticket no encontrado.', 404);
        $t->delete();
    }

    public function listarObjetos(array $filtros = []): array
    {
        $query = ObjetoPerdido::with(['laboratorio', 'usuarioRegistra', 'usuarioEntrega'])
            ->orderByDesc('fecha_hallazgo');

        if (!empty($filtros['laboratorio_id'])) {
            $query->where('laboratorio_id', (int) $filtros['laboratorio_id']);
        }
        if (array_key_exists('estado_devolucion', $filtros) && $filtros['estado_devolucion'] !== '' && $filtros['estado_devolucion'] !== null) {
            $query->where('estado_devolucion', filter_var($filtros['estado_devolucion'], FILTER_VALIDATE_BOOLEAN));
        }

        return $query->get()->map(fn (ObjetoPerdido $o) => [
            'id'                  => $o->id,
            'nombre'              => $o->nombre,
            'descripcion_objeto'  => $o->descripcion_objeto,
            'estado_devolucion'   => (bool) $o->estado_devolucion,
            'fecha_hallazgo'      => $o->fecha_hallazgo,
            'fecha_entrega'       => $o->fecha_entrega,
            'laboratorio_id'      => $o->laboratorio_id,
            'laboratorio'         => $o->laboratorio ? "{$o->laboratorio->codigo} · {$o->laboratorio->nombre}" : null,
            'usuario_registra_ci' => $o->usuario_registra_ci,
            'registra_nombre'     => $o->usuarioRegistra?->nombre_completo,
            'usuario_entrega_ci'  => $o->usuario_entrega_ci,
            'entrega_nombre'      => $o->usuarioEntrega?->nombre_completo,
            'nombre_reclamador'   => $o->nombre_reclamador,
            'codigo_reclamador'   => $o->codigo_reclamador,
            'foto'                => $o->foto,
        ])->values()->all();
    }

    public function crearObjeto(array $data): ObjetoPerdido
    {
        return ObjetoPerdido::create([
            'nombre'              => $data['nombre'],
            'descripcion_objeto'  => $data['descripcion_objeto'] ?? null,
            'estado_devolucion'   => false,
            'fecha_hallazgo'      => $data['fecha_hallazgo'] ?? now()->toDateString(),
            'laboratorio_id'      => (int) $data['laboratorio_id'],
            'usuario_registra_ci' => (string) $data['usuario_registra_ci'],
            'foto'                => $data['foto'] ?? null,
        ]);
    }

    public function actualizarObjeto(int $id, array $data): ObjetoPerdido
    {
        $o = ObjetoPerdido::find($id);
        if (!$o) throw new DomainException('Objeto perdido no encontrado.', 404);

        if (!empty($data['nombre_reclamador']) && !empty($data['usuario_entrega_ci'])) {
            $data['estado_devolucion'] = true;
            $data['fecha_entrega'] = $data['fecha_entrega'] ?? now()->toDateString();
        }
        $o->update($data);
        return $o->refresh();
    }

    public function eliminarObjeto(int $id): void
    {
        $o = ObjetoPerdido::find($id);
        if (!$o) throw new DomainException('Objeto perdido no encontrado.', 404);
        $o->delete();
    }
}
