<?php

namespace App\Services;

use App\Events\MensajeEnviado;
use App\Events\MensajesLeidos;
use App\Models\Chat;
use App\Models\HorarioAuxiliar;
use App\Models\PermutaHorario;
use App\Models\Usuario;
use Carbon\Carbon;
use DomainException;
use Illuminate\Support\Facades\DB;

class GestionPermutasChatService
{
    public const DIAS = [1 => 'Lunes', 2 => 'Martes', 3 => 'Miércoles', 4 => 'Jueves', 5 => 'Viernes', 6 => 'Sábado'];

    public function listarPermutas(string $usuarioCi, ?string $tipo = null): array
    {
        $usuario = Usuario::find($usuarioCi);
        $esAutoridad = $usuario && ($usuario->is_decano || $usuario->is_director || $usuario->is_encargado);

        $query = PermutaHorario::with([
            'horarioOrigen.auxiliar',
            'horarioOrigen.laboratorio',
            'horarioDestino.auxiliar',
            'horarioDestino.laboratorio',
        ])->orderByDesc('fecha_solicitud');

        if (!$esAutoridad) {
            $query->where(function ($q) use ($usuarioCi, $tipo) {
                if ($tipo === 'enviadas') {
                    $q->whereHas('horarioOrigen', fn ($sub) => $sub->where('auxiliar_ci', $usuarioCi));
                } elseif ($tipo === 'recibidas') {
                    $q->whereHas('horarioDestino', fn ($sub) => $sub->where('auxiliar_ci', $usuarioCi));
                } else {
                    $q->whereHas('horarioOrigen', fn ($sub) => $sub->where('auxiliar_ci', $usuarioCi))
                      ->orWhereHas('horarioDestino', fn ($sub) => $sub->where('auxiliar_ci', $usuarioCi));
                }
            });
        }

        return $query->get()->map(fn (PermutaHorario $p) => $this->formatearPermuta($p))->values()->all();
    }

    public function listarHorariosUsuario(string $usuarioCi, ?string $fecha = null): array
    {
        $query = HorarioAuxiliar::with(['laboratorio', 'periodo'])
            ->where('auxiliar_ci', $usuarioCi)
            ->orderBy('dia_semana')
            ->orderBy('hora_inicio');

        if ($fecha) {
            $diaIso = Carbon::parse($fecha)->dayOfWeekIso;
            $query->where('dia_semana', $diaIso);
        }

        return $query->get()->map(fn (HorarioAuxiliar $h) => [
            'id'          => $h->id,
            'dia_semana'  => $h->dia_semana,
            'dia'         => self::DIAS[$h->dia_semana] ?? '',
            'hora_inicio' => substr((string) $h->hora_inicio, 0, 5),
            'hora_fin'    => substr((string) $h->hora_fin, 0, 5),
            'laboratorio' => $h->laboratorio ? "{$h->laboratorio->codigo} · {$h->laboratorio->nombre}" : null,
        ])->values()->all();
    }

    public function listarAuxiliaresDisponibles(string $usuarioCi): array
    {
        return HorarioAuxiliar::with(['auxiliar', 'laboratorio'])
            ->where('auxiliar_ci', '<>', $usuarioCi)
            ->orderBy('dia_semana')
            ->orderBy('hora_inicio')
            ->get()
            ->map(fn (HorarioAuxiliar $h) => [
                'horario_id'      => $h->id,
                'auxiliar_ci'     => $h->auxiliar_ci,
                'auxiliar_nombre' => $h->auxiliar?->nombre_completo,
                'dia'             => self::DIAS[$h->dia_semana] ?? '',
                'hora_inicio'     => substr((string) $h->hora_inicio, 0, 5),
                'hora_fin'        => substr((string) $h->hora_fin, 0, 5),
                'laboratorio'     => $h->laboratorio ? "{$h->laboratorio->codigo} · {$h->laboratorio->nombre}" : null,
            ])
            ->values()
            ->all();
    }

