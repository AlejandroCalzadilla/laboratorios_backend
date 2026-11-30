<?php

namespace App\Http\Controllers;

use App\Services\GestionInventarioService;
use DomainException;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Throwable;

class GestionInventarioController
{
    public function __construct(private GestionInventarioService $service) {}

    public function listarItems(Request $request)
    {
        $filtros = $request->only(['tipo', 'estado', 'ubicacion', 'laboratorio_id', 'solo_raiz']);
        return response()->apiSuccess(['items' => $this->service->listarItems($filtros)], 'Ítems listados.');
    }

    public function crearItem(Request $request)
    {
        $v = $request->validate([
            'codigo'         => 'required|string|max:50|unique:Item_inventario,codigo',
            'nombre'         => 'required|string|max:150',
            'descripcion'    => 'nullable|string',
            'foto'           => 'nullable|string|max:700000',
            'stock'          => 'required|integer|min:0',
            'tipo'           => 'nullable|in:PC,COMPONENTE,EQUIPO_GENERAL,CONSUMIBLE',
            'estado'         => 'nullable|in:OPERATIVO,EN_MANTENIMIENTO,DANADO,BAJA',
            'ubicacion'      => 'nullable|in:LABORATORIO,DEPOSITO',
            'laboratorio_id' => 'nullable|integer|exists:Laboratorio,id',
            'item_padre_id'  => 'nullable|integer|exists:Item_inventario,id',
        ]);
        try {
            return response()->apiSuccess(['item' => $this->service->crearItem($v)], 'Ítem registrado.', 201);
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 422);
        }
    }

    public function actualizarItem(Request $request, int $id)
    {
        $v = $request->validate([
            'codigo'         => ['sometimes', 'string', 'max:50', Rule::unique('Item_inventario', 'codigo')->ignore($id)],
            'nombre'         => 'sometimes|string|max:150',
            'descripcion'    => 'sometimes|nullable|string',
            'foto'           => 'sometimes|nullable|string|max:700000',
            'stock'          => 'sometimes|integer|min:0',
            'tipo'           => 'sometimes|in:PC,COMPONENTE,EQUIPO_GENERAL,CONSUMIBLE',
            'estado'         => 'sometimes|in:OPERATIVO,EN_MANTENIMIENTO,DANADO,BAJA',
            'ubicacion'      => 'sometimes|in:LABORATORIO,DEPOSITO',
            'laboratorio_id' => 'sometimes|nullable|integer|exists:Laboratorio,id',
            'item_padre_id'  => 'sometimes|nullable|integer|exists:Item_inventario,id',
        ]);
        try {
            return response()->apiSuccess(['item' => $this->service->actualizarItem($id, $v)], 'Ítem actualizado.');
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        }
    }

    public function eliminarItem(int $id)
    {
        try {
            $this->service->eliminarItem($id);
            return response()->apiSuccess(null, 'Ítem eliminado.');
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        } catch (Throwable $e) {
            return response()->apiError('No se puede eliminar: existen tickets de incidencia asociados a este ítem.', null, 409);
        }
    }

    public function listarTickets(Request $request)
    {
        return response()->apiSuccess([
            'tickets' => $this->service->listarTickets($request->only(['estado', 'laboratorio_id'])),
        ], 'Tickets listados.');
    }

    public function crearTicket(Request $request)
    {
        $v = $request->validate([
            'asunto'             => 'required|string|max:200',
            'descripcion'        => 'required|string',
            'prioridad'          => 'nullable|in:BAJA,MEDIA,ALTA',
            'laboratorio_id'     => 'required_without:item_inventario_id|nullable|integer|exists:Laboratorio,id',
            'item_inventario_id' => 'required_without:laboratorio_id|nullable|integer|exists:Item_inventario,id',
            'usuario_reporta_ci' => 'required|string|exists:Usuario,ci',
        ]);
        return response()->apiSuccess(['ticket' => $this->service->crearTicket($v)], 'Ticket creado.', 201);
    }

    public function actualizarTicket(Request $request, int $id)
    {
        $v = $request->validate([
            'asunto'                => 'sometimes|string|max:200',
            'descripcion'           => 'sometimes|string',
            'solucion_aplicada'     => 'sometimes|nullable|string',
            'estado'                => 'sometimes|in:PENDIENTE,EN_PROCESO,RESUELTO',
            'prioridad'             => 'sometimes|in:BAJA,MEDIA,ALTA',
            'usuario_atiende_ci'    => 'sometimes|nullable|string|exists:Usuario,ci',
            'fecha_solucion'        => 'sometimes|nullable|date',
            'estado_equipo_destino' => 'sometimes|in:OPERATIVO,EN_MANTENIMIENTO',
        ]);

        if (empty($v['usuario_atiende_ci'])) {
            $actorCi = $request->header('X-Usuario-Ci') ?? $request->header('X-Usuario-Id');
            if ($actorCi) {
                $v['usuario_atiende_ci'] = (string) $actorCi;
            }
        }

        try {
            return response()->apiSuccess(['ticket' => $this->service->actualizarTicket($id, $v)], 'Ticket actualizado.');
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        }
    }

    public function eliminarTicket(int $id)
    {
        try {
            $this->service->eliminarTicket($id);
            return response()->apiSuccess(null, 'Ticket eliminado.');
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        }
    }

    public function listarObjetos(Request $request)
    {
        return response()->apiSuccess([
            'objetos' => $this->service->listarObjetos($request->only(['laboratorio_id', 'estado_devolucion'])),
        ], 'Objetos listados.');
    }

    public function crearObjeto(Request $request)
    {
        $v = $request->validate([
            'nombre'              => 'required|string|max:150',
            'descripcion_objeto'  => 'nullable|string',
            'fecha_hallazgo'      => 'nullable|date',
            'laboratorio_id'      => 'required|integer|exists:Laboratorio,id',
            'usuario_registra_ci' => 'required|string|exists:Usuario,ci',
            'foto'                => 'nullable|string|max:700000',
        ]);
        return response()->apiSuccess(['objeto' => $this->service->crearObjeto($v)], 'Objeto registrado.', 201);
    }

    public function actualizarObjeto(Request $request, int $id)
    {
        $v = $request->validate([
            'nombre'             => 'sometimes|string|max:150',
            'descripcion_objeto' => 'sometimes|nullable|string',
            'estado_devolucion'  => 'sometimes|boolean',
            'usuario_entrega_ci' => 'sometimes|nullable|string|exists:Usuario,ci',
            'nombre_reclamador'  => 'sometimes|nullable|string|max:150',
            'codigo_reclamador'  => 'sometimes|nullable|string|max:50',
            'fecha_entrega'      => 'sometimes|nullable|date',
        ]);
        try {
            return response()->apiSuccess(['objeto' => $this->service->actualizarObjeto($id, $v)], 'Objeto actualizado.');
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        }
    }

    public function eliminarObjeto(int $id)
    {
        try {
            $this->service->eliminarObjeto($id);
            return response()->apiSuccess(null, 'Objeto eliminado.');
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        }
    }
}
