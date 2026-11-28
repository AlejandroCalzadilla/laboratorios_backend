<?php

namespace App\Services;

use App\Models\HorarioAuxiliar;
use App\Models\HorarioLaboratorio;
use App\Models\Laboratorio;
use App\Models\Periodo;
use App\Models\PermutaHorario;
use App\Models\Reserva;
use App\Models\Usuario;
use Carbon\Carbon;
use DomainException;
use Illuminate\Support\Facades\DB;

class GestionReservasService
{
    public const ETIQUETAS_PRIORIDAD = [
        4 => 'Prioridad 4 · Decano',
        3 => 'Prioridad 3 · Director / Encargado',
        2 => 'Prioridad 2 · Docente',
        1 => 'Prioridad 1 · Auxiliar',
        0 => 'Sin prioridad · Estudiante',
    ];

    public function __construct(
        protected NotificacionService $notificacionService
    ) {}

    /**
     * Resuelve dinámicamente qué auxiliar(es) estarán asignados al laboratorio en la fecha y hora
     * de una reserva o consulta de disponibilidad, cruzando horario_auxiliares y Permuta_horario (ACEPTADA).
     */
    public function obtenerAuxiliaresAsignados(int $laboratorioId, string $fecha, string $horaInicio, string $horaFin): array
    {
        $diaIso = Carbon::parse($fecha)->dayOfWeekIso; // 1 = Lunes .. 7 = Domingo
        if ($diaIso === 7) {
            return [];
        }

        $periodoIds = Periodo::where('activo', true)
            ->where('fecha_apertura', '<=', $fecha)
            ->where('fecha_finalizacion', '>=', $fecha)
            ->pluck('id');

        if ($periodoIds->isEmpty()) {
            $periodoIds = Periodo::where('activo', true)->pluck('id');
        }

        if ($periodoIds->isEmpty()) {
            return [];
        }

        $turnos = HorarioAuxiliar::with('auxiliar')
            ->where('laboratorio_id', $laboratorioId)
            ->whereIn('periodo_id', $periodoIds)
            ->where('dia_semana', $diaIso)
            ->where('hora_inicio', '<', $horaFin)
            ->where('hora_fin', '>', $horaInicio)
            ->orderBy('hora_inicio')
            ->get();

        $resultado = [];

        foreach ($turnos as $turno) {
            $permuta = PermutaHorario::with(['horarioOrigen.auxiliar', 'horarioDestino.auxiliar'])
                ->where('estado', 'ACEPTADA')
                ->where('fecha_permuta', $fecha)
                ->where(function ($q) use ($turno) {
                    $q->where('horario_origen_id', $turno->id)
                      ->orWhere('horario_destino_id', $turno->id);
                })
                ->first();

            $auxReal = $turno->auxiliar;
            $esPermuta = false;
            $auxOriginal = null;
            $motivoPermuta = null;

            if ($permuta) {
                $esPermuta = true;
                $auxOriginal = $turno->auxiliar?->nombre_completo;
                $motivoPermuta = $permuta->motivo;
                if ((int) $permuta->horario_origen_id === (int) $turno->id) {
                    $auxReal = $permuta->horarioDestino?->auxiliar ?? $auxReal;
                } else {
                    $auxReal = $permuta->horarioOrigen?->auxiliar ?? $auxReal;
                }
            }

            if ($auxReal) {
                $resultado[] = [
                    'ci'               => $auxReal->ci,
                    'nombre'           => $auxReal->nombre_completo,
                    'email'            => $auxReal->email,
                    'telefono'         => $auxReal->telefono,
                    'turno_inicio'     => substr((string) $turno->hora_inicio, 0, 5),
                    'turno_fin'        => substr((string) $turno->hora_fin, 0, 5),
                    'es_permuta'       => $esPermuta,
                    'auxiliar_titular' => $auxOriginal,
                    'motivo_permuta'   => $motivoPermuta,
                ];
            }
        }

        return $resultado;
    }

