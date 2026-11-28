<?php

namespace App\Http\Controllers;

use App\Models\Bitacora;
use App\Services\ReportesEstadisticasService;
use Carbon\Carbon;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class ReportesEstadisticasController
{
    public function __construct(
        private ReportesEstadisticasService $service
    ) {}

    private function rango(Request $request): array
    {
        $desde = $request->query('desde') ?: Carbon::today()->subDays(30)->toDateString();
        $hasta = $request->query('hasta') ?: Carbon::today()->toDateString();
        return [$desde, $hasta];
    }

    public function dashboard(Request $request): JsonResponse
    {
        [$desde, $hasta] = $this->rango($request);
        return response()->apiSuccess($this->service->dashboard($desde, $hasta));
    }

    public function reservas(Request $request): JsonResponse
    {
        [$desde, $hasta] = $this->rango($request);
        return response()->apiSuccess($this->service->reporteReservas($desde, $hasta));
    }

    public function inventario(): JsonResponse
    {
        return response()->apiSuccess($this->service->reporteInventario());
    }

    public function tickets(Request $request): JsonResponse
    {
        [$desde, $hasta] = $this->rango($request);
        return response()->apiSuccess($this->service->reporteTickets($desde, $hasta));
    }

    public function asistencia(Request $request): JsonResponse
    {
        [$desde, $hasta] = $this->rango($request);
        return response()->apiSuccess($this->service->reporteAsistencia($desde, $hasta));
    }

    public function accesos(Request $request): JsonResponse
    {
        [$desde, $hasta] = $this->rango($request);
        return response()->apiSuccess($this->service->reporteAccesos($desde, $hasta));
    }

    public function registrarVisita(Request $request): JsonResponse
    {
        $data = $request->validate(['pagina' => ['required', 'string', 'max:100']]);
        return response()->apiSuccess($this->service->registrarVisita($data['pagina']), 'Visita registrada', 201);
    }

    public function buscar(Request $request): JsonResponse
    {
        $q = trim((string) $request->query('q', ''));
        if (mb_strlen($q) < 2) {
            return response()->apiSuccess(['resultados' => []]);
        }
        $patron = "%{$q}%";

        $convocatorias = DB::table('Convocatoria')
            ->select('id', 'titulo', 'estado')
            ->where('titulo', 'ILIKE', $patron)
            ->orWhere('requisitos', 'ILIKE', $patron)
            ->limit(5)->get()
            ->map(fn ($c) => [
                'categoria' => 'Convocatorias',
                'modulo'    => 'convocatorias',
                'titulo'    => $c->titulo,
                'subtitulo' => "Estado: {$c->estado}",
            ]);

        $usuarios = DB::table('Usuario')
            ->select('ci', 'nombres', 'apellidos', 'email')
            ->where('nombres', 'ILIKE', $patron)
            ->orWhere('apellidos', 'ILIKE', $patron)
            ->orWhere('email', 'ILIKE', $patron)
            ->orWhere('ci', 'ILIKE', $patron)
            ->limit(5)->get()
            ->map(fn ($u) => [
                'categoria' => 'Usuarios',
                'modulo'    => 'usuarios',
                'titulo'    => trim("{$u->nombres} {$u->apellidos}"),
                'subtitulo' => "CI: {$u->ci} · {$u->email}",
            ]);

        $laboratorios = DB::table('Laboratorio')
            ->select('id', 'codigo', 'nombre', 'edificio')
            ->where('nombre', 'ILIKE', $patron)
            ->orWhere('codigo', 'ILIKE', $patron)
            ->limit(5)->get()
            ->map(fn ($l) => [
                'categoria' => 'Laboratorios / Horarios',
                'modulo'    => 'horarios',
                'titulo'    => "{$l->codigo} · {$l->nombre}",
                'subtitulo' => $l->edificio ?? 'Laboratorio',
            ]);

        $inventario = DB::table('Item_inventario')
            ->select('id', 'codigo', 'nombre', 'stock')
            ->where('nombre', 'ILIKE', $patron)
            ->orWhere('codigo', 'ILIKE', $patron)
            ->limit(5)->get()
            ->map(fn ($i) => [
                'categoria' => 'Inventario',
                'modulo'    => 'inventario',
                'titulo'    => "{$i->codigo} · {$i->nombre}",
                'subtitulo' => "Stock: {$i->stock}",
            ]);

        $materias = DB::table('Materia')
            ->select('sigla', 'nombre')
            ->where('sigla', 'ILIKE', $patron)
            ->orWhere('nombre', 'ILIKE', $patron)
            ->limit(5)->get()
            ->map(fn ($m) => [
                'categoria' => 'Semestre / Materias',
                'modulo'    => 'semestre',
                'titulo'    => "{$m->sigla} · {$m->nombre}",
                'subtitulo' => 'Materia registrada',
            ]);

        return response()->apiSuccess([
            'resultados' => collect()
                ->merge($convocatorias)
                ->merge($laboratorios)
                ->merge($usuarios)
                ->merge($inventario)
                ->merge($materias)
                ->values(),
        ]);
    }

    public function indexBitacora(Request $request): JsonResponse
    {
        return response()->apiSuccess([
            'bitacora' => $this->service->listarBitacora($request->only(['desde', 'hasta', 'usuario_ci', 'tipo_evento'])),
        ], 'Bitácora consultada');
    }

    public function destroyBitacora(int $id): JsonResponse
    {
        Bitacora::where('id', $id)->delete();
        return response()->apiSuccess(null, 'Registro de bitácora eliminado');
    }
}
