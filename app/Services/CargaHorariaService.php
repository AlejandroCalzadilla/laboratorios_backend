<?php

namespace App\Services;

use App\Models\GrupoPeriodo;
use App\Models\HorarioAuxiliar;
use App\Models\HorarioLaboratorio;
use App\Models\Laboratorio;
use App\Models\Periodo;
use App\Models\Reserva;
use Carbon\Carbon;
use DomainException;

class CargaHorariaService
{
    public const DIAS = [
        1 => 'Lunes',
        2 => 'Martes',
        3 => 'Miércoles',
        4 => 'Jueves',
        5 => 'Viernes',
        6 => 'Sábado',
    ];

    public function __construct(
        protected GestionReservasService $reservasService
    ) {}

    public function listar_laboratorios(): array
    {
        return Laboratorio::orderBy('codigo')->orderBy('nombre')->get()->map(fn (Laboratorio $l) => [
            'id'        => $l->id,
            'codigo'    => $l->codigo,
            'nombre'    => $l->nombre,
            'capacidad' => $l->capacidad,
            'estado'    => (bool) $l->estado,
            'edificio'  => $l->edificio,
            'piso'      => $l->piso,
        ])->values()->all();
    }

    public function crear_laboratorio(array $data): Laboratorio
    {
        return Laboratorio::create([
            'codigo'    => $data['codigo'],
            'nombre'    => $data['nombre'],
            'capacidad' => (int) ($data['capacidad'] ?? 30),
            'estado'    => $data['estado'] ?? true,
            'edificio'  => $data['edificio'] ?? null,
            'piso'      => isset($data['piso']) ? (int) $data['piso'] : null,
        ]);
    }

    public function modificar_laboratorio(int $id, array $data): Laboratorio
    {
        $lab = Laboratorio::find($id);
        if (!$lab) {
            throw new DomainException('Laboratorio no encontrado.', 404);
        }
        $lab->update($data);
        return $lab->refresh();
    }

    public function eliminar_laboratorio(int $id): void
    {
        $lab = Laboratorio::find($id);
        if (!$lab) {
            throw new DomainException('Laboratorio no encontrado.', 404);
        }
        $lab->delete();
    }

    public function desactivar_laboratorio(int $id): Laboratorio
    {
        $lab = Laboratorio::find($id);
        if (!$lab) {
            throw new DomainException('Laboratorio no encontrado.', 404);
        }
        $lab->update(['estado' => false]);
        return $lab->refresh();
    }

    public function activar_laboratorio(int $id): Laboratorio
    {
        $lab = Laboratorio::find($id);
        if (!$lab) {
            throw new DomainException('Laboratorio no encontrado.', 404);
        }
        $lab->update(['estado' => true]);
        return $lab->refresh();
    }

    public function listar_horarios(array $filtros = []): array
    {
        $query = HorarioLaboratorio::with(['laboratorio', 'grupoPeriodo.grupo.materia', 'grupoPeriodo.periodo'])
            ->orderBy('laboratorio_id')
            ->orderBy('dia_semana')
            ->orderBy('hora_inicio');

        if (!empty($filtros['laboratorio_id'])) {
            $query->where('laboratorio_id', (int) $filtros['laboratorio_id']);
        }
        if (!empty($filtros['dia_semana'])) {
            $query->where('dia_semana', (int) $filtros['dia_semana']);
        }
        if (!empty($filtros['periodo_id'])) {
            $pid = (int) $filtros['periodo_id'];
            $query->whereHas('grupoPeriodo', fn ($q) => $q->where('periodo_id', $pid));
        }

        return $query->get()->map(fn (HorarioLaboratorio $h) => [
            'id'               => $h->id,
            'dia_semana'       => $h->dia_semana,
            'dia'              => self::DIAS[$h->dia_semana] ?? (string) $h->dia_semana,
            'hora_inicio'      => substr((string) $h->hora_inicio, 0, 5),
            'hora_fin'         => substr((string) $h->hora_fin, 0, 5),
            'laboratorio_id'   => $h->laboratorio_id,
            'laboratorio'      => $h->laboratorio?->nombre,
            'lab_codigo'       => $h->laboratorio?->codigo,
            'grupo_periodo_id' => $h->grupo_periodo_id,
            'grupo'            => $h->grupoPeriodo?->grupo?->codigo,
            'materia_sigla'    => $h->grupoPeriodo?->grupo?->materia?->sigla,
            'materia_nombre'   => $h->grupoPeriodo?->grupo?->materia?->nombre,
            'docente'          => $h->grupoPeriodo?->docente,
            'periodo_id'       => $h->grupoPeriodo?->periodo_id,
        ])->values()->all();
    }