    public function listar(array $filtros): array
    {
        $query = Reserva::with(['laboratorio', 'solicitante', 'aprobador', 'desplazadaPor.solicitante'])
            ->orderByDesc('fecha_reserva')
            ->orderBy('hora_inicio')
            ->orderBy('fecha_solicitud');

        if (!empty($filtros['laboratorio_id'])) {
            $query->where('laboratorio_id', (int) $filtros['laboratorio_id']);
        }
        if (!empty($filtros['desde'])) {
            $query->where('fecha_reserva', '>=', $filtros['desde']);
        }
        if (!empty($filtros['hasta'])) {
            $query->where('fecha_reserva', '<=', $filtros['hasta']);
        }
        if (!empty($filtros['estado'])) {
            $query->where('estado', strtoupper((string) $filtros['estado']));
        }
        if (!empty($filtros['solicitante_ci'])) {
            $query->where('solicitante_ci', (string) $filtros['solicitante_ci']);
        }

        return $query->get()->map(fn (Reserva $r) => $this->formatearReserva($r))->values()->all();
    }

    public function solicitantes(?string $q = null): array
    {
        $query = Usuario::where('activo', true)
            ->where(function ($sub) {
                $sub->where('is_decano', true)
                    ->orWhere('is_director', true)
                    ->orWhere('is_encargado', true)
                    ->orWhere('is_docente', true)
                    ->orWhere('is_auxiliar', true);
            })
            ->orderBy('apellidos')
            ->orderBy('nombres');

        if ($q !== null && trim($q) !== '') {
            $like = '%' . trim($q) . '%';
            $query->where(function ($sub) use ($like) {
                $sub->where('nombres', 'ILIKE', $like)
                    ->orWhere('apellidos', 'ILIKE', $like)
                    ->orWhere('ci', 'ILIKE', $like)
                    ->orWhere('email', 'ILIKE', $like);
            });
        }

        return $query->limit(30)->get()->map(fn (Usuario $u) => [
            'ci'        => $u->ci,
            'id'        => $u->ci,
            'nombre'    => $u->nombre_completo,
            'email'     => $u->email,
            'rol'       => $u->getRolPrincipal(),
            'prioridad' => $u->getNivelPrioridad(),
            'nivel'     => self::ETIQUETAS_PRIORIDAD[$u->getNivelPrioridad()] ?? 'Normal',
        ])->values()->all();
    }

