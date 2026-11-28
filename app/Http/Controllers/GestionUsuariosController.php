<?php

namespace App\Http\Controllers;

use App\Services\GestionUsuariosService;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;
use Throwable;

class GestionUsuariosController
{
    public function __construct(
        protected GestionUsuariosService $gestionUsuariosService
    ) {}

    public function iniciar_sesion(Request $request)
    {
        try {
            $validated = $request->validate([
                'email'    => 'required|string',
                'password' => 'required|string',
            ], [
                'email.required'    => 'El correo electrónico o usuario es obligatorio.',
                'password.required' => 'La contraseña es obligatoria.',
            ]);

            $usuario = $this->gestionUsuariosService->autenticar_credenciales($validated['email'], $validated['password']);
            $this->gestionUsuariosService->registrar_evento_bitacora($usuario['ci'], 'login', $request->ip());

            return response()->apiSuccess(['usuario' => $usuario], 'Inicio de sesión exitoso.', 200);
        } catch (ValidationException $e) {
            return response()->apiError('Error de validación.', $e->errors(), 422);
        } catch (Throwable $e) {
            if (in_array($e->getCode(), [401, 403], true)) {
                $this->gestionUsuariosService->registrar_evento_bitacora(
                    $this->gestionUsuariosService->ci_usuario_por_email((string) $request->input('email')),
                    'login_fallido',
                    $request->ip()
                );
            }
            $code = in_array($e->getCode(), [401, 403], true) ? $e->getCode() : 500;
            return response()->apiError($e->getMessage(), null, $code);
        }
    }

    public function cerrar_sesion(Request $request)
    {
        $ci = $request->input('usuario_ci') ?? $request->input('usuario_id');
        if ($ci) {
            $this->gestionUsuariosService->registrar_evento_bitacora((string) $ci, 'logout', $request->ip());
        }
        return response()->apiSuccess(null, 'Sesión cerrada exitosamente.', 200);
    }

    public function cambiar_contrasena(Request $request)
    {
        try {
            $validated = $request->validate([
                'email'            => 'required|string|email|exists:Usuario,email',
                'nueva_contrasena' => 'required|string|min:4',
            ]);

            $this->gestionUsuariosService->cambiar_contrasena($validated['email'], $validated['nueva_contrasena']);
            return response()->apiSuccess(null, 'Contraseña actualizada exitosamente.', 200);
        } catch (ValidationException $e) {
            return response()->apiError('Error en los datos enviados.', $e->errors(), 422);
        } catch (Throwable $e) {
            $code = ($e->getCode() >= 400 && $e->getCode() < 600) ? $e->getCode() : 500;
            return response()->apiError($e->getMessage(), null, $code);
        }
    }

