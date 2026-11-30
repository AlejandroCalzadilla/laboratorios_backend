<?php

namespace App\Services;

use App\Models\AsistenciaAuxiliar;
use App\Models\HorarioAuxiliar;
use App\Models\Usuario;
use Carbon\Carbon;
use DomainException;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Str;

class ControlAsistenciaService
{
    public function listarRango(string $desde, string $hasta, ?string $auxiliarCi = null): array
    {
        $auxiliares = Usuario::where('is_auxiliar', true)
            ->where('activo', true)
            ->orderBy('apellidos')
            ->get();

        $horariosPorAux = HorarioAuxiliar::with('laboratorio:id,codigo,nombre')
            ->orderBy('dia_semana')
            ->orderBy('hora_inicio')
            ->get()
            ->groupBy('auxiliar_ci');

        $registrosCol = AsistenciaAuxiliar::with('auxiliar')
            ->whereBetween('fecha', [$desde, $hasta])
            ->when($auxiliarCi, fn ($q) => $q->where('auxiliar_ci', $auxiliarCi))
            ->orderByDesc('fecha')
            ->orderBy('auxiliar_ci')
            ->get();

        $registros = $registrosCol
            ->map(fn (AsistenciaAuxiliar $a) => $this->formatear($a, $horariosPorAux->get($a->auxiliar_ci, collect())))
            ->values()
            ->all();

        $resumen = [
            'presentes' => $registrosCol->where('estado', 'PRESENTE')->count(),
            'ausentes'  => $registrosCol->where('estado', 'AUSENTE')->count(),
            'retrasos'  => $registrosCol->where('estado', 'RETRASO')->count(),
            'total'     => $registrosCol->count(),
        ];

        return [
            'desde'      => $desde,
            'hasta'      => $hasta,
            'resumen'    => $resumen,
            'registros'  => $registros,
            'auxiliares' => $auxiliares->map(fn (Usuario $u) => [
                'ci'     => $u->ci,
                'id'     => $u->ci,
                'nombre' => $u->nombre_completo,
                'email'  => $u->email,
            ])->values()->all(),
        ];
    }

    public function marcar(string $actorCi, array $data): array
    {
        $estado = strtoupper($data['estado']);
        if (!in_array($estado, ['PRESENTE', 'AUSENTE', 'RETRASO'], true)) {
            throw new DomainException('Estado inválido. Use PRESENTE, AUSENTE o RETRASO.', 422);
        }

        $auxiliarCi = (string) $data['auxiliar_ci'];
        $fecha = $data['fecha'] ?? now()->toDateString();

        $existente = AsistenciaAuxiliar::where('auxiliar_ci', $auxiliarCi)
            ->where('fecha', $fecha)
            ->first();

        $horaEntrada = $estado === 'AUSENTE' ? null : ($data['hora_entrada'] ?? now()->format('H:i:s'));
        $horaSalida = $estado === 'AUSENTE' ? null : ($data['hora_salida'] ?? $existente?->hora_salida);
        $lat = $estado === 'AUSENTE' ? null : ($data['lat'] ?? -17.776500);
        $long = $estado === 'AUSENTE' ? null : ($data['long'] ?? -63.195100);

        $registro = AsistenciaAuxiliar::updateOrCreate(
            ['auxiliar_ci' => $auxiliarCi, 'fecha' => $fecha],
            [
                'hora_entrada' => $horaEntrada,
                'hora_salida'  => $horaSalida,
                'lat'          => $lat,
                'long'         => $long,
                'estado'       => $estado,
                'observacion'  => $data['observacion'] ?? null,
            ]
        );

        $registro->load('auxiliar');
        return $this->formatear($registro);
    }

    public function registrarSalida(string $auxiliarCi, string $fecha): array
    {
        $reg = AsistenciaAuxiliar::where('auxiliar_ci', $auxiliarCi)
            ->where('fecha', $fecha)
            ->first();

        if (!$reg || !$reg->hora_entrada) {
            throw new DomainException('No existe un registro de entrada previo para esa fecha.', 404);
        }

        $ahora = now()->format('H:i:s');
        $horaSalida = $ahora < (string) $reg->hora_entrada ? (string) $reg->hora_entrada : $ahora;

        $reg->update(['hora_salida' => $horaSalida]);
        $reg->load('auxiliar');
        return $this->formatear($reg);
    }