    public function solicitarPermuta(string $solicitanteCi, array $data): array
    {
        $origen = HorarioAuxiliar::find((int) $data['horario_origen_id']);
        $destino = HorarioAuxiliar::find((int) $data['horario_destino_id']);

        if (!$origen || !$destino) {
            throw new DomainException('Horario origen o destino no encontrado.', 404);
        }
        if ($origen->auxiliar_ci !== $solicitanteCi) {
            throw new DomainException('Solo podés solicitar permuta sobre un turno asignado a tu persona.', 403);
        }
        if ($origen->id === $destino->id) {
            throw new DomainException('El turno origen y destino deben ser distintos.', 422);
        }

        $p = PermutaHorario::create([
            'fecha_solicitud'    => now(),
            'fecha_permuta'      => $data['fecha_permuta'],
            'motivo'             => $data['motivo'] ?? null,
            'estado'             => 'PENDIENTE',
            'horario_origen_id'  => $origen->id,
            'horario_destino_id' => $destino->id,
        ]);

        $p->load(['horarioOrigen.auxiliar', 'horarioOrigen.laboratorio', 'horarioDestino.auxiliar', 'horarioDestino.laboratorio']);
        return $this->formatearPermuta($p);
    }

    public function responderPermuta(int $id, string $actorCi, string $estado): array
    {
        $p = PermutaHorario::with(['horarioOrigen', 'horarioDestino'])->find($id);
        if (!$p) throw new DomainException('Permuta no encontrada.', 404);

        $actor = Usuario::find($actorCi);
        $esAutoridad = $actor && ($actor->is_encargado || $actor->is_director || $actor->is_decano);
        $esReceptor = $p->horarioDestino?->auxiliar_ci === $actorCi;

        if (!$esReceptor && !$esAutoridad) {
            throw new DomainException('Solo el auxiliar receptor o el encargado pueden responder esta permuta.', 403);
        }

        $p->update(['estado' => strtoupper($estado)]);
        $p->load(['horarioOrigen.auxiliar', 'horarioOrigen.laboratorio', 'horarioDestino.auxiliar', 'horarioDestino.laboratorio']);
        return $this->formatearPermuta($p);
    }

    // ==================== CHAT INTERNO ====================

    public function obtenerBandeja(string $usuarioCi): array
    {
        $contactos = Usuario::where('ci', '<>', $usuarioCi)
            ->where('activo', true)
            ->orderBy('apellidos')
            ->get();

        return $contactos->map(function (Usuario $u) use ($usuarioCi) {
            $ultimo = Chat::where(function ($q) use ($usuarioCi, $u) {
                $q->where('emisor_ci', $usuarioCi)->where('receptor_ci', $u->ci);
            })->orWhere(function ($q) use ($usuarioCi, $u) {
                $q->where('emisor_ci', $u->ci)->where('receptor_ci', $usuarioCi);
            })->orderByDesc('fecha_envio')->orderByDesc('id')->first();

            $noLeidos = Chat::where('emisor_ci', $u->ci)
                ->where('receptor_ci', $usuarioCi)
                ->where('estado_lectura', false)
                ->count();

            return [
                'ci'             => $u->ci,
                'id'             => $u->ci,
                'nombre'         => $u->nombre_completo,
                'rol'            => $u->getRolPrincipal(),
                'ultimo_mensaje' => $ultimo?->contenido,
                'ultima_fecha'   => $ultimo?->fecha_envio,
                'no_leidos'      => $noLeidos,
            ];
        })->values()->all();
    }

