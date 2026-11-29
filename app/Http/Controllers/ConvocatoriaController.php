<?php

namespace App\Http\Controllers;

use App\Models\Convocatoria;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
use Throwable;

class ConvocatoriaController
{
    public function index(Request $request)
    {
        try {
            $query = Convocatoria::with(['periodo', 'creador'])
                ->orderByRaw("CASE WHEN estado = 'VIGENTE' THEN 0 WHEN estado = 'BORRADOR' THEN 1 ELSE 2 END")
                ->orderByDesc('fecha_publicacion')
                ->orderByDesc('id');

            if ($request->filled('estado')) {
                $query->where('estado', strtoupper((string) $request->query('estado')));
            }

            $convocatorias = $query->get()->map(fn (Convocatoria $c) => $this->formatear($c));

            return response()->apiSuccess(['convocatorias' => $convocatorias], 'Convocatorias listadas correctamente.');
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }

    public function store(Request $request)
    {
        try {
            if (Convocatoria::where('estado', 'VIGENTE')->exists()) {
                return response()->apiError(
                    'Ya existe una convocatoria vigente activa. Debes cerrarla o eliminarla antes de crear una nueva.',
                    null,
                    409
                );
            }

            $data = $request->validate([
                'titulo'             => 'required|string|max:200',
                'descripcion'        => 'required|string',
                'requisitos'         => 'required|string',
                'fecha_publicacion'  => 'nullable|date',
                'fecha_inicio'       => 'required|date',
                'fecha_cierre'       => 'required|date|after_or_equal:fecha_inicio',
                'fecha_examen'       => 'nullable|date',
                'lugar_presentacion' => 'nullable|string|max:200',
                'estado'             => 'nullable|in:VIGENTE,CERRADA,BORRADOR',
                'periodo_id'         => 'nullable|integer|exists:Periodo,id',
                'creado_por_ci'      => 'nullable|string|exists:Usuario,ci',
            ]);

            $estadoNuevo = strtoupper((string) ($data['estado'] ?? 'VIGENTE'));
            if ($estadoNuevo === 'VIGENTE' && Convocatoria::where('estado', 'VIGENTE')->exists()) {
                return response()->apiError(
                    'Ya existe una convocatoria vigente activa. Debes cerrarla o eliminarla antes de crear una nueva.',
                    null,
                    409
                );
            }

            $conv = Convocatoria::create([
                'titulo'             => $data['titulo'],
                'descripcion'        => $data['descripcion'],
                'requisitos'         => $data['requisitos'],
                'fecha_publicacion'  => $data['fecha_publicacion'] ?? now()->toDateString(),
                'fecha_inicio'       => $data['fecha_inicio'],
                'fecha_cierre'       => $data['fecha_cierre'],
                'fecha_examen'       => $data['fecha_examen'] ?? null,
                'lugar_presentacion' => $data['lugar_presentacion'] ?? null,
                'estado'             => $estadoNuevo,
                'periodo_id'         => $data['periodo_id'] ?? null,
                'creado_por_ci'      => $data['creado_por_ci'] ?? $request->header('X-Usuario-Ci') ?? $request->header('X-Usuario-Id'),
            ]);

            $conv->load(['periodo', 'creador']);
            return response()->apiSuccess(['convocatoria' => $this->formatear($conv)], 'Convocatoria creada exitosamente.', 201);
        } catch (ValidationException $e) {
            return response()->apiError('Error de validación.', $e->errors(), 422);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }

    public function update(Request $request, int $id)
    {
        try {
            $conv = Convocatoria::find($id);
            if (!$conv) {
                return response()->apiError('Convocatoria no encontrada.', null, 404);
            }

            $data = $request->validate([
                'titulo'             => 'sometimes|string|max:200',
                'descripcion'        => 'sometimes|string',
                'requisitos'         => 'sometimes|string',
                'fecha_publicacion'  => 'sometimes|date',
                'fecha_inicio'       => 'sometimes|date',
                'fecha_cierre'       => 'sometimes|date',
                'fecha_examen'       => 'sometimes|nullable|date',
                'lugar_presentacion' => 'sometimes|nullable|string|max:200',
                'estado'             => 'sometimes|in:VIGENTE,CERRADA,BORRADOR',
                'periodo_id'         => 'sometimes|nullable|integer|exists:Periodo,id',
            ]);

            if (
                isset($data['estado']) &&
                strtoupper((string) $data['estado']) === 'VIGENTE' &&
                Convocatoria::where('estado', 'VIGENTE')->where('id', '!=', $id)->exists()
            ) {
                return response()->apiError(
                    'Ya existe otra convocatoria vigente activa. Debes cerrarla antes de activar esta.',
                    null,
                    409
                );
            }

            $conv->update($data);
            $conv->load(['periodo', 'creador']);

            return response()->apiSuccess(['convocatoria' => $this->formatear($conv)], 'Convocatoria actualizada exitosamente.');
        } catch (ValidationException $e) {
            return response()->apiError('Error de validación.', $e->errors(), 422);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }

    public function destroy(int $id)
    {
        $conv = Convocatoria::find($id);
        if (!$conv) {
            return response()->apiError('Convocatoria no encontrada.', null, 404);
        }
        $conv->delete();
        return response()->apiSuccess(null, 'Convocatoria eliminada.');
    }

    private function formatear(Convocatoria $c): array
    {
        return [
            'id'                 => $c->id,
            'titulo'             => $c->titulo,
            'descripcion'        => $c->descripcion,
            'requisitos'         => $c->requisitos,
            'fecha_publicacion'  => $c->fecha_publicacion,
            'fecha_inicio'       => $c->fecha_inicio,
            'fecha_cierre'       => $c->fecha_cierre,
            'fecha_examen'       => $c->fecha_examen,
            'lugar_presentacion' => $c->lugar_presentacion,
            'estado'             => $c->estado,
            'periodo_id'         => $c->periodo_id,
            'periodo'            => $c->periodo ? [
                'id'       => $c->periodo->id,
                'gestion'  => $c->periodo->gestion,
                'semestre' => $c->periodo->semestre,
            ] : null,
            'creador'            => $c->creador ? $c->creador->nombre_completo : null,
        ];
    }
}

