<?php

namespace App\Services;

use App\Models\ItemInventario;
use App\Models\ObjetoPerdido;
use App\Models\TicketIncidencia;
use DomainException;

class GestionInventarioService
{
    public function listarItems(array $filtros = []): array
    {
        $query = ItemInventario::with([
            'laboratorio:id,codigo,nombre',
            'padre:id,codigo,nombre',
            'componentes:id,codigo,nombre,descripcion,tipo,estado,stock,ubicacion,laboratorio_id,item_padre_id',
        ])
            ->withCount(['ticketsIncidencia', 'componentes'])
            ->orderBy('codigo');

        if (!empty($filtros['tipo'])) {
            $query->where('tipo', strtoupper((string) $filtros['tipo']));
        }
        if (!empty($filtros['estado'])) {
            $query->where('estado', strtoupper((string) $filtros['estado']));
        }
        if (!empty($filtros['ubicacion'])) {
            $query->where('ubicacion', strtoupper((string) $filtros['ubicacion']));
        }
        if (!empty($filtros['laboratorio_id'])) {
            $query->where('laboratorio_id', (int) $filtros['laboratorio_id']);
        }
        if (filter_var($filtros['solo_raiz'] ?? false, FILTER_VALIDATE_BOOLEAN)) {
            $query->whereNull('item_padre_id');
        }

        $ticketsAbiertos = TicketIncidencia::with(['usuarioReporta:ci,nombres,apellidos', 'itemInventario:id,codigo,nombre'])
            ->where('estado', '<>', 'RESUELTO')
            ->whereNotNull('item_inventario_id')
            ->orderByRaw("CASE prioridad WHEN 'ALTA' THEN 1 WHEN 'MEDIA' THEN 2 ELSE 3 END")
            ->orderByDesc('fecha_incidencia')
            ->get()
            ->groupBy('item_inventario_id');

        $formatearTicket = fn (TicketIncidencia $t) => [
            'id'               => $t->id,
            'asunto'           => $t->asunto,
            'descripcion'      => $t->descripcion,
            'prioridad'        => $t->prioridad,
            'estado'           => $t->estado,
            'fecha_incidencia' => $t->fecha_incidencia,
            'item_codigo'      => $t->itemInventario?->codigo,
            'item_nombre'      => $t->itemInventario?->nombre,
            'reporta_nombre'   => $t->usuarioReporta?->nombre_completo,
        ];

        return $query->get()->map(function (ItemInventario $item) use ($ticketsAbiertos, $formatearTicket) {
            $abiertosPropios = $ticketsAbiertos->get($item->id, collect());
            $abiertosHijos = $item->componentes->flatMap(fn (ItemInventario $c) => $ticketsAbiertos->get($c->id, collect()));
            $abiertosTotales = $abiertosPropios->concat($abiertosHijos)->values();
            $principal = $abiertosTotales->first();
            $ticketsAbiertosCount = $abiertosTotales->count();

            $estadoEfectivo = ($ticketsAbiertosCount > 0 && $item->estado !== 'BAJA')
                ? 'CON_INCIDENCIA'
                : $item->estado;

            return [
                'id'                       => $item->id,
                'codigo'                   => $item->codigo,
                'nombre'                   => $item->nombre,
                'descripcion'              => $item->descripcion,
                'foto'                     => $item->foto,
                'stock'                    => (int) $item->stock,
                'tipo'                     => $item->tipo,
                'estado'                   => $item->estado,
                'estado_efectivo'          => $estadoEfectivo,
                'tickets_abiertos_count'   => $ticketsAbiertosCount,
                'incidencia_activa'        => $principal ? $formatearTicket($principal) : null,
                'ubicacion'                => $item->ubicacion,
                'laboratorio_id'           => $item->laboratorio_id,
                'laboratorio'              => $item->laboratorio ? "{$item->laboratorio->codigo} · {$item->laboratorio->nombre}" : null,
                'laboratorio_codigo'       => $item->laboratorio?->codigo,
                'item_padre_id'            => $item->item_padre_id,
                'padre'                    => $item->padre?->only(['id', 'codigo', 'nombre']),
                'componentes'              => $item->componentes->map(function (ItemInventario $c) use ($ticketsAbiertos) {
                    $cAbiertos = $ticketsAbiertos->get($c->id, collect())->count();
                    return [
                        'id'                     => $c->id,
                        'codigo'                 => $c->codigo,
                        'nombre'                 => $c->nombre,
                        'descripcion'            => $c->descripcion,
                        'tipo'                   => $c->tipo,
                        'estado'                 => $c->estado,
                        'estado_efectivo'        => ($cAbiertos > 0 && $c->estado !== 'BAJA') ? 'CON_INCIDENCIA' : $c->estado,
                        'tickets_abiertos_count' => $cAbiertos,
                        'stock'                  => (int) $c->stock,
                        'ubicacion'              => $c->ubicacion,
                        'laboratorio_id'         => $c->laboratorio_id,
                        'item_padre_id'          => $c->item_padre_id,
                    ];
                })->values()->all(),
                'componentes_count'        => (int) $item->componentes_count,
                'tickets_incidencia_count' => (int) $item->tickets_incidencia_count,
            ];
        })->values()->all();
    }

