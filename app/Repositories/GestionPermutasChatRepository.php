<?php

namespace App\Repositories;

use App\Models\Chat;
use App\Models\Horario;
use App\Models\PermutaTurno;
use App\Models\Usuario;
use Illuminate\Support\Facades\DB;

class GestionPermutasChatRepository
{
    // =========================================================================
    // SECCIÓN: PERMUTAS TEMPORALES DE HORARIO
    // =========================================================================

    public function obtenerHorariosPorIds(array $horarioIds)
    {
        return Horario::with('labarotario')
            ->whereIn('id', $horarioIds)
            ->get();
    }

    public function obtenerHorariosDeUsuario(int $usuarioId)
    {
        return Horario::with('labarotario')
            ->whereHas('usuarios', function ($q) use ($usuarioId) {
                $q->where('usuario.id', $usuarioId);
            })
            ->orderBy('dia')
            ->orderBy('hora_inicio')
            ->get();
    }

    public function usuarioPoseeHorarios(int $usuarioId, array $horarioIds): bool
    {
        $cantidad = DB::table('usuario_horario')
            ->where('usuario_id', $usuarioId)
            ->whereIn('horario_id', $horarioIds)
            ->count();

        return $cantidad === count(array_unique($horarioIds));
    }

    public function existeSolicitudActiva(int $solicitanteId, string $fechaAusencia, array $horarioIds): bool
    {
        return PermutaTurno::where('usuario_solicitante_id', $solicitanteId)
            ->where('fecha_ausencia', $fechaAusencia)
            ->whereIn('estado', ['PENDIENTE', 'ACEPTADA'])
            ->whereHas('horarios', function ($q) use ($horarioIds) {
                $q->whereIn('horario.id', $horarioIds);
            })
            ->exists();
    }

    public function receptorTieneCruceHorarioFijo(int $receptorId, int|string $dia, string $horaInicio, string $horaFin): bool
    {
        return Horario::where('dia', $dia)
            ->where('hora_inicio', '<', $horaFin)
            ->where('hora_fin', '>', $horaInicio)
            ->whereHas('usuarios', function ($q) use ($receptorId) {
                $q->where('usuario.id', $receptorId);
            })
            ->exists();
    }

    public function receptorTieneCrucePermuta(
        int $receptorId,
        string $fechaAusencia,
        string $horaInicio,
        string $horaFin,
        ?int $excluirPermutaId = null
    ): bool {
        return PermutaTurno::where('usuario_receptor_id', $receptorId)
            ->where('fecha_ausencia', $fechaAusencia)
            ->where('estado', 'ACEPTADA')
            ->when($excluirPermutaId, fn ($q) => $q->where('id', '!=', $excluirPermutaId))
            ->whereHas('horarios', function ($q) use ($horaInicio, $horaFin) {
                $q->where('hora_inicio', '<', $horaFin)
                  ->where('hora_fin', '>', $horaInicio);
            })
            ->exists();
    }

    public function crearPermuta(array $datos, array $horarioIds): PermutaTurno
    {
        return DB::transaction(function () use ($datos, $horarioIds) {
            $permuta = PermutaTurno::create($datos);
            $permuta->horarios()->attach($horarioIds);

            return $permuta->load([
                'solicitante:id,nombres,apellido_p,apellido_m,foto',
                'receptor:id,nombres,apellido_p,apellido_m,foto',
                'horarios.labarotario',
            ]);
        });
    }

    public function buscarPermutaPorId(int $id): ?PermutaTurno
    {
        return PermutaTurno::with([
            'solicitante:id,nombres,apellido_p,apellido_m,foto',
            'receptor:id,nombres,apellido_p,apellido_m,foto',
            'horarios.labarotario',
        ])->find($id);
    }

    public function actualizarEstadoPermuta(PermutaTurno $permuta, string $estado): PermutaTurno
    {
        $permuta->estado = $estado;
        $permuta->save();

        return $permuta->fresh([
            'solicitante:id,nombres,apellido_p,apellido_m,foto',
            'receptor:id,nombres,apellido_p,apellido_m,foto',
            'horarios.labarotario',
        ]);
    }

    public function listarPermutasPorUsuario(int $usuarioId, ?string $filtro = null)
    {
        return PermutaTurno::with([
                'solicitante:id,nombres,apellido_p,apellido_m,foto',
                'receptor:id,nombres,apellido_p,apellido_m,foto',
                'horarios.labarotario',
            ])
            ->when($filtro === 'enviadas', fn ($q) => $q->where('usuario_solicitante_id', $usuarioId))
            ->when($filtro === 'recibidas', fn ($q) => $q->where('usuario_receptor_id', $usuarioId))
            ->when(!$filtro, function ($q) use ($usuarioId) {
                $q->where('usuario_solicitante_id', $usuarioId)
                  ->orWhere('usuario_receptor_id', $usuarioId);
            })
            ->orderByDesc('fecha_solicitud')
            ->orderByDesc('id')
            ->get();
    }

