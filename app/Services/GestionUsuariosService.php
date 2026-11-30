<?php

namespace App\Services;

use App\Models\Bitacora;
use App\Models\Carrera;
use App\Models\Usuario;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Log;
use Exception;

class GestionUsuariosService
{
    public function autenticar_credenciales(string $emailOrUser, string $password): array
    {
        $usuario = Usuario::where('email', $emailOrUser)
            ->orWhere('nombre_usuario', $emailOrUser)
            ->first();

        $valido = $usuario && (
            Hash::check($password, $usuario->password) ||
            $usuario->password === $password
        );

        if (!$valido) {
            throw new Exception('Credenciales incorrectas.', 401);
        }

        if (!$usuario->activo) {
            throw new Exception('La cuenta se encuentra inactiva.', 403);
        }

        $usuario->load(['carreras', 'horariosAuxiliar.laboratorio']);

        return $this->formatear_datos_usuario($usuario, true);
    }

    public function registrar_evento_bitacora(?string $usuarioCi, string $tipoEvento, ?string $ip): void
    {
        try {
            $ciValido = null;
            if ($usuarioCi !== null && $usuarioCi !== '') {
                $existe = Usuario::where('ci', $usuarioCi)->exists();
                if ($existe) {
                    $ciValido = $usuarioCi;
                }
            }

            Bitacora::create([
                'fecha'        => now()->toDateString(),
                'hora'         => now()->toTimeString(),
                'tipo_evento'  => mb_substr($tipoEvento, 0, 255),
                'direccion_ip' => $ip ?: '127.0.0.1',
                'usuario_ci'   => $ciValido,
            ]);
        } catch (\Throwable $e) {
            Log::warning('No se pudo registrar en bitácora: ' . $e->getMessage());
        }
    }

    public function ci_usuario_por_email(string $email): ?string
    {
        return Usuario::where('email', $email)->value('ci');
    }

    public function crear_usuario(array $data): array
    {
        return DB::transaction(function () use ($data) {
            $flags = $this->extraerFlagsRoles($data);

            $usuario = Usuario::create([
                'ci'               => (string) $data['ci'],
                'codigo'           => $data['codigo'] ?? ('USR-' . $data['ci']),
                'nombre_usuario'   => $data['nombre_usuario'] ?? strtolower(preg_replace('/\s+/', '', $data['nombres']) . substr((string) $data['ci'], -3)),
                'nombres'          => $data['nombres'],
                'apellidos'        => trim(($data['apellidos'] ?? '') ?: trim(($data['apellido_p'] ?? '') . ' ' . ($data['apellido_m'] ?? ''))),
                'genero'           => $data['genero'] ?? 'M',
                'fecha_nacimiento' => $data['fecha_nacimiento'] ?? null,
                'telefono'         => $data['telefono'] ?? null,
                'email'            => $data['email'],
                'password'         => Hash::make($data['password']),
                'is_decano'        => $flags['is_decano'],
                'is_director'      => $flags['is_director'],
                'is_encargado'     => $flags['is_encargado'],
                'is_docente'       => $flags['is_docente'],
                'is_auxiliar'      => $flags['is_auxiliar'],
                'is_estudiante'    => $flags['is_estudiante'],
                'activo'           => $data['activo'] ?? $data['estado'] ?? true,
            ]);

            $this->sincronizarCarreras($usuario, $data);

            $usuario->load(['carreras', 'horariosAuxiliar.laboratorio']);
            return $this->formatear_datos_usuario($usuario);
        });
    }

    public function listar_todos_usuarios(): array
    {
        return Usuario::with(['carreras', 'horariosAuxiliar.laboratorio'])
            ->orderBy('apellidos')
            ->orderBy('nombres')
            ->get()
            ->map(fn (Usuario $u) => $this->formatear_datos_usuario($u))
            ->values()
            ->all();
    }

    public function modificar_usuario(string $ci, array $data): array
    {
        return DB::transaction(function () use ($ci, $data) {
            $usuario = Usuario::find($ci);
            if (!$usuario) {
                throw new Exception('Usuario no encontrado.', 404);
            }

            $updates = [];
            foreach (['codigo', 'nombre_usuario', 'nombres', 'genero', 'fecha_nacimiento', 'telefono', 'email'] as $campo) {
                if (array_key_exists($campo, $data)) {
                    $updates[$campo] = $data[$campo];
                }
            }

            if (array_key_exists('apellidos', $data) || array_key_exists('apellido_p', $data)) {
                $updates['apellidos'] = trim(($data['apellidos'] ?? '') ?: trim(($data['apellido_p'] ?? '') . ' ' . ($data['apellido_m'] ?? '')));
            }

            if (array_key_exists('activo', $data) || array_key_exists('estado', $data)) {
                $updates['activo'] = (bool) ($data['activo'] ?? $data['estado']);
            }

            if (!empty($data['password'])) {
                $updates['password'] = Hash::make($data['password']);
            }

            if (isset($data['roles']) || isset($data['is_decano']) || isset($data['is_director']) ||
                isset($data['is_encargado']) || isset($data['is_docente']) || isset($data['is_auxiliar']) || isset($data['is_estudiante'])) {
                $flags = $this->extraerFlagsRoles($data, $usuario);
                $updates = array_merge($updates, $flags);
            }

            if (!empty($updates)) {
                $usuario->update($updates);
            }

            if (array_key_exists('carreras', $data) || array_key_exists('carrera_ids', $data)) {
                $this->sincronizarCarreras($usuario, $data);
            }

            $usuario->refresh();
            $usuario->load(['carreras', 'horariosAuxiliar.laboratorio']);
            return $this->formatear_datos_usuario($usuario);
        });
    }