    public function crear_horario(array $data): HorarioLaboratorio
    {
        $dia = (int) $data['dia_semana'];
        $hi = strlen($data['hora_inicio']) === 5 ? $data['hora_inicio'] . ':00' : $data['hora_inicio'];
        $hf = strlen($data['hora_fin']) === 5 ? $data['hora_fin'] . ':00' : $data['hora_fin'];
        $labId = (int) $data['laboratorio_id'];

        $gp = GrupoPeriodo::with('grupo.materia')->find((int) $data['grupo_periodo_id']);
        if (!$gp) {
            throw new DomainException('Grupo de periodo no encontrado.', 404);
        }

        $lab = Laboratorio::find($labId);
        if (!$lab) {
            throw new DomainException('Laboratorio no encontrado.', 404);
        }
        if (!$lab->estado) {
            throw new DomainException('El laboratorio se encuentra desactivado y no acepta nuevas asignaciones de horario.', 422);
        }

        // Validar solapamiento de clase en mismo laboratorio/día/periodo
        $choque = HorarioLaboratorio::with(['grupoPeriodo.grupo.materia'])
            ->where('laboratorio_id', $labId)
            ->where('dia_semana', $dia)
            ->where('hora_inicio', '<', $hf)
            ->where('hora_fin', '>', $hi)
            ->whereHas('grupoPeriodo', fn ($q) => $q->where('periodo_id', $gp->periodo_id))
            ->first();

        if ($choque) {
            $mat = $choque->grupoPeriodo?->grupo?->materia?->sigla ?? 'Materia';
            throw new DomainException(
                "El horario se solapa con la clase {$mat} (" . substr((string) $choque->hora_inicio, 0, 5) . " - " . substr((string) $choque->hora_fin, 0, 5) . ").",
                409
            );
        }

        return HorarioLaboratorio::create([
            'dia_semana'       => $dia,
            'hora_inicio'      => $hi,
            'hora_fin'         => $hf,
            'grupo_periodo_id' => $gp->id,
            'laboratorio_id'   => $labId,
        ]);
    }

    public function eliminar_horario(int $id): void
    {
        $h = HorarioLaboratorio::find($id);
        if (!$h) {
            throw new DomainException('Horario no encontrado.', 404);
        }
        $h->delete();
    }

    public function listar_horarios_auxiliares(array $filtros = []): array
    {
        $query = HorarioAuxiliar::with(['auxiliar', 'laboratorio', 'periodo'])
            ->orderBy('laboratorio_id')
            ->orderBy('dia_semana')
            ->orderBy('hora_inicio');

        if (!empty($filtros['laboratorio_id'])) $query->where('laboratorio_id', (int) $filtros['laboratorio_id']);
        if (!empty($filtros['auxiliar_ci']))    $query->where('auxiliar_ci', (string) $filtros['auxiliar_ci']);
        if (!empty($filtros['periodo_id']))     $query->where('periodo_id', (int) $filtros['periodo_id']);

        return $query->get()->map(fn (HorarioAuxiliar $h) => [
            'id'                 => $h->id,
            'dia_semana'         => $h->dia_semana,
            'dia'                => self::DIAS[$h->dia_semana] ?? (string) $h->dia_semana,
            'hora_inicio'        => substr((string) $h->hora_inicio, 0, 5),
            'hora_fin'           => substr((string) $h->hora_fin, 0, 5),
            'lat'                => (float) $h->lat,
            'long'               => (float) $h->long,
            'auxiliar_ci'        => $h->auxiliar_ci,
            'auxiliar_nombre'    => $h->auxiliar?->nombre_completo,
            'periodo_id'         => $h->periodo_id,
            'periodo'            => $h->periodo ? "{$h->periodo->gestion}-{$h->periodo->semestre}" : null,
            'laboratorio_id'     => $h->laboratorio_id,
            'laboratorio_codigo' => $h->laboratorio?->codigo,
            'laboratorio_nombre' => $h->laboratorio?->nombre,
        ])->values()->all();
    }

    public function crear_horario_auxiliar(array $data): HorarioAuxiliar
    {
        $lab = Laboratorio::find((int) $data['laboratorio_id']);
        if (!$lab) {
            throw new DomainException('Laboratorio no encontrado.', 404);
        }
        if (!$lab->estado) {
            throw new DomainException('El laboratorio se encuentra desactivado y no acepta nuevas asignaciones.', 422);
        }

        $hi = strlen($data['hora_inicio']) === 5 ? $data['hora_inicio'] . ':00' : $data['hora_inicio'];
        $hf = strlen($data['hora_fin']) === 5 ? $data['hora_fin'] . ':00' : $data['hora_fin'];

        return HorarioAuxiliar::create([
            'dia_semana'     => (int) $data['dia_semana'],
            'hora_inicio'    => $hi,
            'hora_fin'       => $hf,
            'lat'            => $data['lat'] ?? -17.776500,
            'long'           => $data['long'] ?? -63.195100,
            'auxiliar_ci'    => (string) $data['auxiliar_ci'],
            'periodo_id'     => (int) $data['periodo_id'],
            'laboratorio_id' => (int) $data['laboratorio_id'],
        ]);
    }

    public function eliminar_horario_auxiliar(int $id): void
    {
        $h = HorarioAuxiliar::find($id);
        if (!$h) {
            throw new DomainException('Turno de auxiliar no encontrado.', 404);
        }
        $h->delete();
    }

