<?php

namespace App\Repositories;

use App\Models\CierreLaboratorio;
use App\Models\Grupo;
use App\Models\Horario;
use App\Models\Labarotario;
use App\Models\Periodo;
use Illuminate\Database\Eloquent\Collection;
use Illuminate\Support\Collection as ColeccionBase;

class CargaHorariaRepository
{
    /* ===================== PERIODO / GRUPO ===================== */

    // Ids de periodo que cumplen el filtro: periodo_id, o gestión y/o semestre (ej. 2026/1)
    public function ids_periodos(?int $periodo_id = null, ?int $gestion = null, ?int $semestre = null): array
    {
        return Periodo::when($periodo_id, fn ($q) => $q->where('id', $periodo_id))
            ->when($gestion, fn ($q) => $q->where('gestion', $gestion))
            ->when($semestre, fn ($q) => $q->where('semestre', $semestre))
            ->pluck('id')
            ->all();
    }

    public function buscar_grupo(int $id): ?Grupo
    {
        return Grupo::with('periodo')->find($id);
    }

    /* ===================== LABORATORIO ===================== */

    public function listar_laboratorios(?int $id = null): Collection
    {
        return Labarotario::withCount('horarios')
            ->when($id, fn ($q) => $q->where('id', $id))
            ->orderBy('nombre')
            ->get();
    }

    public function buscar_laboratorio(int $id): ?Labarotario
    {
        return Labarotario::withCount('horarios')->find($id);
    }

    public function crear_laboratorio(array $datos): Labarotario
    {
        return Labarotario::create($datos);
    }

    public function actualizar_laboratorio(Labarotario $lab, array $datos): Labarotario
    {
        $lab->update($datos);
        return $lab;
    }

    public function eliminar_laboratorio(Labarotario $lab): void
    {
        $lab->delete();
    }

    /* ======================= HORARIO ======================= */

    // $f = periodo_ids (array|null), estado (bool|null), grupo_id, labarotario_id, dia
    public function listar_horarios(array $f): Collection
    {
        $periodo_ids = $f['periodo_ids'] ?? null;
        $estado      = $f['estado'] ?? null;
        $grupo_id    = $f['grupo_id'] ?? null;

        // Restringe los grupos (y su tabla grupo_horario) por periodo, estado y grupo
        $restringir = function ($g) use ($periodo_ids, $estado, $grupo_id) {
            if ($periodo_ids !== null) {
                $g->whereIn('grupo.periodo_id', $periodo_ids);
            }
            if ($estado !== null) {
                $g->where('grupo_horario.estado', $estado);
            }
            if ($grupo_id) {
                $g->where('grupo.id', $grupo_id);
            }
        };

        $hay_filtro_grupo = $periodo_ids !== null || $estado !== null || $grupo_id;

        return Horario::with([
                'labarotario',
                'grupos' => function ($g) use ($restringir) {
                    $restringir($g);
                    $g->with(['materia', 'periodo', 'docente']);
                },
            ])
            ->when(!empty($f['labarotario_id']), fn ($q) => $q->where('labarotario_id', $f['labarotario_id']))
            ->when(!empty($f['dia']), fn ($q) => $q->where('dia', $f['dia']))
            ->when($hay_filtro_grupo, fn ($q) => $q->whereHas('grupos', $restringir))
            ->orderBy('labarotario_id')
            ->orderBy('dia')
            ->orderBy('hora_inicio')
            ->get();
    }

    public function buscar_horario(int $id): ?Horario
    {
        return Horario::with([
            'labarotario',
            'grupos' => fn ($g) => $g->with(['materia', 'periodo', 'docente']),
        ])->find($id);
    }

    public function crear_horario(array $datos): Horario
    {
        return Horario::create($datos);
    }

    public function actualizar_horario(Horario $horario, array $datos): Horario
    {
        $horario->update($datos);
        return $horario;
    }