    public function listarTodasLasPermutas()
    {
        return PermutaTurno::with([
                'solicitante:id,nombres,apellido_p,apellido_m,foto',
                'receptor:id,nombres,apellido_p,apellido_m,foto',
                'horarios.labarotario',
            ])
            ->orderByDesc('fecha_solicitud')
            ->orderByDesc('id')
            ->get();
    }

    public function obtenerRolesUsuario(int $usuarioId): array
    {
        $usuario = Usuario::with('roles')->find($usuarioId);

        if (!$usuario) {
            return [];
        }

        return $usuario->roles
            ->pluck('nombre')
            ->map(fn ($r) => mb_strtolower(trim((string) $r)))
            ->filter()
            ->values()
            ->all();
    }

    public function obtenerAuxiliaresActivosExcepto(int $usuarioId)
    {
        return Usuario::select('id', 'nombres', 'apellido_p', 'apellido_m', 'foto', 'email')
            ->where('estado', true)
            ->where('id', '!=', $usuarioId)
            ->whereHas('roles', fn ($q) => $q->where('nombre', 'ILIKE', '%auxiliar%'))
            ->get();
    }

    // =========================================================================
    // SECCIÓN: CHAT INTERNO EN VIVO
    // =========================================================================

    public function crearMensaje(array $data): Chat
    {
        $chat = Chat::create($data);
        return $chat->load('remitente:id,nombres,apellido_p,foto');
    }

    public function obtenerConversacion(int $usuarioId, int $contactoId, int $limite = 50)
    {
        return Chat::where(function ($q) use ($usuarioId, $contactoId) {
                $q->where('remitente_id', $usuarioId)
                  ->where('destinatario_id', $contactoId);
            })
            ->orWhere(function ($q) use ($usuarioId, $contactoId) {
                $q->where('remitente_id', $contactoId)
                  ->where('destinatario_id', $usuarioId);
            })
            ->orderByDesc('fecha_envio')
            ->orderByDesc('id')
            ->limit($limite)
            ->get()
            ->reverse()
            ->values();
    }

    public function marcarComoLeidos(int $remitenteId, int $destinatarioId): int
    {
        return Chat::where('remitente_id', $remitenteId)
            ->where('destinatario_id', $destinatarioId)
            ->where('estado_lectura', false)
            ->update(['estado_lectura' => true]);
    }

    public function listarBandeja(int $usuarioId)
    {
        $mensajes = Chat::where('remitente_id', $usuarioId)
            ->orWhere('destinatario_id', $usuarioId)
            ->orderByDesc('fecha_envio')
            ->orderByDesc('id')
            ->get();

        $ultimosPorContacto = [];
        $noLeidosPorContacto = [];

        foreach ($mensajes as $msg) {
            $contactoId = ((int) $msg->remitente_id === $usuarioId)
                ? (int) $msg->destinatario_id
                : (int) $msg->remitente_id;

            if (!isset($ultimosPorContacto[$contactoId])) {
                $ultimosPorContacto[$contactoId] = $msg;
            }

            if ((int) $msg->destinatario_id === $usuarioId && !$msg->estado_lectura) {
                $noLeidosPorContacto[$contactoId] = ($noLeidosPorContacto[$contactoId] ?? 0) + 1;
            }
        }

        $contactos = Usuario::select('id', 'nombres', 'apellido_p', 'apellido_m', 'foto')
            ->where('estado', true)
            ->where('id', '!=', $usuarioId)
            ->get();

        return $contactos->map(function ($contacto) use ($ultimosPorContacto, $noLeidosPorContacto) {
            $ultimo = $ultimosPorContacto[$contacto->id] ?? null;

            return [
                'contacto'       => $contacto,
                'ultimo_mensaje' => $ultimo ? [
                    'id'             => $ultimo->id,
                    'contenido'      => $ultimo->contenido,
                    'fecha_envio'    => $ultimo->fecha_envio,
                    'estado_lectura' => (bool) $ultimo->estado_lectura,
                    'remitente_id'   => $ultimo->remitente_id,
                ] : null,
                'no_leidos'      => $noLeidosPorContacto[$contacto->id] ?? 0,
            ];
        })
        ->sortByDesc(fn ($item) => $item['ultimo_mensaje']['fecha_envio'] ?? '1970-01-01 00:00:00')
        ->values();
    }
}