    public function eliminar_usuario(string $ci): void
    {
        $usuario = Usuario::find($ci);
        if (!$usuario) {
            throw new Exception('Usuario no encontrado.', 404);
        }

        // Respetar integridad referencial: desactivar si tiene registros históricos, o eliminar si está limpio
        try {
            $usuario->delete();
        } catch (\Throwable $e) {
            $usuario->update(['activo' => false]);
        }
    }

    public function cambiar_contrasena(string $email, string $nuevaContrasena): void
    {
        $usuario = Usuario::where('email', $email)->first();
        if (!$usuario) {
            throw new Exception('Correo electrónico no encontrado.', 404);
        }
        $usuario->update(['password' => Hash::make($nuevaContrasena)]);
    }

    public function menu_usuario(string $ci): array
    {
        $usuario = Usuario::find($ci);
        if (!$usuario) {
            throw new Exception('Usuario no encontrado.', 404);
        }
        return $this->construirMenu($usuario);
    }

    public function formatear_datos_usuario(Usuario $usuario, bool $conMenu = false): array
    {
        $partesApellido = explode(' ', trim($usuario->apellidos ?? ''), 2);

        $data = [
            'ci'                     => $usuario->ci,
            'id'                     => $usuario->ci, // Alias para compatibilidad en frontend
            'codigo'                 => $usuario->codigo,
            'registro_institucional' => $usuario->codigo,
            'nombre_usuario'         => $usuario->nombre_usuario,
            'nombres'                => $usuario->nombres,
            'apellidos'              => $usuario->apellidos,
            'apellido_p'             => $partesApellido[0] ?? '',
            'apellido_m'             => $partesApellido[1] ?? '',
            'nombre_completo'        => trim("{$usuario->nombres} {$usuario->apellidos}"),
            'genero'                 => $usuario->genero,
            'fecha_nacimiento'       => $usuario->fecha_nacimiento,
            'telefono'               => $usuario->telefono,
            'email'                  => $usuario->email,
            'is_decano'              => (bool) $usuario->is_decano,
            'is_director'            => (bool) $usuario->is_director,
            'is_encargado'           => (bool) $usuario->is_encargado,
            'is_docente'             => (bool) $usuario->is_docente,
            'is_auxiliar'            => (bool) $usuario->is_auxiliar,
            'is_estudiante'          => (bool) $usuario->is_estudiante,
            'activo'                 => (bool) $usuario->activo,
            'estado'                 => (bool) $usuario->activo,
            'roles'                  => $usuario->getRolesArray(),
            'rol_principal'          => $usuario->getRolPrincipal(),
            'prioridad'              => $usuario->getNivelPrioridad(),
            'carreras'               => $usuario->relationLoaded('carreras') ? $usuario->carreras->map(fn ($c) => [
                'id'     => $c->id,
                'codigo' => $c->codigo,
                'nombre' => $c->nombre,
                'sigla'  => $c->sigla,
            ])->values()->all() : [],
            'horarios'               => $usuario->relationLoaded('horariosAuxiliar') ? $usuario->horariosAuxiliar->map(fn ($h) => [
                'id'             => $h->id,
                'dia_semana'     => $h->dia_semana,
                'hora_inicio'    => substr((string) $h->hora_inicio, 0, 5),
                'hora_fin'       => substr((string) $h->hora_fin, 0, 5),
                'laboratorio_id' => $h->laboratorio_id,
                'laboratorio'    => $h->laboratorio?->nombre,
            ])->values()->all() : [],
        ];

        if ($conMenu) {
            $data['menu'] = $this->construirMenu($usuario);
        }

        return $data;
    }