    // Deja el horario ligado a UN grupo en grupo_horario (estado, es_parcial, fecha_parcial)
    public function sincronizar_grupo(Horario $horario, int $grupo_id, array $pivot): void
    {
        $horario->grupos()->sync([$grupo_id => $pivot]);
    }

    public function eliminar_horario(Horario $horario): void
    {
        $horario->grupos()->detach();   // tabla grupo_horario
        $horario->delete();
    }

    /* ============== CHOQUES (mismo laboratorio y periodo) ============== */

    // Horarios base ACTIVOS que se cruzan en el mismo laboratorio, día y periodo
    public function choques_base(int $lab_id, int $periodo_id, string $dia, string $inicio, string $fin, ?int $ignorar = null): Collection
    {
        return Horario::with('grupos.materia')
            ->where('labarotario_id', $lab_id)
            ->where('dia', $dia)
            ->where('hora_inicio', '<', $fin)
            ->where('hora_fin', '>', $inicio)
            ->when($ignorar, fn ($q) => $q->where('id', '!=', $ignorar))
            ->whereHas('grupos', fn ($g) => $g
                ->where('grupo.periodo_id', $periodo_id)
                ->where('grupo_horario.estado', true)
                ->where('grupo_horario.es_parcial', false))
            ->get();
    }

    // Parciales ACTIVOS que se cruzan en el mismo laboratorio, fecha y periodo
    public function choques_parcial(int $lab_id, int $periodo_id, string $fecha, string $inicio, string $fin, ?int $ignorar = null): Collection
    {
        return Horario::with('grupos.materia')
            ->where('labarotario_id', $lab_id)
            ->where('hora_inicio', '<', $fin)
            ->where('hora_fin', '>', $inicio)
            ->when($ignorar, fn ($q) => $q->where('id', '!=', $ignorar))
            ->whereHas('grupos', fn ($g) => $g
                ->where('grupo.periodo_id', $periodo_id)
                ->where('grupo_horario.estado', true)
                ->where('grupo_horario.es_parcial', true)
                ->where('grupo_horario.fecha_parcial', $fecha))
            ->get();
    }

    /* ============== CIERRES DE LABORATORIO ============== */

    // Cierres del periodo que caen en esa fecha Y cuyas horas se cruzan con el tramo
    // [inicio, fin]. Un cierre del mismo día pero en otras horas NO se devuelve
    // (el parcial puede registrarse fuera del horario del cierre).
    public function cierres_que_chocan(int $periodo_id, string $fecha, string $inicio, string $fin): Collection
    {
        return CierreLaboratorio::whereHas('periodos', fn ($p) => $p->whereKey($periodo_id))
            ->whereDate('fecha', $fecha)
            ->where('hora_inicio', '<', $fin)
            ->where('hora_fin', '>', $inicio)
            ->orderBy('hora_inicio')
            ->get();
    }

    /* ================== DISPONIBILIDAD ================== */

    // Horarios que ocupan un laboratorio un día: los base de ese día + los parciales de la fecha (si se indica)
    public function horarios_ocupados(int $lab_id, array $periodo_ids, string $dia, ?string $fecha = null): ColeccionBase
    {
        $base = Horario::with('grupos.materia')
            ->where('labarotario_id', $lab_id)
            ->where('dia', $dia)
            ->whereHas('grupos', fn ($g) => $g
                ->whereIn('grupo.periodo_id', $periodo_ids)
                ->where('grupo_horario.estado', true)
                ->where('grupo_horario.es_parcial', false))
            ->get();

        $parciales = $fecha
            ? Horario::with('grupos.materia')
                ->where('labarotario_id', $lab_id)
                ->whereHas('grupos', fn ($g) => $g
                    ->whereIn('grupo.periodo_id', $periodo_ids)
                    ->where('grupo_horario.estado', true)
                    ->where('grupo_horario.es_parcial', true)
                    ->where('grupo_horario.fecha_parcial', $fecha))
                ->get()
            : collect();

        return $base->concat($parciales)->sortBy('hora_inicio')->values();
    }
}