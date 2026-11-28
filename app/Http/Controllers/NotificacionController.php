<?php

namespace App\Http\Controllers;

use App\Services\NotificacionService;
use Illuminate\Http\Request;

class NotificacionController
{
    public function __construct(protected NotificacionService $service) {}

    public function index(Request $request)
    {
        $ci = (string) ($request->query('usuario_ci')
            ?? $request->query('usuario_id')
            ?? $request->header('X-Usuario-Ci')
            ?? $request->header('X-Usuario-Id')
            ?? '');

        if ($ci === '') {
            return response()->apiError('usuario_ci es obligatorio.', null, 422);
        }

        return response()->apiSuccess($this->service->listarParaUsuario($ci), 'Notificaciones obtenidas.');
    }

    public function marcarLeida(Request $request, int $id)
    {
        $ci = (string) ($request->input('usuario_ci')
            ?? $request->input('usuario_id')
            ?? $request->header('X-Usuario-Ci')
            ?? $request->header('X-Usuario-Id')
            ?? '');

        if ($ci === '') {
            return response()->apiError('usuario_ci es obligatorio.', null, 422);
        }

        $this->service->marcarLeida($id, $ci);
        return response()->apiSuccess(null, 'Notificación marcada como leída.');
    }

    public function marcarTodas(Request $request)
    {
        $ci = (string) ($request->input('usuario_ci')
            ?? $request->input('usuario_id')
            ?? $request->header('X-Usuario-Ci')
            ?? $request->header('X-Usuario-Id')
            ?? '');

        if ($ci === '') {
            return response()->apiError('usuario_ci es obligatorio.', null, 422);
        }

        $this->service->marcarTodasLeidas($ci);
        return response()->apiSuccess(null, 'Todas las notificaciones fueron marcadas como leídas.');
    }
}