    public function justificarFalta(string $actorCi, string $auxiliarCi, string $fecha, string $observacion): array
    {
        $reg = AsistenciaAuxiliar::firstOrCreate(
            ['auxiliar_ci' => $auxiliarCi, 'fecha' => $fecha],
            ['estado' => 'AUSENTE', 'observacion' => $observacion]
        );

        $reg->update(['observacion' => $observacion]);
        $reg->load('auxiliar');
        return $this->formatear($reg);
    }

    // ==================== TOMA DE ASISTENCIA CON QR ====================

    public function iniciarToma(string $actorCi): array
    {
        $sesion = (string) Str::uuid();
        $expira = now()->addMinutes(30);

        Cache::put("toma_qr_{$sesion}", [
            'actor_ci' => $actorCi,
            'fecha'    => now()->toDateString(),
            'activa'   => true,
        ], $expira);

        return ['sesion' => $sesion, 'fecha' => now()->toDateString(), 'activa' => true];
    }

    public function generarQr(string $sesion, string $actorCi): array
    {
        $estado = Cache::get("toma_qr_{$sesion}");
        if (!$estado || !$estado['activa']) {
            throw new DomainException('Sesión de toma de asistencia inactiva o expirada.', 404);
        }

        $token = Str::random(24);
        $ttl = 120;
        Cache::put("qr_token_{$token}", [
            'sesion' => $sesion,
            'fecha'  => $estado['fecha'],
        ], now()->addSeconds($ttl));

        return [
            'sesion'      => $sesion,
            'token'       => $token,
            'expira_en'   => $ttl,
            'generado_en' => now()->toIso8601String(),
        ];
    }

    public function pausarToma(string $sesion): array
    {
        $estado = Cache::get("toma_qr_{$sesion}");
        if ($estado) {
            $estado['activa'] = false;
            Cache::put("toma_qr_{$sesion}", $estado, now()->addMinutes(5));
        }
        return ['sesion' => $sesion, 'activa' => false];
    }

    public function escanear(string $token, string $auxiliarCi, ?float $lat = null, ?float $long = null): array
    {
        if ($auxiliarCi === '' || !Usuario::where('ci', $auxiliarCi)->exists()) {
            throw new DomainException('No se pudo identificar al auxiliar que escanea el QR.', 401);
        }

        $info = Cache::get("qr_token_{$token}");
        if (!$info) {
            throw new DomainException('El código QR ha expirado o es inválido.', 422);
        }

        return $this->marcar($auxiliarCi, [
            'auxiliar_ci' => $auxiliarCi,
            'fecha'       => $info['fecha'],
            'estado'      => 'PRESENTE',
            'lat'         => $lat ?? -17.776500,
            'long'        => $long ?? -63.195100,
            'observacion' => 'Marcado mediante escaneo QR en laboratorio',
        ]);
    }

    private function formatear(AsistenciaAuxiliar $a, $turnosAuxiliar = null): array
    {
        $horarioTexto = null;
        $laboratorioCodigo = null;

        $turnos = $turnosAuxiliar ?? HorarioAuxiliar::with('laboratorio:id,codigo,nombre')
            ->where('auxiliar_ci', $a->auxiliar_ci)
            ->orderBy('hora_inicio')
            ->get();

        if ($turnos->isNotEmpty()) {
            $diaIso = $a->fecha ? Carbon::parse($a->fecha)->dayOfWeekIso : null;
            $turno = ($diaIso ? $turnos->firstWhere('dia_semana', $diaIso) : null) ?? $turnos->first();
            if ($turno) {
                $hi = substr((string) $turno->hora_inicio, 0, 5);
                $hf = substr((string) $turno->hora_fin, 0, 5);
                $horarioTexto = "{$hi}-{$hf}";
                $laboratorioCodigo = $turno->laboratorio?->codigo ?? $turno->laboratorio?->nombre;
            }
        }

        return [
            'id'              => $a->id,
            'fecha'           => $a->fecha,
            'hora_entrada'    => $a->hora_entrada ? substr((string) $a->hora_entrada, 0, 5) : null,
            'hora_salida'     => $a->hora_salida ? substr((string) $a->hora_salida, 0, 5) : null,
            'lat'             => $a->lat !== null ? (float) $a->lat : null,
            'long'            => $a->long !== null ? (float) $a->long : null,
            'estado'          => $a->estado,
            'observacion'     => $a->observacion,
            'auxiliar_ci'     => $a->auxiliar_ci,
            'auxiliar_nombre' => $a->auxiliar?->nombre_completo,
            'horario'         => $horarioTexto,
            'laboratorio'     => $laboratorioCodigo,
        ];
    }
}
