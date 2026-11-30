<?php

namespace App\Http\Middleware;

use App\Models\Usuario;
use Closure;
use Illuminate\Http\Request;

class VerificarRol
{
    private const MAPA_BANDERAS = [
        'decano'     => 'is_decano',
        'director'   => 'is_director',
        'encargado'  => 'is_encargado',
        'docente'    => 'is_docente',
        'auxiliar'   => 'is_auxiliar',
        'estudiante' => 'is_estudiante',
    ];

    public function handle(Request $request, Closure $next, string ...$rolesPermitidos)
    {
        $ci = $this->resolverActorCi($request);
        $usuario = $ci !== '' ? Usuario::find($ci) : null;

        if (!$usuario) {
            return response()->json([
                'success' => false,
                'message' => 'No autenticado: debes iniciar sesión para realizar esta acción.',
            ], 401);
        }

        if (!$usuario->activo) {
            return response()->json([
                'success' => false,
                'message' => 'Tu cuenta se encuentra inactiva.',
            ], 403);
        }

        if (empty($rolesPermitidos)) {
            return $next($request);
        }

        foreach ($rolesPermitidos as $rol) {
            $clave = strtolower(trim($rol));
            $bandera = self::MAPA_BANDERAS[$clave] ?? null;
            if ($bandera && (bool) $usuario->{$bandera}) {
                return $next($request);
            }
        }

        $rolActual = $usuario->getRolPrincipal();
        $mensaje = str_contains($request->path(), 'inventario/tickets')
            ? 'No tiene permisos para resolver incidencias.'
            : "Acceso denegado: el rol {$rolActual} no tiene permisos para ejecutar esta acción.";

        return response()->json([
            'success' => false,
            'message' => $mensaje,
        ], 403);
    }

    private function resolverActorCi(Request $request): string
    {
        $candidatos = [
            $request->header('X-Usuario-Ci'),
            $request->header('X-Usuario-Id'),
            $request->input('actor_ci'),
            $request->input('actor_id'),
            $request->input('usuario_atiende_ci'),
            $request->input('usuario_reporta_ci'),
            $request->input('usuario_registra_ci'),
            $request->input('usuario_entrega_ci'),
            $request->input('usuario_ci'),
            $request->input('auxiliar_ci'),
            $request->query('actor_ci'),
            $request->query('usuario_ci'),
        ];

        foreach ($candidatos as $valor) {
            if ($valor !== null && trim((string) $valor) !== '') {
                return trim((string) $valor);
            }
        }

        return '';
    }
}