    public function listar_todos_usuarios()
    {
        try {
            $usuarios = $this->gestionUsuariosService->listar_todos_usuarios();
            return response()->apiSuccess(['usuarios' => $usuarios], 'Usuarios listados correctamente.', 200);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }

    public function crear_usuario(Request $request)
    {
        try {
            $validated = $request->validate([
                'ci'               => 'required|string|max:20|unique:Usuario,ci',
                'codigo'           => 'nullable|string|max:50|unique:Usuario,codigo',
                'nombre_usuario'   => 'nullable|string|max:100|unique:Usuario,nombre_usuario',
                'nombres'          => 'required|string|max:150',
                'apellidos'        => 'nullable|string|max:150',
                'apellido_p'       => 'nullable|string|max:75',
                'apellido_m'       => 'nullable|string|max:75',
                'genero'           => 'nullable|string|in:M,F,O',
                'fecha_nacimiento' => 'nullable|date|before:today',
                'telefono'         => 'nullable|string|max:30',
                'email'            => 'required|string|email|max:150|unique:Usuario,email',
                'password'         => 'required|string|min:4',
                'is_decano'        => 'sometimes|boolean',
                'is_director'      => 'sometimes|boolean',
                'is_encargado'     => 'sometimes|boolean',
                'is_docente'       => 'sometimes|boolean',
                'is_auxiliar'      => 'sometimes|boolean',
                'is_estudiante'    => 'sometimes|boolean',
                'roles'            => 'sometimes|array',
                'carreras'         => 'nullable|array',
                'carrera_ids'      => 'nullable|array',
            ]);

            $usuario = $this->gestionUsuariosService->crear_usuario($validated);
            return response()->apiSuccess(['usuario' => $usuario], 'Usuario registrado exitosamente.', 201);
        } catch (ValidationException $e) {
            return response()->apiError('Error en los datos enviados.', $e->errors(), 422);
        } catch (Throwable $e) {
            return response()->apiError($e->getMessage(), null, 500);
        }
    }

    public function modificar_usuario(Request $request, string $ci)
    {
        try {
            $validated = $request->validate([
                'codigo'           => ['sometimes', 'nullable', 'string', 'max:50', Rule::unique('Usuario', 'codigo')->ignore($ci, 'ci')],
                'nombre_usuario'   => ['sometimes', 'string', 'max:100', Rule::unique('Usuario', 'nombre_usuario')->ignore($ci, 'ci')],
                'nombres'          => 'sometimes|string|max:150',
                'apellidos'        => 'sometimes|string|max:150',
                'apellido_p'       => 'sometimes|string|max:75',
                'apellido_m'       => 'sometimes|string|max:75',
                'genero'           => 'sometimes|nullable|string|in:M,F,O',
                'fecha_nacimiento' => 'sometimes|nullable|date|before:today',
                'telefono'         => 'sometimes|nullable|string|max:30',
                'email'            => ['sometimes', 'string', 'email', 'max:150', Rule::unique('Usuario', 'email')->ignore($ci, 'ci')],
                'password'         => 'sometimes|nullable|string|min:4',
                'is_decano'        => 'sometimes|boolean',
                'is_director'      => 'sometimes|boolean',
                'is_encargado'     => 'sometimes|boolean',
                'is_docente'       => 'sometimes|boolean',
                'is_auxiliar'      => 'sometimes|boolean',
                'is_estudiante'    => 'sometimes|boolean',
                'activo'           => 'sometimes|boolean',
                'estado'           => 'sometimes|boolean',
                'roles'            => 'sometimes|array',
                'carreras'         => 'sometimes|array',
                'carrera_ids'      => 'sometimes|array',
            ]);

            $usuario = $this->gestionUsuariosService->modificar_usuario($ci, $validated);
            return response()->apiSuccess(['usuario' => $usuario], 'Usuario actualizado exitosamente.', 200);
        } catch (ValidationException $e) {
            return response()->apiError('Error en los datos enviados.', $e->errors(), 422);
        } catch (Throwable $e) {
            $code = ($e->getCode() >= 400 && $e->getCode() < 600) ? $e->getCode() : 500;
            return response()->apiError($e->getMessage(), null, $code);
        }
    }

    public function eliminar_usuario(string $ci)
    {
        try {
            $this->gestionUsuariosService->eliminar_usuario($ci);
            return response()->apiSuccess(null, 'Usuario procesado correctamente.', 200);
        } catch (Throwable $e) {
            $code = ($e->getCode() >= 400 && $e->getCode() < 600) ? $e->getCode() : 500;
            return response()->apiError($e->getMessage(), null, $code);
        }
    }

    public function obtener_menu_usuario(string $ci)
    {
        try {
            $menu = $this->gestionUsuariosService->menu_usuario($ci);
            return response()->apiSuccess(['menu' => $menu], 'Menú obtenido.', 200);
        } catch (Throwable $e) {
            $code = ($e->getCode() >= 400 && $e->getCode() < 600) ? $e->getCode() : 500;
            return response()->apiError($e->getMessage(), null, $code);
        }
    }

    public function listar_roles()
    {
        $roles = [
            ['nombre' => 'Decano', 'prioridad' => 4, 'descripcion' => 'Autoridad máxima de la facultad'],
            ['nombre' => 'Director', 'prioridad' => 3, 'descripcion' => 'Director de carrera / configuración semestral'],
            ['nombre' => 'Encargado', 'prioridad' => 3, 'descripcion' => 'Encargado de laboratorios y resolución de excepciones'],
            ['nombre' => 'Docente', 'prioridad' => 2, 'descripcion' => 'Docente titular o invitado'],
            ['nombre' => 'Auxiliar', 'prioridad' => 1, 'descripcion' => 'Auxiliar de laboratorio / cátedra'],
            ['nombre' => 'Estudiante', 'prioridad' => 0, 'descripcion' => 'Estudiante regular (consulta convocatorias y disponibilidad)'],
        ];
        return response()->apiSuccess(['roles' => $roles], 'Roles disponibles.', 200);
    }
}