    /**
     * Proceso de Reserva Automática + Prioridades + Excepciones (Observaciones 3 a 13).
     */
    public function crear(string $actorCi, array $data): array
    {
        $solicitanteCi = (string) ($data['solicitante_ci'] ?? $actorCi);
        $solicitante = Usuario::find($solicitanteCi);
        if (!$solicitante || !$solicitante->activo) {
            throw new DomainException('El usuario solicitante no existe o está inactivo.', 404);
        }

        // Punto 13: Revisar normativa - Estudiante regular NO puede reservar laboratorio directamente
        $prioridad = $solicitante->getNivelPrioridad();
        if ($prioridad <= 0) {
            throw new DomainException(
                'Según la normativa facultativa vigente, los estudiantes regulares no están habilitados para reservar laboratorios directamente. Deben gestionar la solicitud a través de un docente o auxiliar.',
                403
            );
        }

        $labId = (int) ($data['laboratorio_id'] ?? $data['labarotario_id']);
        $lab = Laboratorio::find($labId);
        if (!$lab) {
            throw new DomainException('Laboratorio no encontrado.', 404);
        }

        if (!$lab->estado) {
            throw new DomainException(
                "El laboratorio {$lab->nombre} ({$lab->codigo}) se encuentra inhabilitado temporalmente para reservas.",
                409
            );
        }

        $fecha = $data['fecha_reserva'] ?? $data['fecha_uso'];
        $hi = strlen($data['hora_inicio']) === 5 ? $data['hora_inicio'] . ':00' : $data['hora_inicio'];
        $hf = strlen($data['hora_fin']) === 5 ? $data['hora_fin'] . ':00' : $data['hora_fin'];

        if ($hf <= $hi) {
            throw new DomainException('La hora de finalización debe ser posterior a la hora de inicio.', 422);
        }

        $diaIso = Carbon::parse($fecha)->dayOfWeekIso;
        if ($diaIso === 7) {
            throw new DomainException('Los domingos no se realizan actividades ni reservas en laboratorios.', 422);
        }

        // Punto 4: Verificar conflicto con clases fijas de horario_laboratorio
        $claseConflicto = HorarioLaboratorio::with(['grupoPeriodo.grupo.materia'])
            ->where('laboratorio_id', $labId)
            ->where('dia_semana', $diaIso)
            ->where('hora_inicio', '<', $hf)
            ->where('hora_fin', '>', $hi)
            ->orderBy('hora_inicio')
            ->first();

        if ($claseConflicto) {
            $mat = $claseConflicto->grupoPeriodo?->grupo?->materia;
            $grp = $claseConflicto->grupoPeriodo?->grupo;
            $doc = $claseConflicto->grupoPeriodo?->docente;
            $cHi = substr((string) $claseConflicto->hora_inicio, 0, 5);
            $cHf = substr((string) $claseConflicto->hora_fin, 0, 5);
            $nombreMat = $mat ? "{$mat->sigla} ({$mat->nombre})" : 'Clase regular';
            $codigoGrp = $grp ? " Grupo {$grp->codigo}" : '';
            $docText = $doc ? " · Docente: {$doc}" : '';

            throw new DomainException(
                "El laboratorio {$lab->codigo} ({$lab->nombre}) no está disponible porque existe una clase registrada de {$nombreMat}{$codigoGrp} de {$cHi} a {$cHf}{$docText}.",
                409
            );
        }

        // Puntos 3, 5, 7, 8, 9, 10, 11, 12: Evaluar reservas existentes en orden FIFO y por jerarquía
        $conflictos = Reserva::with('solicitante')
            ->where('laboratorio_id', $labId)
            ->where('fecha_reserva', $fecha)
            ->where('estado', 'APROBADA')
            ->where('hora_inicio', '<', $hf)
            ->where('hora_fin', '>', $hi)
            ->orderBy('fecha_solicitud', 'asc')
            ->get();

        if ($conflictos->isEmpty()) {
            // PROCESO NORMAL: Libre -> Aprobar automáticamente SIN intervención manual del encargado
            $reserva = DB::transaction(function () use ($fecha, $hi, $hf, $data, $prioridad, $labId, $solicitante) {
                return Reserva::create([
                    'fecha_solicitud'        => now(),
                    'fecha_reserva'          => $fecha,
                    'hora_inicio'            => $hi,
                    'hora_fin'               => $hf,
                    'motivo'                 => $data['motivo'],
                    'prioridad'              => $prioridad,
                    'es_excepcion'           => false,
                    'estado'                 => 'APROBADA',
                    'observacion_resolucion' => 'Reserva aprobada automáticamente al verificarse disponibilidad libre.',
                    'laboratorio_id'         => $labId,
                    'solicitante_ci'         => $solicitante->ci,
                    'aprobador_ci'           => null,
                ]);
            });

            $auxiliares = $this->obtenerAuxiliaresAsignados($labId, $fecha, $hi, $hf);
            $txtAux = !empty($auxiliares)
                ? collect($auxiliares)->map(fn ($a) => $a['nombre'] . ($a['es_permuta'] ? ' (por permuta)' : ''))->join(', ')
                : 'Sin auxiliar asignado en este turno';

            // Informar al Encargado (sin requerir aprobación)
            $this->notificacionService->notificarEncargados(
                "Reserva automática confirmada · {$lab->codigo}",
                "El {$solicitante->getRolPrincipal()} {$solicitante->nombre_completo} reservó {$lab->nombre} el {$fecha} de " . substr($hi, 0, 5) . " a " . substr($hf, 0, 5) . ". Motivo: {$data['motivo']}. Auxiliar en turno: {$txtAux}."
            );

            $reserva->load(['laboratorio', 'solicitante']);
            return [
                'http_status'          => 201,
                'reserva'              => $this->formatearReserva($reserva),
                'auxiliares_asignados' => $auxiliares,
                'es_excepcion'         => false,
                'mensaje_detalle'      => "Reserva realizada correctamente en {$lab->codigo} ({$lab->nombre}) el {$fecha} de " . substr($hi, 0, 5) . " a " . substr($hf, 0, 5) . ". Auxiliar asignado: {$txtAux}.",
            ];
        }

        // Ocupado por reserva previa: verificar si la nueva solicitud tiene MAYOR prioridad
        $maxPrioridadExistente = (int) $conflictos->max('prioridad');
        $primera = $conflictos->first();

        if ($prioridad <= $maxPrioridadExistente) {
            $nom = $primera->solicitante?->nombre_completo ?? 'otro usuario';
            $rol = $primera->solicitante?->getRolPrincipal() ?? 'Usuario';
            $pHi = substr((string) $primera->hora_inicio, 0, 5);
            $pHf = substr((string) $primera->hora_fin, 0, 5);
            $fSol = Carbon::parse($primera->fecha_solicitud)->format('d/m/Y H:i');

            throw new DomainException(
                "El laboratorio {$lab->codigo} ({$lab->nombre}) ya fue reservado por {$nom} ({$rol}, prioridad {$primera->prioridad}) de {$pHi} a {$pHf}. Motivo: \"{$primera->motivo}\". Solicitud registrada el {$fSol} (orden FIFO respetado).",
                409
            );
        }

        // PROCESO EXCEPCIONAL: Prioridad superior -> registrar EN_CONFLICTO y notificar afectados + encargados
        $reservaExcepcion = DB::transaction(function () use ($fecha, $hi, $hf, $data, $prioridad, $labId, $solicitante, $conflictos) {
            return Reserva::create([
                'fecha_solicitud'        => now(),
                'fecha_reserva'          => $fecha,
                'hora_inicio'            => $hi,
                'hora_fin'               => $hf,
                'motivo'                 => $data['motivo'],
                'prioridad'              => $prioridad,
                'es_excepcion'           => true,
                'estado'                 => 'EN_CONFLICTO',
                'observacion_resolucion' => "Solicitud prioritaria ({$solicitante->getRolPrincipal()}) pendiente de resolución frente a " . $conflictos->count() . " reserva(s) previa(s).",
                'laboratorio_id'         => $labId,
                'solicitante_ci'         => $solicitante->ci,
                'aprobador_ci'           => null,
            ]);
        });

        // Notificar a los afectados (Punto 10)
        $afectadosCis = $conflictos->pluck('solicitante_ci')->unique()->all();
        $this->notificacionService->enviar(
            "Aviso de Reserva Prioritaria en {$lab->codigo}",
            "Por instrucción de {$solicitante->getRolPrincipal()} ({$solicitante->nombre_completo}) se solicitó realizar la actividad prioritaria \"{$data['motivo']}\" en {$lab->nombre} el {$fecha} de " . substr($hi, 0, 5) . " a " . substr($hf, 0, 5) . ". Por favor coordine una nueva reserva con el encargado del laboratorio.",
            $afectadosCis
        );

        // Notificar al Encargado para coordinar la excepción
        $this->notificacionService->notificarEncargados(
            "Excepción de Prioridad pendiente · {$lab->codigo}",
            "{$solicitante->getRolPrincipal()} {$solicitante->nombre_completo} (Prioridad {$prioridad}) solicitó {$lab->nombre} el {$fecha} (" . substr($hi, 0, 5) . "-" . substr($hf, 0, 5) . "), desplazando potencialmente " . $conflictos->count() . " reserva(s). Se notificó a los afectados para coordinación."
        );

        $reservaExcepcion->load(['laboratorio', 'solicitante']);

        return [
            'http_status'        => 202,
            'reserva'            => $this->formatearReserva($reservaExcepcion),
            'es_excepcion'       => true,
            'reservas_afectadas' => $conflictos->map(fn (Reserva $c) => $this->formatearReserva($c))->values()->all(),
            'mensaje_detalle'    => "Conflicto detectado con reserva de menor prioridad. Su solicitud se registró como EXCEPCIÓN prioritaria ({$solicitante->getRolPrincipal()}) y se notificó al usuario afectado y al Encargado para coordinar la reasignación.",
        ];
    }

