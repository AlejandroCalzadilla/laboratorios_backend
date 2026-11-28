<?php

namespace App\Repositories;

use App\Models\Horario;
use App\Models\Labarotario;
use App\Models\Reserva;
use App\Models\Usuario;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Acceso a datos del CU4 (Reservas). Aquí NO hay reglas de negocio: solo consultas.
 */
class GestionReservasRepository
{
    /** Ajusta si tu tabla de cierres de laboratorio se llama distinto. */
    private const TABLA_CIERRES = 'cierre_laboratorio';

    /** Consulta base: reserva + horario + laboratorio + solicitante + auxiliar asignado. */
    private function consultaBase()
    {
        $labs = (new Labarotario)->getTable();

        return DB::table('reserva_horario as rh')
            ->join('reserva as r', 'r.id', '=', 'rh.reserva_id')
            ->join('horario as h', 'h.id', '=', 'rh.horario_id')
            ->join("$labs as l", 'l.id', '=', 'h.labarotario_id')
            ->join('usuario as u', 'u.id', '=', 'r.usuario_solicitante_id')
            ->leftJoin('usuario as a', 'a.id', '=', 'r.usuario_auxiliar_asignado_id')
            ->select(
                'r.id',
                'r.fecha_solicitud',
                'r.usuario_solicitante_id',
                'r.usuario_auxiliar_asignado_id',
                'rh.horario_id',
                'rh.fecha_uso',
                'rh.estado',
                'rh.motivo',
                'h.dia',
                'h.hora_inicio',
                'h.hora_fin',
                'h.labarotario_id',
                'l.nombre as laboratorio',
                'u.nombres',
                'u.apellido_p',
                'u.apellido_m',
                'u.email',
                'a.nombres as aux_nombres',
                'a.apellido_p as aux_apellido_p',
                'a.apellido_m as aux_apellido_m',
                'a.email as aux_email'
            );
    }

    /* ============================ Consultas ============================ */

    public function listar(int $labId, string $desde, string $hasta): Collection
    {
        return $this->consultaBase()
            ->where('h.labarotario_id', $labId)
            ->whereBetween('rh.fecha_uso', [$desde, $hasta])
            ->orderBy('rh.fecha_uso')
            ->orderBy('h.hora_inicio')
            ->get();
    }

    public function porId(int $reservaId): ?object
    {
        return $this->consultaBase()->where('r.id', $reservaId)->first();
    }

    /** Reservas pendientes/aceptadas de un laboratorio en una fecha (ocupan el laboratorio). */
    public function reservasActivasDelDia(int $labId, string $fecha, ?int $excluirReservaId = null): Collection
    {
        $q = $this->consultaBase()
            ->where('h.labarotario_id', $labId)
            ->where('rh.fecha_uso', $fecha)
            ->whereIn('rh.estado', ['pendiente', 'aceptada']);

        if ($excluirReservaId) {
            $q->where('r.id', '!=', $excluirReservaId);
        }

        return $q->get();
    }

    /**
     * Reservas pendientes/aceptadas de CUALQUIER laboratorio en una fecha que ya tienen
     * auxiliar asignado (un auxiliar no puede atender dos a la vez).
     */
    public function reservasActivasConAuxiliar(string $fecha, ?int $excluirReservaId = null): Collection
    {
        $q = $this->consultaBase()
            ->where('rh.fecha_uso', $fecha)
            ->whereIn('rh.estado', ['pendiente', 'aceptada'])
            ->whereNotNull('r.usuario_auxiliar_asignado_id');

        if ($excluirReservaId) {
            $q->where('r.id', '!=', $excluirReservaId);
        }

        return $q->get();
    }

    /**
     * Clases (horarios de grupos) activas del laboratorio, de periodos vigentes.
     * El filtro por día / fecha de parcial lo hace el service.
     */
    public function clasesActivas(int $labId): Collection
    {
        return DB::table('horario as h')
            ->join('grupo_horario as gh', 'gh.horario_id', '=', 'h.id')
            ->join('grupo as g', 'g.id', '=', 'gh.grupo_id')
            ->join('periodo as p', 'p.id', '=', 'g.periodo_id')
            ->where('h.labarotario_id', $labId)
            ->where('gh.estado', true)
            ->where('p.estado', true)
            ->select('h.dia', 'h.hora_inicio', 'h.hora_fin', 'gh.es_parcial', 'gh.fecha_parcial')
            ->get();
    }

