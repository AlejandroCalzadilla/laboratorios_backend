<?php

namespace App\Repositories;

use App\Models\Asistencia;
use App\Models\Horario;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;

/**
 * Solo habla con la base de datos. Sin reglas de negocio.
 */
class ControlAsistenciaRepository
{
    // Variantes con/sin tilde por si la columna horario.dia las guarda distinto
    private const DIAS = [
        0 => ['domingo'],
        1 => ['lunes'],
        2 => ['martes'],
        3 => ['miércoles', 'miercoles'],
        4 => ['jueves'],
        5 => ['viernes'],
        6 => ['sábado', 'sabado'],
    ];

    public function variantesDia(int $diaSemana): array
    {
        return self::DIAS[$diaSemana];
    }

    /** Roles del usuario (nombres) */
    public function tieneRol(int $usuarioId, string $rol): bool
    {
        return DB::table('usuario_rol')
            ->join('rol', 'rol.id', '=', 'usuario_rol.rol_id')
            ->where('usuario_rol.usuario_id', $usuarioId)
            ->where('rol.nombre', $rol)
            ->exists();
    }

    public function buscarHorario(int $horarioId): ?Horario
    {
        return Horario::with('labarotario')->find($horarioId);
    }

    /**
     * Horarios de un día de la semana con sus auxiliares asignados (usuario_horario).
     * Si se pasa $usuarioId, solo devuelve los horarios de ese auxiliar.
     * Si se pasa $horarioId, solo ese horario.
     */
    public function horariosConAuxiliares(int $diaSemana, ?int $usuarioId = null, ?int $horarioId = null, ?array $franja = null): Collection
    {
        $query = Horario::query()
            ->with([
                'labarotario',
                'usuarios' => function ($q) use ($usuarioId) {
                    $q->whereHas('roles', fn ($r) => $r->where('nombre', 'Auxiliar'));
                    if ($usuarioId) {
                        $q->where('usuario.id', $usuarioId);
                    }
                },
            ])
            ->whereIn(DB::raw('LOWER(dia)'), $this->variantesDia($diaSemana))
            ->orderBy('hora_inicio');

        if ($horarioId) {
            $query->where('id', $horarioId);
        }
        // Franja = [desde, hasta] por hora de inicio (turno mañana / tarde / noche)
        if ($franja) {
            $query->whereTime('hora_inicio', '>=', $franja[0])
                  ->whereTime('hora_inicio', '<=', $franja[1]);
        }
        if ($usuarioId) {
            $query->whereHas('usuarios', fn ($q) => $q->where('usuario.id', $usuarioId));
        }

        return $query->get();
    }

    /** Asistencias de una fecha indexadas por "usuario_id-horario_id" */
    public function asistenciasDelDia(string $fecha, array $horarioIds): Collection
    {
        return Asistencia::whereDate('fecha', $fecha)
            ->whereIn('horario_id', $horarioIds)
            ->get()
            ->keyBy(fn ($a) => $a->usuario_id . '-' . $a->horario_id);
    }

    public function buscarAsistencia(int $usuarioId, int $horarioId, string $fecha): ?Asistencia
    {
        return Asistencia::where('usuario_id', $usuarioId)
            ->where('horario_id', $horarioId)
            ->whereDate('fecha', $fecha)
            ->first();
    }

    /** Crea o actualiza el registro de asistencia (uno por auxiliar, horario y fecha) */
    public function registrar(int $usuarioId, int $horarioId, string $fecha, array $datos): Asistencia
    {
        return Asistencia::updateOrCreate(
            ['usuario_id' => $usuarioId, 'horario_id' => $horarioId, 'fecha' => $fecha],
            $datos
        );
    }

    /** ¿El auxiliar está asignado a este horario? */
    public function auxiliarEnHorario(int $usuarioId, int $horarioId): bool
    {
        return DB::table('usuario_horario')
            ->where('usuario_id', $usuarioId)
            ->where('horario_id', $horarioId)
            ->exists();
    }

    /** IDs de auxiliares asignados a un horario */
    public function idsAuxiliaresDeHorario(int $horarioId): array
    {
        return DB::table('usuario_horario')
            ->join('usuario_rol', 'usuario_rol.usuario_id', '=', 'usuario_horario.usuario_id')
            ->join('rol', 'rol.id', '=', 'usuario_rol.rol_id')
            ->where('usuario_horario.horario_id', $horarioId)
            ->where('rol.nombre', 'Auxiliar')
            ->pluck('usuario_horario.usuario_id')
            ->unique()
            ->values()
            ->all();
    }
}