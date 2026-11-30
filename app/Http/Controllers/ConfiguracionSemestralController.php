<?php

namespace App\Http\Controllers;

use App\Services\ConfiguracionSemestralService;
use DomainException;
use Illuminate\Database\QueryException;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;
use Throwable;

class ConfiguracionSemestralController
{
    public function __construct(
        protected ConfiguracionSemestralService $service
    ) {}

    public function listar_carreras()
    {
        return response()->apiSuccess(['carreras' => $this->service->listar_carreras()], 'Carreras listadas.');
    }

    public function crear_carrera(Request $request)
    {
        try {
            $v = $request->validate([
                'codigo' => 'required|string|max:50|unique:Carrera,codigo',
                'nombre' => 'required|string|max:150',
                'sigla'  => 'required|string|max:20',
            ]);
            return response()->apiSuccess(['carrera' => $this->service->crear_carrera($v)], 'Carrera creada.', 201);
        } catch (ValidationException $e) {
            return response()->apiError('Datos inválidos.', $e->errors(), 422);
        }
    }

    public function modificar_carrera(Request $request, int $id)
    {
        try {
            $v = $request->validate([
                'codigo' => ['sometimes', 'string', 'max:50', Rule::unique('Carrera', 'codigo')->ignore($id)],
                'nombre' => 'sometimes|string|max:150',
                'sigla'  => 'sometimes|string|max:20',
            ]);
            return response()->apiSuccess(['carrera' => $this->service->modificar_carrera($id, $v)], 'Carrera actualizada.');
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        }
    }

    public function eliminar_carrera(int $id)
    {
        try {
            $this->service->eliminar_carrera($id);
            return response()->apiSuccess(null, 'Carrera eliminada.');
        } catch (Throwable $e) {
            return response()->apiError('No se puede eliminar la carrera: tiene periodos asociados.', null, 409);
        }
    }

    public function listar_materias()
    {
        return response()->apiSuccess(['materias' => $this->service->listar_materias()], 'Materias listadas.');
    }

    public function crear_materia(Request $request)
    {
        try {
            $v = $request->validate([
                'sigla'  => 'required|string|max:20|unique:Materia,sigla',
                'nombre' => 'required|string|max:150',
                'codigo' => 'nullable|string|max:50|unique:Materia,codigo',
            ]);
            return response()->apiSuccess(['materia' => $this->service->crear_materia($v)], 'Materia creada.', 201);
        } catch (ValidationException $e) {
            return response()->apiError('Datos inválidos.', $e->errors(), 422);
        }
    }

    public function modificar_materia(Request $request, int $id)
    {
        try {
            $v = $request->validate([
                'sigla'  => ['sometimes', 'string', 'max:20', Rule::unique('Materia', 'sigla')->ignore($id)],
                'nombre' => 'sometimes|string|max:150',
                'codigo' => ['sometimes', 'string', 'max:50', Rule::unique('Materia', 'codigo')->ignore($id)],
            ]);
            return response()->apiSuccess(['materia' => $this->service->modificar_materia($id, $v)], 'Materia actualizada.');
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        }
    }

    public function eliminar_materia(int $id)
    {
        try {
            $this->service->eliminar_materia($id);
            return response()->apiSuccess(null, 'Materia eliminada.');
        } catch (Throwable $e) {
            return response()->apiError('No se puede eliminar la materia: tiene grupos asociados.', null, 409);
        }
    }

    public function listar_periodos()
    {
        return response()->apiSuccess(['periodos' => $this->service->listar_periodos()], 'Periodos listados.');
    }

    public function crear_periodo(Request $request)
    {
        try {
            $v = $request->validate([
                'gestion'            => 'required|integer|min:2000|max:2100',
                'semestre'           => 'required|integer|in:1,2',
                'fecha_apertura'     => 'required|date',
                'fecha_finalizacion' => 'required|date|after:fecha_apertura',
                'activo'             => 'sometimes|boolean',
            ]);
            return response()->apiSuccess(['periodo' => $this->service->crear_periodo($v)], 'Periodo creado.', 201);
        } catch (ValidationException $e) {
            return response()->apiError('Datos inválidos.', $e->errors(), 422);
        } catch (QueryException $e) {
            $msg = str_contains($e->getMessage(), '23505')
                ? 'Ya existe un período registrado para esa gestión y semestre.'
                : $e->getMessage();
            return response()->apiError($msg, null, 409);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 409);
        }
    }

    public function modificar_periodo(Request $request, int $id)
    {
        try {
            $v = $request->validate([
                'gestion'            => 'sometimes|integer|min:2000|max:2100',
                'semestre'           => 'sometimes|integer|in:1,2',
                'fecha_apertura'     => 'sometimes|date',
                'fecha_finalizacion' => 'sometimes|date',
                'activo'             => 'sometimes|boolean',
                'estado'             => 'sometimes|boolean',
            ]);
            return response()->apiSuccess(['periodo' => $this->service->modificar_periodo($id, $v)], 'Periodo actualizado.');
        } catch (ValidationException $e) {
            return response()->apiError('Datos inválidos.', $e->errors(), 422);
        } catch (DomainException $e) {
            return response()->apiError($e->getMessage(), null, $e->getCode() ?: 404);
        } catch (QueryException $e) {
            $msg = str_contains($e->getMessage(), '23505')
                ? 'Ya existe un período registrado para esa gestión y semestre.'
                : $e->getMessage();
            return response()->apiError($msg, null, 409);
        }
    }

    public function eliminar_periodo(int $id)
    {
        try {
            $this->service->eliminar_periodo($id);
            return response()->apiSuccess(null, 'Periodo eliminado.');
        } catch (Throwable $e) {
            return response()->apiError('No se puede eliminar el periodo: existen registros relacionados.', null, 409);
        }
    }

    public function listar_grupos(Request $request)
    {
        $res = $this->service->listar_grupos($request->only(['periodo_id']));
        return response()->apiSuccess([
            'grupos'         => $res['grupos_periodo'],
            'grupos_periodo' => $res['grupos_periodo'],
            'grupos_base'    => $res['grupos_base'],
        ], 'Grupos listados.');
    }

    public function crear_grupo(Request $request)
    {
        try {
            $v = $request->validate([
                'codigo'     => 'required_without:nombre|string|max:20',
                'nombre'     => 'required_without:codigo|string|max:20',
                'materia_id' => 'required|integer|exists:Materia,id',
                'periodo_id' => 'nullable|integer|exists:Periodo,id',
                'docente'    => 'nullable|string|max:200',
            ]);
            return response()->apiSuccess($this->service->crear_grupo($v), 'Grupo creado.', 201);
        } catch (ValidationException $e) {
            return response()->apiError('Datos inválidos.', $e->errors(), 422);
        } catch (QueryException $e) {
            $msg = str_contains($e->getMessage(), '23505')
                ? 'Ese grupo ya se encuentra registrado para la materia y período seleccionados.'
                : $e->getMessage();
            return response()->apiError($msg, null, 409);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 409);
        }
    }

    public function eliminar_grupo(int $id)
    {
        try {
            $this->service->eliminar_grupo($id);
            return response()->apiSuccess(null, 'Grupo eliminado.');
        } catch (Throwable $e) {
            return response()->apiError('No se puede eliminar: existen horarios asociados.', null, 409);
        }
    }
}
