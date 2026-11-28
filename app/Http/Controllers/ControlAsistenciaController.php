<?php

namespace App\Http\Controllers;

use App\Services\ControlAsistenciaService;
use Carbon\Carbon;
use DomainException;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class ControlAsistenciaController
{
    public function __construct(private ControlAsistenciaService $service) {}

    private function actorCi(Request $request): string
    {
        return (string) ($request->header('X-Usuario-Ci')
            ?? $request->header('X-Usuario-Id')
            ?? $request->input('actor_ci')
            ?? $request->input('actor_id')
            ?? $request->query('actor_id')
            ?? '');
    }

    public function listar(Request $request): JsonResponse
    {
        $desde = $request->query('desde') ?? $request->query('fecha') ?? Carbon::today()->subDays(7)->toDateString();
        $hasta = $request->query('hasta') ?? Carbon::today()->toDateString();
        $auxCi = $request->query('auxiliar_ci') ?? $request->query('usuario_id');

        return $this->ejecutar(fn () => $this->service->listarRango($desde, $hasta, $auxCi ?: null), 'Asistencias listadas');
    }

    public function marcar(Request $request): JsonResponse
    {
        $d = $request->validate([
            'auxiliar_ci' => 'required_without:usuario_id|string|exists:Usuario,ci',
            'usuario_id'  => 'required_without:auxiliar_ci|string|exists:Usuario,ci',
            'fecha'       => 'nullable|date_format:Y-m-d',
            'estado'      => 'required_without:estado_asistencia|in:PRESENTE,AUSENTE,RETRASO',
            'estado_asistencia' => 'required_without:estado|string',
            'lat'         => 'nullable|numeric|between:-90,90',
            'long'        => 'nullable|numeric|between:-180,180',
            'observacion' => 'nullable|string|max:500',
        ]);

        $estadoRaw = strtoupper((string) ($d['estado'] ?? $d['estado_asistencia']));
        if ($estadoRaw === 'FALTA') $estadoRaw = 'AUSENTE';

        return $this->ejecutar(fn () => $this->service->marcar($this->actorCi($request), [
            'auxiliar_ci' => (string) ($d['auxiliar_ci'] ?? $d['usuario_id']),
            'fecha'       => $d['fecha'] ?? now()->toDateString(),
            'estado'      => $estadoRaw,
            'lat'         => $d['lat'] ?? null,
            'long'        => $d['long'] ?? null,
            'observacion' => $d['observacion'] ?? null,
        ]), 'Asistencia registrada');
    }

    public function registrarSalida(Request $request): JsonResponse
    {
        $d = $request->validate([
            'auxiliar_ci' => 'required|string|exists:Usuario,ci',
            'fecha'       => 'nullable|date_format:Y-m-d',
        ]);
        return $this->ejecutar(
            fn () => $this->service->registrarSalida($d['auxiliar_ci'], $d['fecha'] ?? now()->toDateString()),
            'Salida registrada'
        );
    }

    public function justificar(Request $request): JsonResponse
    {
        $d = $request->validate([
            'auxiliar_ci'   => 'required_without:usuario_id|string|exists:Usuario,ci',
            'usuario_id'    => 'required_without:auxiliar_ci|string|exists:Usuario,ci',
            'fecha'         => 'required|date_format:Y-m-d',
            'observacion'   => 'required_without:justificacion|string|max:500',
            'justificacion' => 'required_without:observacion|string|max:500',
        ]);

        return $this->ejecutar(fn () => $this->service->justificarFalta(
            $this->actorCi($request),
            (string) ($d['auxiliar_ci'] ?? $d['usuario_id']),
            $d['fecha'],
            $d['observacion'] ?? $d['justificacion']
        ), 'Justificación registrada');
    }

    public function iniciarToma(Request $request): JsonResponse
    {
        return $this->ejecutar(fn () => $this->service->iniciarToma($this->actorCi($request)), 'Toma de asistencia iniciada');
    }

    public function qr(Request $request, string $sesion): JsonResponse
    {
        return $this->ejecutar(fn () => $this->service->generarQr($sesion, $this->actorCi($request)), 'QR generado');
    }

    public function pausarToma(string $sesion): JsonResponse
    {
        return $this->ejecutar(fn () => $this->service->pausarToma($sesion), 'Toma pausada');
    }

    public function escanear(Request $request): JsonResponse
    {
        $d = $request->validate([
            'token' => 'required|string',
            'lat'   => 'nullable|numeric',
            'long'  => 'nullable|numeric',
        ]);

        return $this->ejecutar(fn () => $this->service->escanear(
            $d['token'],
            $this->actorCi($request),
            isset($d['lat']) ? (float) $d['lat'] : null,
            isset($d['long']) ? (float) $d['long'] : null
        ), 'Asistencia registrada por QR');
    }

    private function ejecutar(callable $accion, string $mensaje): JsonResponse
    {
        try {
            return response()->json(['success' => true, 'message' => $mensaje, 'data' => $accion()]);
        } catch (DomainException $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], $e->getCode() ?: 422);
        }
    }
}
