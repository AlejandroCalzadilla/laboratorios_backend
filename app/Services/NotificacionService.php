<?php

namespace App\Services;

use App\Models\Notificacion;
use App\Models\Usuario;
use Illuminate\Support\Facades\DB;

class NotificacionService
{
    public function enviar(string $titulo, string $mensaje, array $destinatariosCi): ?Notificacion
    {
        $destinatarios = array_values(array_unique(array_filter(array_map('strval', $destinatariosCi))));
        if (empty($destinatarios)) {
            return null;
        }

        $notif = Notificacion::create([
            'titulo'      => mb_substr($titulo, 0, 150),
            'mensaje'     => $mensaje,
            'fecha_envio' => now(),
        ]);

        $rows = array_map(fn ($ci) => [
            'notificacion_id' => $notif->id,
            'usuario_ci'      => $ci,
            'leida'           => false,
        ], $destinatarios);

        DB::table('Notificacion_usuario')->insert($rows);

        return $notif;
    }

    public function notificarEncargados(string $titulo, string $mensaje): ?Notificacion
    {
        $encargados = Usuario::where('is_encargado', true)
            ->where('activo', true)
            ->pluck('ci')
            ->all();

        return $this->enviar($titulo, $mensaje, $encargados);
    }

    public function listarParaUsuario(string $usuarioCi): array
    {
        $items = DB::table('Notificacion_usuario AS nu')
            ->join('Notificacion AS n', 'n.id', '=', 'nu.notificacion_id')
            ->where('nu.usuario_ci', $usuarioCi)
            ->orderByDesc('n.fecha_envio')
            ->orderByDesc('n.id')
            ->select('n.id', 'n.titulo', 'n.mensaje', 'n.fecha_envio', 'nu.leida')
            ->limit(50)
            ->get()
            ->map(fn ($r) => [
                'id'          => $r->id,
                'titulo'      => $r->titulo,
                'mensaje'     => $r->mensaje,
                'fecha_envio' => $r->fecha_envio,
                'leida'       => (bool) $r->leida,
            ])
            ->values();

        $noLeidas = $items->where('leida', false)->count();

        return [
            'notificaciones' => $items,
            'no_leidas'      => $noLeidas,
        ];
    }

    public function marcarLeida(int $notificacionId, string $usuarioCi): void
    {
        DB::table('Notificacion_usuario')
            ->where('notificacion_id', $notificacionId)
            ->where('usuario_ci', $usuarioCi)
            ->update(['leida' => true]);
    }

    public function marcarTodasLeidas(string $usuarioCi): void
    {
        DB::table('Notificacion_usuario')
            ->where('usuario_ci', $usuarioCi)
            ->where('leida', false)
            ->update(['leida' => true]);
    }
}

