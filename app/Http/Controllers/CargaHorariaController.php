<?php

namespace App\Http\Controllers;

use App\Services\CargaHorariaService;
use DomainException;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;
use Throwable;

class CargaHorariaController
{
    public function __construct(
        protected CargaHorariaService $cargaHorariaService
    ) {}

    public function listar_laboratorios()
    {
        return response()->apiSuccess([
            'laboratorios' => $this->cargaHorariaService->listar_laboratorios(),
        ], 'Laboratorios listados.');
    }

    public function crear_laboratorio(Request $request)
    {
        try {
            $v = $request->validate([
                'codigo'    => 'required|string|max:50|unique:Laboratorio,codigo',
                'nombre'    => 'required|string|max:150',
                'capacidad' => 'required|integer|min:1',
                'estado'    => 'sometimes|boolean',
                'edificio'  => 'nullable|string|max:150',
                'piso'      => 'nullable|integer',
            ]);
            $lab = $this->cargaHorariaService->crear_laboratorio($v);
            return response()->apiSuccess(['laboratorio' => $lab], 'Laboratorio creado exitosamente.', 201);
        } catch (ValidationException $e) {
            return response()->apiError('Datos inválidos.', $e->errors(), 422);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }

    public function modificar_laboratorio(Request $request, int $id)
    {
        try {
            $v = $request->validate([
                'codigo'    => ['sometimes', 'string', 'max:50', Rule::unique('Laboratorio', 'codigo')->ignore($id)],
                'nombre'    => 'sometimes|string|max:150',
                'capacidad' => 'sometimes|integer|min:1',
                'estado'    => 'sometimes|boolean',
                'edificio'  => 'sometimes|nullable|string|max:150',
                'piso'      => 'sometimes|nullable|integer',
            ]);
            $lab = $this->cargaHorariaService->modificar_laboratorio($id, $v);
            return response()->apiSuccess(['laboratorio' => $lab], 'Laboratorio actualizado.');
        } catch (ValidationException $e) {
            return response()->apiError('Datos inválidos.', $e->errors(), 422);
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }

    public function eliminar_laboratorio(int $id)
    {
        try {
            $this->cargaHorariaService->eliminar_laboratorio($id);
            return response()->apiSuccess(null, 'Laboratorio eliminado.');
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        } catch (Throwable $e) {
            return response()->apiError('No se puede eliminar: existen registros asociados a este laboratorio.', null, 409);
        }
    }

    public function desactivar_laboratorio(int $id)
    {
        try {
            $lab = $this->cargaHorariaService->desactivar_laboratorio($id);
            return response()->apiSuccess(['laboratorio' => $lab], 'Laboratorio desactivado.');
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        }
    }

    public function activar_laboratorio(int $id)
    {
        try {
            $lab = $this->cargaHorariaService->activar_laboratorio($id);
            return response()->apiSuccess(['laboratorio' => $lab], 'Laboratorio activado.');
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        }
    }

    public function listar_horarios(Request $request)
    {
        return response()->apiSuccess([
            'horarios' => $this->cargaHorariaService->listar_horarios([
                'laboratorio_id' => $request->query('laboratorio_id') ?? $request->query('labarotario_id'),
                'dia_semana'     => $request->query('dia_semana'),
                'periodo_id'     => $request->query('periodo_id'),
            ]),
        ], 'Horarios de clase listados.');
    }

    public function crear_horario(Request $request)
    {
        try {
            $v = $request->validate([
                'dia_semana'       => 'required|integer|between:1,6',
                'hora_inicio'      => 'required|date_format:H:i',
                'hora_fin'         => 'required|date_format:H:i|after:hora_inicio',
                'grupo_periodo_id' => 'required|integer|exists:Grupo_periodo,id',
                'laboratorio_id'   => 'required|integer|exists:Laboratorio,id',
            ]);
            $h = $this->cargaHorariaService->crear_horario($v);
            return response()->apiSuccess(['horario' => $h], 'Horario registrado.', 201);
        } catch (ValidationException $e) {
            return response()->apiError('Datos inválidos.', $e->errors(), 422);
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 409);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }

    public function eliminar_horario(int $id)
    {
        try {
            $this->cargaHorariaService->eliminar_horario($id);
            return response()->apiSuccess(null, 'Horario eliminado.');
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        }
    }

    public function listar_horarios_auxiliares(Request $request)
    {
        return response()->apiSuccess([
            'horarios_auxiliares' => $this->cargaHorariaService->listar_horarios_auxiliares(
                $request->only(['laboratorio_id', 'auxiliar_ci', 'periodo_id'])
            ),
        ], 'Turnos de auxiliares listados.');
    }

    public function crear_horario_auxiliar(Request $request)
    {
        try {
            $v = $request->validate([
                'dia_semana'     => 'required|integer|between:1,6',
                'hora_inicio'    => 'required|date_format:H:i',
                'hora_fin'       => 'required|date_format:H:i|after:hora_inicio',
                'auxiliar_ci'    => 'required|string|exists:Usuario,ci',
                'periodo_id'     => 'required|integer|exists:Periodo,id',
                'laboratorio_id' => 'required|integer|exists:Laboratorio,id',
                'lat'            => 'nullable|numeric|between:-90,90',
                'long'           => 'nullable|numeric|between:-180,180',
            ]);
            $h = $this->cargaHorariaService->crear_horario_auxiliar($v);
            return response()->apiSuccess(['horario_auxiliar' => $h], 'Turno de auxiliar registrado.', 201);
        } catch (ValidationException $e) {
            return response()->apiError('Datos inválidos.', $e->errors(), 422);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 409);
        }
    }

    public function eliminar_horario_auxiliar(int $id)
    {
        try {
            $this->cargaHorariaService->eliminar_horario_auxiliar($id);
            return response()->apiSuccess(null, 'Turno de auxiliar eliminado.');
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        }
    }

    public function consultar_disponibilidad(Request $request)
    {
        try {
            $v = $request->validate([
                'fecha'          => 'nullable|date_format:Y-m-d',
                'laboratorio_id' => 'nullable|integer|exists:Laboratorio,id',
                'labarotario_id' => 'nullable|integer|exists:Laboratorio,id',
                'hora_inicio'    => 'nullable|date_format:H:i',
                'hora_fin'       => 'nullable|date_format:H:i',
            ]);

            $v['laboratorio_id'] = $v['laboratorio_id'] ?? $v['labarotario_id'] ?? null;

            return response()->apiSuccess([
                'disponibilidad' => $this->cargaHorariaService->consultar_disponibilidad($v),
            ], 'Disponibilidad consultada.');
        } catch (ValidationException $e) {
            return response()->apiError('Parámetros de consulta inválidos.', $e->errors(), 422);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }
}
