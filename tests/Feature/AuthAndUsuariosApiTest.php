<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\DatabaseTransactions;
use Tests\TestCase;

class AuthAndUsuariosApiTest extends TestCase
{
    use DatabaseTransactions;

    public function test_login_exitoso_con_usuarios_sembrados(): void
    {
        $resDecano = $this->postJson('/api/login', [
            'email' => 'decano@uagrm.edu.bo',
            'password' => '12345678',
        ]);
        $resDecano->assertStatus(200)
            ->assertJsonPath('success', true)
            ->assertJsonPath('data.usuario.ci', '1000001')
            ->assertJsonPath('data.usuario.prioridad', 4);

        $resAuxFicct = $this->postJson('/api/login', [
            'email' => 'gabriel.mariscal@uagrm.edu.bo',
            'password' => 'Password123*',
        ]);
        $resAuxFicct->assertStatus(200)
            ->assertJsonPath('success', true)
            ->assertJsonPath('data.usuario.ci', '9000001')
            ->assertJsonPath('data.usuario.prioridad', 1);
    }

    public function test_login_invalido_devuelve_error(): void
    {
        $res = $this->postJson('/api/login', [
            'email' => 'decano@uagrm.edu.bo',
            'password' => 'clave_incorrecta',
        ]);
        $this->assertTrue(in_array($res->status(), [401, 422], true));
        $res->assertJsonPath('success', false);
    }

    public function test_crud_usuario_por_ci_y_consulta_menu(): void
    {
        $crear = $this->withHeaders(['X-Usuario-Ci' => '1000001'])
            ->postJson('/api/usuarios', [
                'ci' => '9988776',
                'codigo' => 'TST-01',
                'nombre_usuario' => 'usuario.prueba',
                'nombres' => 'Ana',
                'apellidos' => 'Test',
                'genero' => 'F',
                'email' => 'ana.test@uagrm.edu.bo',
                'password' => '12345678',
                'is_docente' => true,
                'is_estudiante' => false,
                'activo' => true,
            ]);
        $crear->assertStatus(201)
            ->assertJsonPath('data.usuario.ci', '9988776')
            ->assertJsonPath('data.usuario.prioridad', 2);

        $menu = $this->getJson('/api/usuarios/9988776/menu');
        $menu->assertStatus(200)->assertJsonPath('success', true);

        $mod = $this->withHeaders(['X-Usuario-Ci' => '1000001'])
            ->putJson('/api/usuarios/9988776', [
                'nombres' => 'Ana María',
                'is_director' => true,
            ]);
        $mod->assertStatus(200)
            ->assertJsonPath('data.usuario.nombres', 'Ana María')
            ->assertJsonPath('data.usuario.prioridad', 3)
            ->assertJsonPath('data.usuario.is_director', true)
            ->assertJsonPath('data.usuario.is_docente', false);
        $this->assertCount(1, $mod->json('data.usuario.roles'));

        // Estudiante no puede crear usuarios (403)
        $this->withHeaders(['X-Usuario-Ci' => '1000007'])
            ->postJson('/api/usuarios', [
                'ci' => '9988777',
                'nombres' => 'Bloqueado',
                'apellidos' => 'Test',
                'email' => 'bloq@uagrm.edu.bo',
                'password' => '12345678',
            ])->assertStatus(403);

        $listado = $this->getJson('/api/usuarios');
        $listado->assertStatus(200)->assertJsonPath('success', true);
    }
}