    public function abrirConversacion(string $usuarioCi, string $contactoCi): array
    {
        $mensajes = Chat::where(function ($q) use ($usuarioCi, $contactoCi) {
            $q->where('emisor_ci', $usuarioCi)->where('receptor_ci', $contactoCi);
        })->orWhere(function ($q) use ($usuarioCi, $contactoCi) {
            $q->where('emisor_ci', $contactoCi)->where('receptor_ci', $usuarioCi);
        })->orderBy('fecha_envio')->orderBy('id')->get();

        $this->marcarLeido($usuarioCi, $contactoCi);

        return $mensajes->map(fn (Chat $m) => [
            'id'              => $m->id,
            'contenido'       => $m->contenido,
            'fecha_envio'     => $m->fecha_envio,
            'estado_lectura'  => (bool) $m->estado_lectura,
            'emisor_ci'       => $m->emisor_ci,
            'receptor_ci'     => $m->receptor_ci,
            'remitente_id'    => $m->emisor_ci,
            'destinatario_id' => $m->receptor_ci,
        ])->values()->all();
    }

    public function enviarMensaje(string $emisorCi, string $receptorCi, string $contenido): array
    {
        if ($emisorCi === $receptorCi) {
            throw new DomainException('No podés enviarte mensajes a vos mismo.', 422);
        }

        $chat = Chat::create([
            'contenido'      => $contenido,
            'fecha_envio'    => now(),
            'estado_lectura' => false,
            'emisor_ci'      => $emisorCi,
            'receptor_ci'    => $receptorCi,
        ]);

        try {
            broadcast(new MensajeEnviado($chat))->toOthers();
        } catch (\Throwable $ignored) {}

        return [
            'id'              => $chat->id,
            'contenido'       => $chat->contenido,
            'fecha_envio'     => $chat->fecha_envio,
            'estado_lectura'  => false,
            'emisor_ci'       => $chat->emisor_ci,
            'receptor_ci'     => $chat->receptor_ci,
            'remitente_id'    => $chat->emisor_ci,
            'destinatario_id' => $chat->receptor_ci,
        ];
    }

    public function marcarLeido(string $lectorCi, string $contactoCi): void
    {
        $updated = Chat::where('emisor_ci', $contactoCi)
            ->where('receptor_ci', $lectorCi)
            ->where('estado_lectura', false)
            ->update(['estado_lectura' => true]);

        if ($updated > 0) {
            try {
                broadcast(new MensajesLeidos($contactoCi, $lectorCi))->toOthers();
            } catch (\Throwable $ignored) {}
        }
    }

    private function formatearPermuta(PermutaHorario $p): array
    {
        return [
            'id'                 => $p->id,
            'fecha_solicitud'    => $p->fecha_solicitud,
            'fecha_permuta'      => $p->fecha_permuta,
            'fecha_ausencia'     => $p->fecha_permuta,
            'motivo'             => $p->motivo,
            'estado'             => $p->estado,
            'horario_origen_id'  => $p->horario_origen_id,
            'horario_destino_id' => $p->horario_destino_id,
            'solicitante'        => $p->horarioOrigen?->auxiliar ? [
                'ci'     => $p->horarioOrigen->auxiliar->ci,
                'nombre' => $p->horarioOrigen->auxiliar->nombre_completo,
            ] : null,
            'receptor'           => $p->horarioDestino?->auxiliar ? [
                'ci'     => $p->horarioDestino->auxiliar->ci,
                'nombre' => $p->horarioDestino->auxiliar->nombre_completo,
            ] : null,
            'turno_origen'       => $p->horarioOrigen ? [
                'dia'         => self::DIAS[$p->horarioOrigen->dia_semana] ?? '',
                'hora_inicio' => substr((string) $p->horarioOrigen->hora_inicio, 0, 5),
                'hora_fin'    => substr((string) $p->horarioOrigen->hora_fin, 0, 5),
                'laboratorio' => $p->horarioOrigen->laboratorio?->codigo,
            ] : null,
            'turno_destino'      => $p->horarioDestino ? [
                'dia'         => self::DIAS[$p->horarioDestino->dia_semana] ?? '',
                'hora_inicio' => substr((string) $p->horarioDestino->hora_inicio, 0, 5),
                'hora_fin'    => substr((string) $p->horarioDestino->hora_fin, 0, 5),
                'laboratorio' => $p->horarioDestino->laboratorio?->codigo,
            ] : null,
        ];
    }
}