    /**
     * El Encargado / Autoridad aprueba una solicitud excepcional desplazando las de menor prioridad.
     */
    public function resolverExcepcion(string $actorCi, int $reservaId, ?string $observacion = null): array
    {
        $actor = Usuario::find($actorCi);
        if (!$actor || (!$actor->is_encargado && !$actor->is_director && !$actor->is_decano)) {
            throw new DomainException('Solo el Encargado de Laboratorio o una Autoridad pueden resolver excepciones de prioridad.', 403);
        }

        return DB::transaction(function () use ($actor, $reservaId, $observacion) {
            $prioritaria = Reserva::with(['laboratorio', 'solicitante'])->find($reservaId);
            if (!$prioritaria) {
                throw new DomainException('Reserva excepcional no encontrada.', 404);
            }
            if ($prioritaria->estado !== 'EN_CONFLICTO') {
                throw new DomainException('Esta reserva no se encuentra pendiente de resolución de conflicto.', 422);
            }

            $solapadas = Reserva::with('solicitante')
                ->where('laboratorio_id', $prioritaria->laboratorio_id)
                ->where('fecha_reserva', $prioritaria->fecha_reserva)
                ->where('estado', 'APROBADA')
                ->where('id', '<>', $prioritaria->id)
                ->where('hora_inicio', '<', $prioritaria->hora_fin)
                ->where('hora_fin', '>', $prioritaria->hora_inicio)
                ->get();

            foreach ($solapadas as $afectada) {
                if ((int) $afectada->prioridad >= (int) $prioritaria->prioridad) {
                    throw new DomainException('No se puede desplazar una reserva de igual o mayor prioridad.', 409);
                }
                $afectada->update([
                    'estado'                 => 'DESPLAZADA',
                    'desplazada_por_id'      => $prioritaria->id,
                    'observacion_resolucion' => "Desplazada por actividad prioritaria #{$prioritaria->id} ({$prioritaria->solicitante?->getRolPrincipal()}): {$prioritaria->motivo}.",
                ]);
            }

            $prioritaria->update([
                'estado'                 => 'APROBADA',
                'aprobador_ci'           => $actor->ci,
                'observacion_resolucion' => $observacion ?: "Excepción aprobada por {$actor->nombre_completo}. Se desplazaron " . $solapadas->count() . " reserva(s) previa(s).",
            ]);

            $labNombre = $prioritaria->laboratorio?->nombre ?? 'Laboratorio';
            $rango = substr((string) $prioritaria->hora_inicio, 0, 5) . ' a ' . substr((string) $prioritaria->hora_fin, 0, 5);

            // Notificar a desplazados
            $afectadosCis = $solapadas->pluck('solicitante_ci')->unique()->all();
            if (!empty($afectadosCis)) {
                $this->notificacionService->enviar(
                    "Reserva desplazada por actividad prioritaria",
                    "Su reserva del {$prioritaria->fecha_reserva} de {$rango} en {$labNombre} fue marcada como DESPLAZADA debido a la aprobación de la actividad prioritaria \"{$prioritaria->motivo}\" ({$prioritaria->solicitante?->getRolPrincipal()}). Coordina un nuevo horario con el Encargado.",
                    $afectadosCis
                );
            }

            // Notificar confirmación al solicitante prioritario
            $this->notificacionService->enviar(
                "Excepción aprobada · {$labNombre}",
                "Tu reserva prioritaria del {$prioritaria->fecha_reserva} ({$rango}) en {$labNombre} fue APROBADA.",
                [$prioritaria->solicitante_ci]
            );

            $prioritaria->refresh();
            $prioritaria->load(['laboratorio', 'solicitante', 'aprobador']);

            return $this->formatearReserva($prioritaria);
        });
    }