    public function construirMenu(Usuario $u): array
    {
        $menu = [
            ['id' => 'inicio', 'titulo' => 'Inicio', 'icono' => 'home', 'nivel' => 'Consulta'],
            [
                'id'     => 'convocatorias',
                'titulo' => 'Convocatorias',
                'icono'  => 'megaphone',
                'nivel'  => ($u->is_decano || $u->is_director || $u->is_encargado) ? 'Total' : 'Consulta',
                'badge'  => 'Nuevo',
            ],
        ];

        if ($u->is_decano || $u->is_director || $u->is_encargado || $u->is_auxiliar) {
            $nivelUsr = $u->is_decano ? 'Total' : ($u->is_director ? 'Encargados y Auxiliares' : ($u->is_encargado ? 'Auxiliares' : 'Estudiantes'));
            $menu[] = ['id' => 'usuarios', 'titulo' => 'Usuarios', 'icono' => 'users', 'nivel' => $nivelUsr];
        }

        if ($u->is_decano || $u->is_director || $u->is_encargado || $u->is_docente || $u->is_auxiliar || $u->is_estudiante) {
            $menu[] = [
                'id'     => 'semestre',
                'titulo' => 'Períodos y Académico',
                'icono'  => 'calendar',
                'nivel'  => ($u->is_decano || $u->is_director || $u->is_encargado) ? 'Total' : 'Consulta',
            ];
        }

        // Todos los roles ven Horarios y Disponibilidad; Estudiante solo consulta
        $nivelHorarios = 'Consulta';
        if ($u->is_director) $nivelHorarios = 'Total';
        elseif ($u->is_decano || $u->is_encargado) $nivelHorarios = 'Aceptar y consultar';
        elseif ($u->is_docente || $u->is_auxiliar) $nivelHorarios = 'Consulta y reservas';

        $menu[] = ['id' => 'horarios', 'titulo' => 'Espacios y Reservas', 'icono' => 'clock', 'nivel' => $nivelHorarios];

        if ($u->is_encargado || $u->is_auxiliar || $u->is_decano || $u->is_director) {
            $menu[] = [
                'id'     => 'asistencia',
                'titulo' => 'Asistencia',
                'icono'  => 'check',
                'nivel'  => $u->is_encargado ? 'Total' : ($u->is_auxiliar ? 'QR y Consulta' : 'Consulta'),
            ];
            $menu[] = [
                'id'     => 'permutas',
                'titulo' => 'Permutas y Chat',
                'icono'  => 'chat',
                'nivel'  => $u->is_auxiliar ? 'Total' : 'Consulta',
            ];
        }

        if ($u->is_encargado || $u->is_auxiliar || $u->is_decano || $u->is_director || $u->is_docente || $u->is_estudiante) {
            $menu[] = [
                'id'     => 'inventario',
                'titulo' => $u->is_estudiante ? 'Objetos Perdidos' : 'Inventario',
                'icono'  => 'box',
                'nivel'  => ($u->is_auxiliar || $u->is_encargado) ? 'Total' : ($u->is_estudiante ? 'Objetos Perdidos' : 'Consulta'),
            ];
        }

        if ($u->is_decano || $u->is_director || $u->is_encargado || $u->is_docente) {
            $menu[] = ['id' => 'reportes', 'titulo' => 'Reportes', 'icono' => 'chart', 'nivel' => $u->is_docente ? 'Limitado' : 'Total'];
        }
        if ($u->is_decano || $u->is_director || $u->is_encargado) {
            $menu[] = ['id' => 'bitacora', 'titulo' => 'Bitácora', 'icono' => 'shield', 'nivel' => 'Total'];
        }

        $menu[] = ['id' => 'perfil', 'titulo' => 'Mi Perfil', 'icono' => 'user', 'nivel' => 'Total'];

        return $menu;
    }

    private function extraerFlagsRoles(array $data, ?Usuario $actual = null): array
    {
        $claves = [
            'is_decano',
            'is_director',
            'is_encargado',
            'is_docente',
            'is_auxiliar',
            'is_estudiante',
        ];
        $flags = array_fill_keys($claves, false);

        if (!empty($data['roles']) && is_array($data['roles'])) {
            $mapaNombres = [
                'decano'        => 'is_decano',
                'director'      => 'is_director',
                'encargado'     => 'is_encargado',
                'docente'       => 'is_docente',
                'auxiliar'      => 'is_auxiliar',
                'estudiante'    => 'is_estudiante',
                'universitario' => 'is_estudiante',
            ];
            foreach ($data['roles'] as $rolItem) {
                $nombre = strtolower(trim(is_array($rolItem) ? ($rolItem['nombre'] ?? '') : (string) $rolItem));
                if (isset($mapaNombres[$nombre])) {
                    $flags[$mapaNombres[$nombre]] = true;
                    return $flags;
                }
            }
        }

        foreach ($claves as $clave) {
            if (!empty($data[$clave])) {
                $flags[$clave] = true;
                return $flags;
            }
        }

        if ($actual) {
            foreach ($claves as $clave) {
                if (!array_key_exists($clave, $data) && $actual->{$clave}) {
                    $flags[$clave] = true;
                    return $flags;
                }
            }
        }

        $flags['is_estudiante'] = true;
        return $flags;
    }

    private function sincronizarCarreras(Usuario $usuario, array $data): void
    {
        if (!empty($data['carrera_ids']) && is_array($data['carrera_ids'])) {
            $usuario->carreras()->sync(array_map('intval', $data['carrera_ids']));
            return;
        }

        if (!empty($data['carreras']) && is_array($data['carreras'])) {
            $ids = [];
            foreach ($data['carreras'] as $item) {
                if (is_numeric($item)) {
                    $ids[] = (int) $item;
                } else {
                    $c = Carrera::where('nombre', $item)->orWhere('sigla', $item)->first();
                    if ($c) $ids[] = $c->id;
                }
            }
            $usuario->carreras()->sync($ids);
        }
    }
}