    public function crearItem(array $data): ItemInventario
    {
        $ubicacionExplicit = array_key_exists('ubicacion', $data) && $data['ubicacion'] !== null && $data['ubicacion'] !== '';
        $ubicacion = $ubicacionExplicit
            ? strtoupper((string) $data['ubicacion'])
            : (!empty($data['laboratorio_id']) ? 'LABORATORIO' : 'DEPOSITO');

        $payload = [
            'codigo'         => $data['codigo'],
            'nombre'         => $data['nombre'],
            'descripcion'    => $data['descripcion'] ?? null,
            'foto'           => $data['foto'] ?? null,
            'stock'          => (int) ($data['stock'] ?? 0),
            'tipo'           => strtoupper((string) ($data['tipo'] ?? 'EQUIPO_GENERAL')),
            'estado'         => strtoupper((string) ($data['estado'] ?? 'OPERATIVO')),
            'ubicacion'      => $ubicacion,
            'laboratorio_id' => !empty($data['laboratorio_id']) ? (int) $data['laboratorio_id'] : null,
            'item_padre_id'  => !empty($data['item_padre_id']) ? (int) $data['item_padre_id'] : null,
        ];

        $payload = $this->normalizarYValidarItem($payload, null, $ubicacionExplicit);

        $item = ItemInventario::create($payload);

        return $item->load([
            'laboratorio:id,codigo,nombre',
            'padre:id,codigo,nombre',
            'componentes:id,codigo,nombre,descripcion,tipo,estado,stock,ubicacion,laboratorio_id,item_padre_id',
        ]);
    }

    public function actualizarItem(int $id, array $data): ItemInventario
    {
        $item = ItemInventario::find($id);
        if (!$item) throw new DomainException('Ítem no encontrado.', 404);

        $ubicacionExplicit = array_key_exists('ubicacion', $data) && $data['ubicacion'] !== null && $data['ubicacion'] !== '';

        $merged = [
            'codigo'         => $data['codigo'] ?? $item->codigo,
            'nombre'         => $data['nombre'] ?? $item->nombre,
            'descripcion'    => array_key_exists('descripcion', $data) ? $data['descripcion'] : $item->descripcion,
            'foto'           => array_key_exists('foto', $data) ? $data['foto'] : $item->foto,
            'stock'          => array_key_exists('stock', $data) ? (int) $data['stock'] : $item->stock,
            'tipo'           => strtoupper((string) ($data['tipo'] ?? $item->tipo ?? 'EQUIPO_GENERAL')),
            'estado'         => strtoupper((string) ($data['estado'] ?? $item->estado ?? 'OPERATIVO')),
            'ubicacion'      => strtoupper((string) ($data['ubicacion'] ?? $item->ubicacion ?? 'DEPOSITO')),
            'laboratorio_id' => array_key_exists('laboratorio_id', $data)
                ? (!empty($data['laboratorio_id']) ? (int) $data['laboratorio_id'] : null)
                : $item->laboratorio_id,
            'item_padre_id'  => array_key_exists('item_padre_id', $data)
                ? (!empty($data['item_padre_id']) ? (int) $data['item_padre_id'] : null)
                : $item->item_padre_id,
        ];

        $merged = $this->normalizarYValidarItem($merged, $id, $ubicacionExplicit);

        $item->update($merged);

        return $item->refresh()->load([
            'laboratorio:id,codigo,nombre',
            'padre:id,codigo,nombre',
            'componentes:id,codigo,nombre,descripcion,tipo,estado,stock,ubicacion,laboratorio_id,item_padre_id',
        ]);
    }