    public function rechazarExcepcion(string $actorCi, int $reservaId, ?string $observacion = null): array
    {
        $actor = Usuario::find($actorCi);
        if (!$actor || (!$actor->is_encargado && !$actor->is_director && !$actor->is_decano)) {
            throw new DomainException('Solo el Encargado o Autoridad pueden rechazar excepciones.', 403);
        }

        $reserva = Reserva::with(['laboratorio', 'solicitante'])->find($reservaId);
        if (!$reserva) {
            throw new DomainException('Reserva no encontrada.', 404);
        }

        $reserva->update([
            'estado'                 => 'RECHAZADA',
            'aprobador_ci'           => $actor->ci,
            'observacion_resolucion' => $observacion ?: 'Solicitud excepcional rechazada tras coordinación.',
        ]);

        $this->notificacionService->enviar(
            'Solicitud excepcional rechazada',
            "Tu solicitud prioritaria en {$reserva->laboratorio?->nombre} ({$reserva->fecha_reserva}) fue rechazada tras coordinación. Motivo: {$reserva->observacion_resolucion}",
            [$reserva->solicitante_ci]
        );

        return $this->formatearReserva($reserva);
    }

    public function cancelar(string $actorCi, int $reservaId): array
    {
        $actor = Usuario::find($actorCi);
        $reserva = Reserva::with(['laboratorio', 'solicitante'])->find($reservaId);
        if (!$reserva) {
            throw new DomainException('Reserva no encontrada.', 404);
        }

        $esAutoridad = $actor && ($actor->is_encargado || $actor->is_director || $actor->is_decano);
        if ($reserva->solicitante_ci !== $actorCi && !$esAutoridad) {
            throw new DomainException('Solo el solicitante o una autoridad pueden cancelar esta reserva.', 403);
        }

        $reserva->update([
            'estado'                 => 'CANCELADA',
            'observacion_resolucion' => 'Cancelada por ' . ($actor?->nombre_completo ?? $actorCi),
        ]);

        return $this->formatearReserva($reserva);
    }

