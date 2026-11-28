<?php

namespace Tests\Unit;

use App\Models\Usuario;
use PHPUnit\Framework\TestCase;

class UsuarioPrioridadTest extends TestCase
{
    public function test_niveles_de_prioridad_por_rol(): void
    {
        $decano = new Usuario(['is_decano' => true, 'is_docente' => true]);
        $director = new Usuario(['is_director' => true, 'is_docente' => true]);
        $encargado = new Usuario(['is_encargado' => true]);
        $docente = new Usuario(['is_docente' => true]);
        $auxiliar = new Usuario(['is_auxiliar' => true, 'is_estudiante' => true]);
        $estudiante = new Usuario(['is_estudiante' => true]);
        $sinFlags = new Usuario([]);

        $this->assertSame(4, $decano->getNivelPrioridad());
        $this->assertSame(3, $director->getNivelPrioridad());
        $this->assertSame(3, $encargado->getNivelPrioridad());
        $this->assertSame(2, $docente->getNivelPrioridad());
        $this->assertSame(1, $auxiliar->getNivelPrioridad());
        $this->assertSame(0, $estudiante->getNivelPrioridad());
        $this->assertSame(0, $sinFlags->getNivelPrioridad());
    }

    public function test_rol_principal_y_listado_de_roles(): void
    {
        $multi = new Usuario([
            'is_decano' => true,
            'is_docente' => true,
            'is_auxiliar' => false,
        ]);

        $this->assertSame('Decano', $multi->getRolPrincipal());
        $roles = $multi->getRolesArray();
        $this->assertCount(2, $roles);
        $this->assertTrue($roles[0]['es_principal']);
        $this->assertFalse($roles[1]['es_principal']);

        $vacio = new Usuario([]);
        $this->assertSame('Estudiante', $vacio->getRolPrincipal());
    }
}

