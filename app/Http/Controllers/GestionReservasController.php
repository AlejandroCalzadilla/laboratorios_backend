<?php

namespace App\Http\Controllers;

use App\Services\GestionReservasService;
use DomainException;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
use Throwable;

class GestionReservasController
{
    public function __construct(
        protected GestionReservasService $gestionReservasService
    ) {}

    private function actorCi(Request $request): string
    {
        $ci = $request->header('X-Usuario-Ci')
            ?? $request->header('X-Usuario-Id')
            ?? $request->input('actor_ci')
            ?? $request->input('solicitante_ci')
            ?? $request->input('auxiliar_id')
            ?? $request->query('actor_ci')
            ?? $request->query('auxiliar_id');

        if (!$ci) {
            throw new DomainException('Debes indicar el usuario autenticado (X-Usuario-Id / solicitante_ci).', 422);
        }

        return (string) $ci;
    }

    public function index(Request $request)
    {
        try {
            $reservas = $this->gestionReservasService->listar($request->only([
                'laboratorio_id', 'labarotario_id', 'desde', 'hasta', 'estado', 'solicitante_ci',
            ]) + [
                'laboratorio_id' => $request->query('laboratorio_id') ?? $request->query('labarotario_id'),
            ]);

            return response()->apiSuccess(['reservas' => $reservas], 'Reservas obtenidas.');
        } catch (Throwable $e) {
            $code = in_array($e->getCode(), [403, 404, 409, 422], true) ? $e->getCode() : 500;
            return response()->apiError($e->getMessage(), null, $code);
        }
    }

    public function solicitantes(Request $request)
    {
        try {
            $lista = $this->gestionReservasService->solicitantes($request->query('q'));
            return response()->apiSuccess(['solicitantes' => $lista], 'Solicitantes obtenidos.');
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }

    public function auxiliaresTurno(Request $request)
    {
        try {
            $v = $request->validate([
                'laboratorio_id' => 'required|integer|exists:Laboratorio,id',
                'fecha'          => 'required|date_format:Y-m-d',
                'hora_inicio'    => 'required|date_format:H:i',
                'hora_fin'       => 'required|date_format:H:i|after:hora_inicio',
            ]);

            $aux = $this->gestionReservasService->obtenerAuxiliaresAsignados(
                (int) $v['laboratorio_id'],
                $v['fecha'],
                $v['hora_inicio'] . ':00',
                $v['hora_fin'] . ':00'
            );

            return response()->apiSuccess(['auxiliares' => $aux], 'Auxiliares de turno consultados.');
        } catch (ValidationException $e) {
            return response()->apiError('Datos inválidos.', $e->errors(), 422);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }

    public function store(Request $request)
    {
        try {
            $v = $request->validate([
                'solicitante_ci' => 'sometimes|string|exists:Usuario,ci',
                'laboratorio_id' => 'required_without:labarotario_id|integer|exists:Laboratorio,id',
                'labarotario_id' => 'required_without:laboratorio_id|integer|exists:Laboratorio,id',
                'fecha_reserva'  => 'required_without:fecha_uso|date_format:Y-m-d',
                'fecha_uso'      => 'required_without:fecha_reserva|date_format:Y-m-d',
                'hora_inicio'    => 'required|date_format:H:i',
                'hora_fin'       => 'required|date_format:H:i|after:hora_inicio',
                'motivo'         => 'required|string|max:500',
            ]);

            $res = $this->gestionReservasService->crear($this->actorCi($request), $v);
            $status = $res['http_status'] ?? 201;
            $mensaje = $res['mensaje_detalle'] ?? 'Reserva procesada.';
            unset($res['http_status']);

            return response()->apiSuccess($res, $mensaje, $status);
        } catch (ValidationException $e) {
            return response()->apiError('Error en los datos de la reserva.', $e->errors(), 422);
        } catch (DomainException $e) {
            $code = in_array($e->getCode(), [403, 404, 409, 422], true) ? $e->getCode() : 422;
            return response()->apiError($e->getMessage(), null, $code);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }

    public function resolverExcepcion(Request $request, int $id)
    {
        try {
            $res = $this->gestionReservasService->resolverExcepcion(
                $this->actorCi($request),
                $id,
                $request->input('observacion_resolucion')
            );
            return response()->apiSuccess(['reserva' => $res], 'Excepción aprobada y reserva(s) previa(s) desplazada(s).');
        } catch (DomainException $e) {
            $code = in_array($e->getCode(), [403, 404, 409, 422], true) ? $e->getCode() : 422;
            return response()->apiError($e->getMessage(), null, $code);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }

    public function rechazarExcepcion(Request $request, int $id)
    {
        try {
            $res = $this->gestionReservasService->rechazarExcepcion(
                $this->actorCi($request),
                $id,
                $request->input('observacion_resolucion')
            );
            return response()->apiSuccess(['reserva' => $res], 'Solicitud excepcional rechazada.');
        } catch (DomainException $e) {
            $code = in_array($e->getCode(), [403, 404, 409, 422], true) ? $e->getCode() : 422;
            return response()->apiError($e->getMessage(), null, $code);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }

    public function cancelar(Request $request, int $id)
    {
        try {
            $res = $this->gestionReservasService->cancelar($this->actorCi($request), $id);
            return response()->apiSuccess(['reserva' => $res], 'Reserva cancelada correctamente.');
        } catch (DomainException $e) {
            $code = in_array($e->getCode(), [403, 404, 409, 422], true) ? $e->getCode() : 422;
            return response()->apiError($e->getMessage(), null, $code);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }
}
