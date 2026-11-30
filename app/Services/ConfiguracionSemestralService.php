<?php

namespace App\Services;

use App\Models\Carrera;
use App\Models\Grupo;
use App\Models\GrupoPeriodo;
use App\Models\Materia;
use App\Models\Periodo;
use DomainException;

class ConfiguracionSemestralService
{
    public function listar_carreras(): array
    {
        return Carrera::orderBy('codigo')->get()->toArray();
    }

    public function crear_carrera(array $data): Carrera
    {
        return Carrera::create($data);
    }

    public function modificar_carrera(int $id, array $data): Carrera
    {
        $c = Carrera::find($id);
        if (!$c) throw new DomainException('Carrera no encontrada.', 404);
        $c->update($data);
        return $c->refresh();
    }

    public function eliminar_carrera(int $id): void
    {
        $c = Carrera::find($id);
        if (!$c) throw new DomainException('Carrera no encontrada.', 404);
        $c->delete();
    }

    public function listar_materias(): array
    {
        return Materia::orderBy('sigla')->get()->toArray();
    }

    public function crear_materia(array $data): Materia
    {
        return Materia::create([
            'sigla'  => strtoupper($data['sigla']),
            'nombre' => $data['nombre'],
            'codigo' => $data['codigo'] ?? ('MAT-' . strtoupper($data['sigla'])),
        ]);
    }

    public function modificar_materia(int $id, array $data): Materia
    {
        $m = Materia::find($id);
        if (!$m) throw new DomainException('Materia no encontrada.', 404);
        $m->update($data);
        return $m->refresh();
    }

    public function eliminar_materia(int $id): void
    {
        $m = Materia::find($id);
        if (!$m) throw new DomainException('Materia no encontrada.', 404);
        $m->delete();
    }

    public function listar_periodos(): array
    {
        return Periodo::orderByDesc('gestion')
            ->orderByDesc('semestre')
            ->get()
            ->map(fn (Periodo $p) => [
                'id'                 => $p->id,
                'gestion'            => $p->gestion,
                'semestre'           => $p->semestre,
                'fecha_apertura'     => $p->fecha_apertura,
                'fecha_finalizacion' => $p->fecha_finalizacion,
                'activo'             => (bool) $p->activo,
                'estado'             => (bool) $p->activo,
            ])
            ->values()
            ->all();
    }

    public function crear_periodo(array $data): Periodo
    {
        $gestion = (int) $data['gestion'];
        $semestre = (int) $data['semestre'];

        if (Periodo::where('gestion', $gestion)->where('semestre', $semestre)->exists()) {
            throw new DomainException('Ya existe un período registrado para esa gestión y semestre.', 409);
        }

        return Periodo::create([
            'gestion'            => $gestion,
            'semestre'           => $semestre,
            'fecha_apertura'     => $data['fecha_apertura'],
            'fecha_finalizacion' => $data['fecha_finalizacion'],
            'activo'             => $data['activo'] ?? $data['estado'] ?? true,
        ]);
    }

    public function modificar_periodo(int $id, array $data): Periodo
    {
        $p = Periodo::find($id);
        if (!$p) throw new DomainException('Periodo no encontrado.', 404);
        if (array_key_exists('estado', $data) && !array_key_exists('activo', $data)) {
            $data['activo'] = (bool) $data['estado'];
        }

        $nuevaGestion = array_key_exists('gestion', $data) ? (int) $data['gestion'] : (int) $p->gestion;
        $nuevoSemestre = array_key_exists('semestre', $data) ? (int) $data['semestre'] : (int) $p->semestre;
        if (Periodo::where('gestion', $nuevaGestion)->where('semestre', $nuevoSemestre)->where('id', '!=', $id)->exists()) {
            throw new DomainException('Ya existe un período registrado para esa gestión y semestre.', 409);
        }

        $p->update($data);
        return $p->refresh();
    }

    public function eliminar_periodo(int $id): void
    {
        $p = Periodo::find($id);
        if (!$p) throw new DomainException('Periodo no encontrado.', 404);
        $p->delete();
    }

    public function listar_grupos(array $filtros = []): array
    {
        $base = Grupo::with('materia')->orderBy('codigo')->get();

        $gruposPeriodo = GrupoPeriodo::with(['grupo.materia', 'periodo'])
            ->when(!empty($filtros['periodo_id']), fn ($q) => $q->where('periodo_id', (int) $filtros['periodo_id']))
            ->get()
            ->map(fn (GrupoPeriodo $gp) => [
                'id'               => $gp->id,
                'grupo_id'         => $gp->grupo_id,
                'codigo'           => $gp->grupo?->codigo,
                'nombre'           => $gp->grupo?->codigo,
                'materia_id'       => $gp->grupo?->materia_id,
                'materia_sigla'    => $gp->grupo?->materia?->sigla,
                'materia_nombre'   => $gp->grupo?->materia?->nombre,
                'periodo_id'       => $gp->periodo_id,
                'periodo'          => $gp->periodo ? "{$gp->periodo->gestion}-{$gp->periodo->semestre}" : null,
                'docente'          => $gp->docente,
            ])
            ->values()
            ->all();

        return [
            'grupos_periodo' => $gruposPeriodo,
            'grupos_base'    => $base->map(fn (Grupo $g) => [
                'id'             => $g->id,
                'codigo'         => $g->codigo,
                'nombre'         => $g->codigo,
                'materia_id'     => $g->materia_id,
                'materia_sigla'  => $g->materia?->sigla,
                'materia_nombre' => $g->materia?->nombre,
            ])->values()->all(),
        ];
    }

    public function crear_grupo(array $data): array
    {
        $grupo = Grupo::firstOrCreate([
            'codigo'     => strtoupper($data['codigo'] ?? $data['nombre']),
            'materia_id' => (int) $data['materia_id'],
        ]);

        if (!empty($data['periodo_id'])) {
            $gp = GrupoPeriodo::firstOrCreate(
                ['grupo_id' => $grupo->id, 'periodo_id' => (int) $data['periodo_id']],
                ['docente' => $data['docente'] ?? null]
            );
            return ['grupo' => $grupo, 'grupo_periodo' => $gp];
        }

        return ['grupo' => $grupo];
    }

    public function eliminar_grupo(int $id): void
    {
        $gp = GrupoPeriodo::find($id);
        if ($gp) {
            $gp->delete();
            return;
        }
        $g = Grupo::find($id);
        if ($g) {
            $g->delete();
            return;
        }
        throw new DomainException('Grupo no encontrado.', 404);
    }
}