    public function formatearReserva(Reserva $r): array
    {
        $hi = substr((string) $r->hora_inicio, 0, 5);
        $hf = substr((string) $r->hora_fin, 0, 5);

        $auxiliares = $r->laboratorio_id && $r->fecha_reserva
            ? $this->obtenerAuxiliaresAsignados((int) $r->laboratorio_id, (string) $r->fecha_reserva, (string) $r->hora_inicio, (string) $r->hora_fin)
            : [];

        return [
            'id'                     => $r->id,
            'fecha_solicitud'        => $r->fecha_solicitud,
            'fecha_reserva'          => $r->fecha_reserva,
            'fecha_uso'              => $r->fecha_reserva, // alias compatibilidad
            'hora_inicio'            => $hi,
            'hora_fin'               => $hf,
            'motivo'                 => $r->motivo,
            'prioridad'              => (int) $r->prioridad,
            'prioridad_label'        => self::ETIQUETAS_PRIORIDAD[(int) $r->prioridad] ?? 'Normal',
            'es_excepcion'           => (bool) $r->es_excepcion,
            'estado'                 => $r->estado,
            'observacion_resolucion' => $r->observacion_resolucion,
            'laboratorio_id'         => $r->laboratorio_id,
            'labarotario_id'         => $r->laboratorio_id,
            'laboratorio'            => $r->laboratorio ? [
                'id'       => $r->laboratorio->id,
                'codigo'   => $r->laboratorio->codigo,
                'nombre'   => $r->laboratorio->nombre,
                'edificio' => $r->laboratorio->edificio,
                'piso'     => $r->laboratorio->piso,
            ] : null,
            'solicitante_ci'         => $r->solicitante_ci,
            'solicitante'            => $r->solicitante ? [
                'ci'     => $r->solicitante->ci,
                'id'     => $r->solicitante->ci,
                'nombre' => $r->solicitante->nombre_completo,
                'email'  => $r->solicitante->email,
                'rol'    => $r->solicitante->getRolPrincipal(),
            ] : null,
            'aprobador_ci'           => $r->aprobador_ci,
            'aprobador'              => $r->aprobador ? $r->aprobador->nombre_completo : ($r->estado === 'APROBADA' ? 'Automática (Sistema)' : null),
            'desplazada_por_id'      => $r->desplazada_por_id,
            'auxiliares_asignados'   => $auxiliares,
        ];
    }
}
