<?php

namespace App\Repositories;

use App\Models\Usuario;
use App\Models\Rol;
use App\Models\Carrera;
use App\Models\Horario;
use App\Models\Privilegio;
use Illuminate\Support\Facades\DB;

class GestionUsuariosRepository
{
    public function crear_usuario(array $datos): Usuario
    {
        return Usuario::create($datos);
    }

    public function crear_horario(array $datos): Horario
    {
        return Horario::create($datos);
    }

    public function actualizar_horario(Horario $horario, array $datos): Horario
    {
        $horario->update($datos);
        return $horario;
    }

    public function buscar_por_email(string $email): ?Usuario
    {
        return Usuario::where('email', $email)->first();
    }

    public function buscar_por_id(int $id): ?Usuario
    {
        return Usuario::find($id);
    }

    public function listar_todos_usuarios()
    {
        return Usuario::with(['roles', 'carreras', 'horarios'])->get();
    }

    public function actualizar_usuario(Usuario $usuario, array $datos): Usuario
    {
        $usuario->update($datos);
        return $usuario;
    }

    public function eliminar_usuario(Usuario $usuario): bool
    {
        $usuario->roles()->detach();
        $usuario->carreras()->detach();
        $usuario->horarios()->detach();
        return (bool) $usuario->delete();
    }

    public function buscar_rol_por_nombre(string $nombre): ?Rol
    {
        return Rol::where('nombre', $nombre)->first();
    }

    public function buscar_carrera_por_nombre(string $nombre): ?Carrera
    {
        return Carrera::where('nombre', $nombre)->first();
    }

    // =====================================================================
    // BITÁCORA
    // =====================================================================

    public function registrar_evento_bitacora(?int $usuarioId, string $tipoEvento, ?string $ip): void
    {
        DB::table('bitacora')->insert([
            'usuario_id'   => $usuarioId,
            'fecha'        => now()->toDateString(),
            'hora'         => now()->format('H:i:s'),
            'tipo_evento'  => $tipoEvento,
            'direccion_ip' => $ip,
        ]);
    }

    // =====================================================================
    // MENÚ DINÁMICO (tabla privilegio + rol_privilegio)
    // =====================================================================

    /**
     * Opciones de menú de un usuario según TODOS sus roles.
     * Si un usuario tiene dos roles con el mismo privilegio (ej. Auxiliar y
     * Universitario) se devuelve una sola opción, con el nivel MIN().
     */
    public function menu_por_usuario(int $usuarioId): array
    {
        return DB::table('privilegio as p')
            ->join('rol_privilegio as rp', 'rp.privilegio_id', '=', 'p.id')
            ->join('usuario_rol as ur', 'ur.rol_id', '=', 'rp.rol_id')
            ->where('ur.usuario_id', $usuarioId)
            ->groupBy('p.id', 'p.codigo', 'p.nombre', 'p.ruta', 'p.icono', 'p.orden')
            ->orderBy('p.orden')
            ->get([
                'p.codigo as id',
                'p.nombre as titulo',
                'p.ruta',
                'p.icono',
                DB::raw('MIN(rp.nivel) as nivel'),
            ])
            ->map(fn($fila) => (array) $fila)
            ->all();
    }

    // =====================================================================
    // CRUD DE PRIVILEGIOS
    // =====================================================================

    public function listar_privilegios()
    {
        return Privilegio::with('roles')->orderBy('orden')->get();
    }

    public function buscar_privilegio_por_id(int $id): ?Privilegio
    {
        return Privilegio::with('roles')->find($id);
    }

    public function crear_privilegio(array $datos): Privilegio
    {
        return Privilegio::create($datos);
    }

    public function actualizar_privilegio(Privilegio $privilegio, array $datos): Privilegio
    {
        $privilegio->update($datos);
        return $privilegio;
    }

    public function eliminar_privilegio(Privilegio $privilegio): bool
    {
        $privilegio->roles()->detach();
        return (bool) $privilegio->delete();
    }
}