    /** Cierres de laboratorio de una fecha. Si la tabla no existe devuelve vacío. */
    public function cierresDeFecha(string $fecha): Collection
    {
        if (!Schema::hasTable(self::TABLA_CIERRES)) {
            return collect();
        }

        return DB::table(self::TABLA_CIERRES)
            ->where('fecha', $fecha)
            ->select('motivo', 'hora_inicio', 'hora_fin')
            ->get();
    }

    public function laboratorio(int $id, bool $bloquear = false): ?Labarotario
    {
        $q = Labarotario::query();
        if ($bloquear) {
            // Serializa reservas simultáneas sobre el mismo laboratorio
            $q->lockForUpdate();
        }
        return $q->find($id);
    }

    /** Usuarios que pueden figurar como solicitantes (activos y con correo), con sus roles. */
    public function solicitantes(?string $buscar): Collection
    {
        $q = Usuario::query()->with('roles')->where('estado', true)->whereNotNull('email');

        if ($buscar && trim($buscar) !== '') {
            $t = '%' . mb_strtolower(trim($buscar)) . '%';
            $q->where(function ($w) use ($t) {
                $w->whereRaw('LOWER(nombres) LIKE ?', [$t])
                    ->orWhereRaw('LOWER(apellido_p) LIKE ?', [$t])
                    ->orWhereRaw('LOWER(apellido_m) LIKE ?', [$t])
                    ->orWhereRaw('LOWER(email) LIKE ?', [$t]);
            });
        }

        return $q->orderBy('apellido_p')->orderBy('nombres')->limit(50)
            ->get(['id', 'nombres', 'apellido_p', 'apellido_m', 'email']);
    }

    public function usuarioConRoles(int $id): ?Usuario
    {
        return Usuario::with('roles')->find($id);
    }

    /** Usuarios activos con rol Auxiliar. */
    public function auxiliares(): Collection
    {
        return Usuario::query()
            ->where('estado', true)
            ->whereHas('roles', fn ($q) => $q->whereRaw('LOWER(nombre) = ?', ['auxiliar']))
            ->orderBy('apellido_p')->orderBy('nombres')
            ->get(['id', 'nombres', 'apellido_p', 'apellido_m', 'email']);
    }

    /**
     * Turnos de trabajo de los auxiliares: usuario_horario + horario.
     * Devuelve usuario_id, dia, hora_inicio y hora_fin de cada turno.
     */
    public function horariosAuxiliares(): Collection
    {
        return DB::table('usuario_horario as uh')
            ->join('horario as h', 'h.id', '=', 'uh.horario_id')
            ->select('uh.usuario_id', 'h.dia', 'h.hora_inicio', 'h.hora_fin')
            ->get();
    }

    /* ============================ Escritura ============================ */

    public function crearHorario(array $datos): Horario
    {
        return Horario::create($datos);
    }

    public function crearReserva(array $datos): Reserva
    {
        return Reserva::create($datos);
    }

    public function adjuntar(Reserva $reserva, int $horarioId, array $pivot): void
    {
        $reserva->horarios()->attach($horarioId, $pivot);
    }

    public function actualizarHorario(int $horarioId, array $datos): void
    {
        Horario::whereKey($horarioId)->update($datos);
    }

    public function actualizarReserva(int $reservaId, array $datos): void
    {
        Reserva::whereKey($reservaId)->update($datos);
    }

    public function actualizarPivot(int $reservaId, int $horarioId, array $datos): void
    {
        Reserva::findOrFail($reservaId)->horarios()->updateExistingPivot($horarioId, $datos);
    }

    /** Borra la reserva completa (pivote + reserva + su horario propio). */
    public function eliminarReserva(int $reservaId, int $horarioId): void
    {
        DB::table('reserva_horario')->where('reserva_id', $reservaId)->delete();
        Reserva::whereKey($reservaId)->delete();
        Horario::whereKey($horarioId)->delete();
    }
}