<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;

class Usuario extends Authenticatable
{
    use Notifiable;

    protected $table = 'Usuario';
    protected $primaryKey = 'ci';
    public $incrementing = false;
    protected $keyType = 'string';
    public $timestamps = false;

    protected $fillable = [
        'ci',
        'codigo',
        'nombre_usuario',
        'nombres',
        'apellidos',
        'genero',
        'fecha_nacimiento',
        'telefono',
        'email',
        'password',
        'is_decano',
        'is_director',
        'is_encargado',
        'is_docente',
        'is_auxiliar',
        'is_estudiante',
        'activo',
    ];

    protected $hidden = [
        'password',
    ];

    protected $casts = [
        'is_decano'     => 'boolean',
        'is_director'   => 'boolean',
        'is_encargado'  => 'boolean',
        'is_docente'    => 'boolean',
        'is_auxiliar'   => 'boolean',
        'is_estudiante' => 'boolean',
        'activo'        => 'boolean',
    ];

    public function getAuthPassword()
    {
        return $this->password;
    }

    public function getAuthPasswordName()
    {
        return 'password';
    }

    /**
     * Devuelve el nivel de prioridad jerárquica para reservas:
     * Decano (4) > Director/Encargado (3) > Docente (2) > Auxiliar (1) > Estudiante (0)
     */
    public function getNivelPrioridad(): int
    {
        if ($this->is_decano) return 4;
        if ($this->is_director) return 3;
        if ($this->is_encargado) return 3;
        if ($this->is_docente) return 2;
        if ($this->is_auxiliar) return 1;
        return 0;
    }

    public function getRolesArray(): array
    {
        $roles = [];
        if ($this->is_decano)     $roles[] = ['nombre' => 'Decano', 'es_principal' => true];
        if ($this->is_director)   $roles[] = ['nombre' => 'Director', 'es_principal' => empty($roles)];
        if ($this->is_encargado)  $roles[] = ['nombre' => 'Encargado', 'es_principal' => empty($roles)];
        if ($this->is_docente)    $roles[] = ['nombre' => 'Docente', 'es_principal' => empty($roles)];
        if ($this->is_auxiliar)   $roles[] = ['nombre' => 'Auxiliar', 'es_principal' => empty($roles)];
        if ($this->is_estudiante) $roles[] = ['nombre' => 'Estudiante', 'es_principal' => empty($roles)];

        if (empty($roles)) {
            $roles[] = ['nombre' => 'Estudiante', 'es_principal' => true];
        }

        return $roles;
    }

    public function getRolPrincipal(): string
    {
        $roles = $this->getRolesArray();
        return $roles[0]['nombre'] ?? 'Estudiante';
    }

    public function getNombreCompletoAttribute(): string
    {
        return trim("{$this->nombres} {$this->apellidos}");
    }

    public function carreras()
    {
        return $this->belongsToMany(Carrera::class, 'Carrera_usuario', 'usuario_ci', 'carrera_id');
    }

    public function horariosAuxiliar()
    {
        return $this->hasMany(HorarioAuxiliar::class, 'auxiliar_ci', 'ci');
    }

    public function reservas()
    {
        return $this->hasMany(Reserva::class, 'solicitante_ci', 'ci');
    }

    public function asistencias()
    {
        return $this->hasMany(AsistenciaAuxiliar::class, 'auxiliar_ci', 'ci');
    }

    public function notificaciones()
    {
        return $this->belongsToMany(Notificacion::class, 'Notificacion_usuario', 'usuario_ci', 'notificacion_id')
            ->withPivot('leida');
    }

    public function bitacoras()
    {
        return $this->hasMany(Bitacora::class, 'usuario_ci', 'ci');
    }
}
