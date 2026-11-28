<?php

namespace App\Services;

use App\Models\AsistenciaAuxiliar;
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

        $registros = AsistenciaAuxiliar::with('auxiliar')
            ->whereBetween('fecha', [$desde, $hasta])
            ->when($auxiliarCi, fn ($q) => $q->where('auxiliar_ci', $auxiliarCi))
            ->orderByDesc('fecha')
            ->orderBy('auxiliar_ci')
            ->get()
            ->map(fn (AsistenciaAuxiliar $a) => $this->formatear($a))
            ->values()
            ->all();

        return [
            'desde'      => $desde,
            'hasta'      => $hasta,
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

        $horaEntrada = $estado === 'AUSENTE' ? null : ($data['hora_entrada'] ?? now()->format('H:i:s'));
        $lat = $estado === 'AUSENTE' ? null : ($data['lat'] ?? -17.776500);
        $long = $estado === 'AUSENTE' ? null : ($data['long'] ?? -63.195100);

        $registro = AsistenciaAuxiliar::updateOrCreate(
            ['auxiliar_ci' => $auxiliarCi, 'fecha' => $fecha],
            [
                'hora_entrada' => $horaEntrada,
                'hora_salida'  => $data['hora_salida'] ?? null,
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

        $reg->update(['hora_salida' => now()->format('H:i:s')]);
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
        Cache::put("qr_token_{$token}", [
            'sesion' => $sesion,
            'fecha'  => $estado['fecha'],
        ], now()->addSeconds(30));

        return [
            'sesion'     => $sesion,
            'token'      => $token,
            'expira_en'  => 30,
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

    private function formatear(AsistenciaAuxiliar $a): array
    {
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
        ];
    }
}