    private function normalizarYValidarItem(array $payload, ?int $selfId, bool $ubicacionExplicit): array
    {
        if (!empty($payload['item_padre_id'])) {
            if ($selfId !== null && (int) $payload['item_padre_id'] === $selfId) {
                throw new DomainException('Un ítem no puede ser componente de sí mismo.', 422);
            }
            if ($payload['tipo'] === 'PC') {
                throw new DomainException('Una PC no puede asignarse como componente de otro ítem.', 422);
            }
            $padre = ItemInventario::find($payload['item_padre_id']);
            if (!$padre) {
                throw new DomainException('El ítem padre especificado no existe.', 422);
            }
            if ($padre->ubicacion === 'LABORATORIO' && (!$ubicacionExplicit || $payload['ubicacion'] !== 'DEPOSITO')) {
                $payload['ubicacion'] = 'LABORATORIO';
                $payload['laboratorio_id'] = $padre->laboratorio_id;
            }
        }

        if ($payload['ubicacion'] === 'DEPOSITO') {
            $payload['laboratorio_id'] = null;
        } elseif ($payload['ubicacion'] === 'LABORATORIO' && empty($payload['laboratorio_id'])) {
            throw new DomainException('Debe seleccionar un laboratorio cuando la ubicación es LABORATORIO.', 422);
        }

        return $payload;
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
        $itemId = !empty($data['item_inventario_id']) ? (int) $data['item_inventario_id'] : null;
        $labId = $data['laboratorio_id'] ?? null;

        if ($itemId) {
            $item = ItemInventario::find($itemId);
            if ($item) {
                $labId = $labId ?? $item->laboratorio_id;
                if (strtoupper((string) ($data['prioridad'] ?? 'MEDIA')) === 'ALTA' && $item->estado === 'OPERATIVO') {
                    $item->update(['estado' => 'DANADO']);
                }
                if ($item->item_padre_id && strtoupper((string) ($data['prioridad'] ?? 'MEDIA')) === 'ALTA') {
                    ItemInventario::where('id', $item->item_padre_id)
                        ->where('estado', 'OPERATIVO')
                        ->update(['estado' => 'DANADO']);
                }
            }
        }

        return TicketIncidencia::create([
            'asunto'             => $data['asunto'],
            'descripcion'        => $data['descripcion'],
            'estado'             => 'PENDIENTE',
            'prioridad'          => strtoupper($data['prioridad'] ?? 'MEDIA'),
            'fecha_incidencia'   => now(),
            'laboratorio_id'     => $labId,
            'item_inventario_id' => $itemId,
            'usuario_reporta_ci' => (string) $data['usuario_reporta_ci'],
        ]);
    }

    public function actualizarTicket(int $id, array $data): TicketIncidencia
    {
        $t = TicketIncidencia::find($id);
        if (!$t) throw new DomainException('Ticket no encontrado.', 404);

        $estadoDestinoEquipo = $data['estado_equipo_destino'] ?? 'OPERATIVO';
        unset($data['estado_equipo_destino']);

        if (($data['estado'] ?? '') === 'RESUELTO' && empty($data['fecha_solucion'])) {
            $data['fecha_solucion'] = now();
        }

        $t->update($data);

        if ($t->estado === 'RESUELTO' && $t->item_inventario_id) {
            $this->sincronizarEstadoTrasResolucion($t->item_inventario_id, $estadoDestinoEquipo);
        }

        return $t->refresh();
    }

    private function sincronizarEstadoTrasResolucion(int $itemId, string $estadoDestino): void
    {
        $item = ItemInventario::find($itemId);
        if (!$item) return;

        $tieneOtroAbierto = TicketIncidencia::where('item_inventario_id', $item->id)
            ->where('estado', '<>', 'RESUELTO')
            ->exists();

        if (!$tieneOtroAbierto && $item->estado !== 'BAJA') {
            $item->update(['estado' => $estadoDestino]);
        }

        if ($item->item_padre_id) {
            $padre = ItemInventario::find($item->item_padre_id);
            if ($padre && $padre->estado !== 'BAJA') {
                $idsRelacionados = ItemInventario::where('item_padre_id', $padre->id)
                    ->pluck('id')
                    ->push($padre->id)
                    ->all();

                $padreTieneAbiertos = TicketIncidencia::whereIn('item_inventario_id', $idsRelacionados)
                    ->where('estado', '<>', 'RESUELTO')
                    ->exists();

                if (!$padreTieneAbiertos) {
                    $padre->update(['estado' => $estadoDestino]);
                }
            }
        }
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