    /**
     * Punto 2 y 4: Consulta de disponibilidad clara por laboratorio y fecha, sin depender de IDs memorizados,
     * informando clases fijas, reservas (con motivo/prioridad) y auxiliares de turno efectivos (con permutas).
     */
    public function consultar_disponibilidad(array $params): array
    {
        $fecha = $params['fecha'] ?? now()->toDateString();
        $diaIso = Carbon::parse($fecha)->dayOfWeekIso;
        $diaNombre = self::DIAS[$diaIso] ?? 'Domingo';

        $labQuery = Laboratorio::orderBy('codigo');
        if (!empty($params['laboratorio_id'])) {
            $labQuery->where('id', (int) $params['laboratorio_id']);
        } else {
            $labQuery->where('estado', true);
        }
        $labs = $labQuery->get();

        $resultadoLabs = [];
        foreach ($labs as $lab) {
            $clases = HorarioLaboratorio::with(['grupoPeriodo.grupo.materia'])
                ->where('laboratorio_id', $lab->id)
                ->where('dia_semana', $diaIso)
                ->orderBy('hora_inicio')
                ->get()
                ->map(fn (HorarioLaboratorio $h) => [
                    'tipo'        => 'CLASE',
                    'hora_inicio' => substr((string) $h->hora_inicio, 0, 5),
                    'hora_fin'    => substr((string) $h->hora_fin, 0, 5),
                    'titulo'      => ($h->grupoPeriodo?->grupo?->materia?->sigla ?? 'Clase') . ' · Gr. ' . ($h->grupoPeriodo?->grupo?->codigo ?? ''),
                    'detalle'     => ($h->grupoPeriodo?->grupo?->materia?->nombre ?? '') . ($h->grupoPeriodo?->docente ? " · {$h->grupoPeriodo->docente}" : ''),
                ]);

            $reservas = Reserva::with('solicitante')
                ->where('laboratorio_id', $lab->id)
                ->where('fecha_reserva', $fecha)
                ->whereIn('estado', ['APROBADA', 'EN_CONFLICTO'])
                ->orderBy('hora_inicio')
                ->get()
                ->map(fn (Reserva $r) => [
                    'tipo'           => 'RESERVA',
                    'reserva_id'     => $r->id,
                    'estado'         => $r->estado,
                    'prioridad'      => (int) $r->prioridad,
                    'hora_inicio'    => substr((string) $r->hora_inicio, 0, 5),
                    'hora_fin'       => substr((string) $r->hora_fin, 0, 5),
                    'titulo'         => $r->solicitante?->nombre_completo . ' (' . ($r->solicitante?->getRolPrincipal() ?? 'Usuario') . ')',
                    'detalle'        => $r->motivo,
                ]);

            $auxiliares = $this->reservasService->obtenerAuxiliaresAsignados($lab->id, $fecha, '07:00:00', '23:00:00');

            // Verificar rango específico si el usuario preguntó por una franja
            $disponibilidadFranja = null;
            if (!empty($params['hora_inicio']) && !empty($params['hora_fin'])) {
                $hi = substr((string) $params['hora_inicio'], 0, 5);
                $hf = substr((string) $params['hora_fin'], 0, 5);

                $motivos = [];
                if (!$lab->estado) {
                    $motivos[] = "El laboratorio {$lab->codigo} está inhabilitado.";
                }
                if ($diaIso === 7) {
                    $motivos[] = "Los domingos no hay atención en laboratorios.";
                }
                foreach ($clases as $c) {
                    if ($c['hora_inicio'] < $hf && $c['hora_fin'] > $hi) {
                        $motivos[] = "Clase registrada de {$c['titulo']} ({$c['hora_inicio']} a {$c['hora_fin']}).";
                    }
                }
                foreach ($reservas as $r) {
                    if ($r['estado'] === 'APROBADA' && $r['hora_inicio'] < $hf && $r['hora_fin'] > $hi) {
                        $motivos[] = "Ya reservado por {$r['titulo']} de {$r['hora_inicio']} a {$r['hora_fin']} ({$r['detalle']}).";
                    }
                }

                $disponibilidadFranja = [
                    'libre'               => empty($motivos),
                    'motivos'             => $motivos,
                    'auxiliares_en_franja'=> $this->reservasService->obtenerAuxiliaresAsignados($lab->id, $fecha, $hi . ':00', $hf . ':00'),
                ];
            }

            $resultadoLabs[] = [
                'laboratorio'           => [
                    'id'        => $lab->id,
                    'codigo'    => $lab->codigo,
                    'nombre'    => $lab->nombre,
                    'capacidad' => $lab->capacidad,
                    'estado'    => (bool) $lab->estado,
                    'edificio'  => $lab->edificio,
                    'piso'      => $lab->piso,
                ],
                'clases'                => $clases->values()->all(),
                'reservas'              => $reservas->values()->all(),
                'auxiliares_asignados'  => $auxiliares,
                'evaluacion_franja'     => $disponibilidadFranja,
            ];
        }

        return [
            'fecha'        => $fecha,
            'dia_semana'   => $diaIso,
            'dia'          => $diaNombre,
            'laboratorios' => $resultadoLabs,
        ];
    }
}
