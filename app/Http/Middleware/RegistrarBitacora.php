<?php

namespace App\Http\Middleware;

use App\Services\GestionUsuariosService;
use Closure;
use Illuminate\Http\Request;

class RegistrarBitacora
{
    private const OMITIR = ['login', 'logout', 'bitacora', 'visitas', 'buscar', 'chat', 'notificaciones'];

    public function handle(Request $request, Closure $next)
    {
        $response = $next($request);

        try {
            if ($request->method() !== 'OPTIONS' && $response->getStatusCode() < 400) {
                $segmentos = array_values(array_filter(
                    $request->segments(),
                    fn ($s) => $s !== 'api' && !ctype_digit($s)
                ));

                if ($segmentos && !in_array($segmentos[0], self::OMITIR, true)) {
                    $usuarioCi = $request->header('X-Usuario-Ci')
                        ?? $request->header('X-Usuario-Id')
                        ?? $request->input('usuario_ci')
                        ?? $request->input('usuario_id')
                        ?? $request->input('solicitante_ci')
                        ?? $request->input('actor_ci')
                        ?? $request->input('actor_id')
                        ?? $request->input('auxiliar_ci');

                    $eventoHeader = $request->header('X-Evento');
                    $evento = $eventoHeader ? trim(rawurldecode($eventoHeader)) : '';

                    if ($evento === '') {
                        $evento = $request->method() . ' ' . implode('/', $segmentos);
                    }

                    app(GestionUsuariosService::class)->registrar_evento_bitacora(
                        $usuarioCi !== null && $usuarioCi !== '' ? (string) $usuarioCi : null,
                        mb_substr($evento, 0, 255),
                        $request->ip()
                    );
                }
            }
        } catch (\Throwable $e) {
            // La bitácora nunca debe romper la petición
        }

        return $response;
    }
}
