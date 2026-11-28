<?php

namespace App\Repositories;

use App\Models\Carrera;
use App\Models\CierreLaboratorio;
use App\Models\Grupo;
use App\Models\Materia;
use App\Models\Periodo;
use App\Models\Usuario;
use Illuminate\Database\Eloquent\Collection;

class ConfiguracionSemestralRepository
{
    /* ===================== PERIODO ===================== */

    public function listar_periodos(): Collection
    {
        return Periodo::withCount('grupos')
            ->with('cierresLaboratorio')
            ->orderByDesc('gestion')
            ->orderByDesc('semestre')
            ->get();
    }

    public function buscar_periodo(int $id): ?Periodo
    {
        return Periodo::withCount('grupos')->with('cierresLaboratorio')->find($id);
    }

    // Periodo + cierres + grupos (docente, materia y las carreras de la materia por carrera_materia)
    public function buscar_periodo_completo(int $id): ?Periodo
    {
        return Periodo::with([
            'cierresLaboratorio',
            'grupos.docente',
            'grupos.materia.carreras',
        ])->find($id);
    }

    public function periodos_por_ids(array $ids): Collection
    {
        return Periodo::whereIn('id', $ids)->get();
    }

    public function existe_periodo(int $gestion, $semestre, ?int $ignorar_id = null): bool
    {
        return Periodo::where('gestion', $gestion)
            ->where('semestre', $semestre)
            ->when($ignorar_id, fn ($q) => $q->where('id', '!=', $ignorar_id))
            ->exists();
    }

    public function crear_periodo(array $datos): Periodo
    {
        return Periodo::create($datos);
    }

    public function actualizar_periodo(Periodo $periodo, array $datos): Periodo
    {
        $periodo->update($datos);
        return $periodo;
    }

    // Inserta/sincroniza la tabla intermedia periodo_cierre_laboratorio a partir de los ids de cierres
    public function sincronizar_cierres_de_periodo(Periodo $periodo, array $cierre_ids): void
    {
        $periodo->cierresLaboratorio()->sync($cierre_ids);
    }

    public function eliminar_periodo(Periodo $periodo): void
    {
        $periodo->cierresLaboratorio()->detach();
        $periodo->delete();
    }

    /* ================= CIERRE_LABORATORIO ================= */

    public function listar_cierres(?int $periodo_id = null): Collection
    {
        return CierreLaboratorio::with('periodos')
            ->when($periodo_id, fn ($q) => $q->whereHas(
                'periodos',
                fn ($p) => $p->where('periodo.id', $periodo_id)
            ))
            ->orderByDesc('fecha')
            ->orderBy('hora_inicio')
            ->get();
    }

    public function buscar_cierre(int $id): ?CierreLaboratorio
    {
        return CierreLaboratorio::with('periodos')->find($id);
    }

    public function cierres_por_ids(array $ids): Collection
    {
        return CierreLaboratorio::whereIn('id', $ids)->get();
    }

    public function crear_cierre(array $datos): CierreLaboratorio
    {
        return CierreLaboratorio::create($datos);
    }

    public function actualizar_cierre(CierreLaboratorio $cierre, array $datos): CierreLaboratorio
    {
        $cierre->update($datos);
        return $cierre;
    }

    public function sincronizar_periodos_de_cierre(CierreLaboratorio $cierre, array $periodo_ids): void
    {
        $cierre->periodos()->sync($periodo_ids);
    }

    public function eliminar_cierre(CierreLaboratorio $cierre): void
    {
        $cierre->periodos()->detach();
        $cierre->delete();
    }

    /* ======================== GRUPO ======================== */

    public function listar_grupos(?int $periodo_id = null, ?int $materia_id = null, ?int $usuario_id = null): Collection
    {
        return Grupo::with(['materia', 'periodo', 'docente'])
            ->when($periodo_id, fn ($q) => $q->where('periodo_id', $periodo_id))
            ->when($materia_id, fn ($q) => $q->where('materia_id', $materia_id))
            ->when($usuario_id, fn ($q) => $q->where('usuario_id', $usuario_id))
            ->orderBy('periodo_id')->orderBy('materia_id')->orderBy('nombre')
            ->get();
    }

    public function buscar_grupo(int $id): ?Grupo
    {
        return Grupo::with(['materia', 'periodo', 'docente'])->find($id);
    }

    public function existe_grupo(string $nombre, int $materia_id, int $periodo_id, ?int $ignorar_id = null): bool
    {
        return Grupo::where('nombre', $nombre)
            ->where('materia_id', $materia_id)
            ->where('periodo_id', $periodo_id)
            ->when($ignorar_id, fn ($q) => $q->where('id', '!=', $ignorar_id))
            ->exists();
    }

    public function usuario_tiene_rol(int $usuario_id, string $rol): bool
    {
        return Usuario::where('id', $usuario_id)
            ->whereHas('roles', fn ($q) => $q->where('nombre', $rol))
            ->exists();
    }

    public function crear_grupo(array $datos): Grupo
    {
        return Grupo::create($datos);
    }

    public function actualizar_grupo(Grupo $grupo, array $datos): Grupo
    {
        $grupo->update($datos);
        return $grupo;
    }

    public function eliminar_grupo(Grupo $grupo): void
    {
        $grupo->horarios()->detach();   // tabla intermedia grupo_horario
        $grupo->delete();
    }

    /* ======================= MATERIA ======================= */

    public function listar_materias(): Collection
    {
        return Materia::withCount('grupos')->with('carreras')->orderBy('nombre')->get();
    }

    public function buscar_materia(int $id): ?Materia
    {
        return Materia::withCount('grupos')->with('carreras')->find($id);
    }

    public function crear_materia(array $datos): Materia
    {
        return Materia::create($datos);
    }

    public function actualizar_materia(Materia $materia, array $datos): Materia
    {
        $materia->update($datos);
        return $materia;
    }

    // Inserta/sincroniza la tabla intermedia carrera_materia.
    // $carreras = [carrera_id => ['nivel_academico' => X], ...]
    public function sincronizar_carreras_de_materia(Materia $materia, array $carreras): void
    {
        $materia->carreras()->sync($carreras);
    }

    public function eliminar_materia(Materia $materia): void
    {
        $materia->carreras()->detach();
        $materia->delete();
    }

    /* ======================= CARRERA ======================= */

    public function listar_carreras(): Collection
    {
        return Carrera::withCount(['usuarios', 'materias'])->orderBy('nombre')->get();
    }

    public function buscar_carrera(int $id): ?Carrera
    {
        return Carrera::withCount(['usuarios', 'materias'])->find($id);
    }

    public function crear_carrera(array $datos): Carrera
    {
        return Carrera::create($datos);
    }

    public function actualizar_carrera(Carrera $carrera, array $datos): Carrera
    {
        $carrera->update($datos);
        return $carrera;
    }

    public function eliminar_carrera(Carrera $carrera): void
    {
        $carrera->delete();
    }
}