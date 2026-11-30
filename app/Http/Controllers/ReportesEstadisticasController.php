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
        $hasta = $request->query('hasta') ?: Carbon::today()->addDays(30)->toDateString();
        return [$desde, $hasta];
    }

    private function filtros(Request $request): array
    {
        return $request->only(['laboratorio_id', 'estado', 'usuario_ci']);
    }

    public function dashboard(Request $request): JsonResponse
    {
        [$desde, $hasta] = $this->rango($request);
        return response()->apiSuccess($this->service->dashboard($desde, $hasta));
    }

    public function reservas(Request $request): JsonResponse
    {
        [$desde, $hasta] = $this->rango($request);
        return response()->apiSuccess($this->service->reporteReservas($desde, $hasta, $this->filtros($request)));
    }

    public function inventario(Request $request): JsonResponse
    {
        return response()->apiSuccess($this->service->reporteInventario($this->filtros($request)));
    }

    public function tickets(Request $request): JsonResponse
    {
        [$desde, $hasta] = $this->rango($request);
        return response()->apiSuccess($this->service->reporteTickets($desde, $hasta, $this->filtros($request)));
    }

    public function asistencia(Request $request): JsonResponse
    {
        [$desde, $hasta] = $this->rango($request);
        return response()->apiSuccess($this->service->reporteAsistencia($desde, $hasta, $this->filtros($request)));
    }

    public function accesos(Request $request): JsonResponse
    {
        [$desde, $hasta] = $this->rango($request);
        return response()->apiSuccess($this->service->reporteAccesos($desde, $hasta, $this->filtros($request)));
    }

    public function objetosPerdidos(Request $request): JsonResponse
    {
        [$desde, $hasta] = $this->rango($request);
        return response()->apiSuccess($this->service->reporteObjetosPerdidos($desde, $hasta, $this->filtros($request)));
    }

    public function usuarios(Request $request): JsonResponse
    {
        return response()->apiSuccess($this->service->reporteUsuarios($this->filtros($request)));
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

    public function exportar(Request $request, string $tipo)
    {
        [$desde, $hasta] = $this->rango($request);
        $filtros = $this->filtros($request);
        $formato = strtolower((string) $request->query('formato', 'csv'));

        [$titulo, $columnas, $filas] = $this->armarTablaExportacion($tipo, $desde, $hasta, $filtros);

        if ($formato === 'excel' || $formato === 'xls') {
            $html = "<html><head><meta charset=\"UTF-8\"></head><body>"
                . "<h2>LabFICCT · {$titulo}</h2>"
                . "<p>Rango: {$desde} al {$hasta}</p>"
                . '<table border="1" cellspacing="0" cellpadding="6"><thead><tr>'
                . implode('', array_map(fn ($c) => "<th style=\"background:#eef2ff;font-weight:bold;\">" . htmlspecialchars($c) . '</th>', $columnas))
                . '</tr></thead><tbody>'
                . implode('', array_map(
                    fn ($f) => '<tr>' . implode('', array_map(fn ($v) => '<td>' . htmlspecialchars((string) $v) . '</td>', $f)) . '</tr>',
                    $filas
                ))
                . '</tbody></table></body></html>';

            return response($html, 200, [
                'Content-Type'        => 'application/vnd.ms-excel; charset=UTF-8',
                'Content-Disposition' => "attachment; filename=\"reporte_{$tipo}.xls\"",
            ]);
        }

        $out = fopen('php://temp', 'r+');
        fwrite($out, "\xEF\xBB\xBF");
        fputcsv($out, $columnas);
        foreach ($filas as $fila) {
            fputcsv($out, $fila);
        }
        rewind($out);
        $csv = stream_get_contents($out);
        fclose($out);

        return response($csv, 200, [
            'Content-Type'        => 'text/csv; charset=UTF-8',
            'Content-Disposition' => "attachment; filename=\"reporte_{$tipo}.csv\"",
        ]);
    }

    private function armarTablaExportacion(string $tipo, string $desde, string $hasta, array $filtros = []): array
    {
        return match ($tipo) {
            'reservas' => [
                'Reporte de Reservas',
                ['ID', 'Fecha', 'Inicio', 'Fin', 'Laboratorio', 'Solicitante', 'Prioridad', 'Estado', 'Motivo'],
                collect($this->service->reporteReservas($desde, $hasta, $filtros)['detalle'])->map(fn ($r) => [
                    $r->id,
                    $r->fecha_reserva,
                    substr((string) $r->hora_inicio, 0, 5),
                    substr((string) $r->hora_fin, 0, 5),
                    "{$r->laboratorio_codigo} · {$r->laboratorio_nombre}",
                    $r->solicitante,
                    "Nivel {$r->prioridad}",
                    $r->estado,
                    $r->motivo,
                ])->all(),
            ],
            'inventario' => [
                'Reporte de Inventario',
                ['Código', 'Nombre', 'Tipo', 'Estado', 'Ubicación', 'Laboratorio', 'Stock'],
                collect($this->service->reporteInventario($filtros)['items'])->map(fn ($i) => [
                    $i->codigo,
                    $i->nombre,
                    $i->tipo,
                    $i->estado,
                    $i->ubicacion,
                    $i->laboratorio_codigo ?? 'Depósito',
                    $i->stock,
                ])->all(),
            ],
            'tickets' => [
                'Reporte de Incidencias',
                ['ID', 'Fecha', 'Asunto', 'Laboratorio / Ítem', 'Prioridad', 'Estado', 'Solución'],
                collect($this->service->reporteTickets($desde, $hasta, $filtros)['detalle'])->map(fn ($t) => [
                    $t->id,
                    $t->fecha_incidencia,
                    $t->asunto,
                    trim(($t->laboratorio_codigo ?? '') . ' ' . ($t->item_codigo ?? '') . ' ' . ($t->item_nombre ?? '')) ?: 'General',
                    $t->prioridad,
                    $t->estado,
                    $t->solucion_aplicada ?? 'Pendiente',
                ])->all(),
            ],
            'asistencia' => [
                'Reporte de Asistencia de Auxiliares',
                ['Auxiliar', 'CI', 'Total Registros', 'Presentes', 'Retrasos', 'Ausentes'],
                collect($this->service->reporteAsistencia($desde, $hasta, $filtros)['por_auxiliar'])->map(fn ($a) => [
                    $a->auxiliar,
                    $a->auxiliar_ci,
                    $a->total,
                    $a->presentes,
                    $a->retrasos,
                    $a->ausentes,
                ])->all(),
            ],
            'objetos-perdidos' => [
                'Reporte de Objetos Perdidos',
                ['ID', 'Objeto', 'Laboratorio', 'Hallazgo', 'Registrado por', 'Estado', 'Reclamador', 'Entrega'],
                collect($this->service->reporteObjetosPerdidos($desde, $hasta, $filtros)['detalle'])->map(fn ($o) => [
                    $o->id,
                    $o->nombre,
                    $o->laboratorio_codigo ?? 'General',
                    $o->fecha_hallazgo,
                    $o->registra_nombre ?? '—',
                    $o->estado_devolucion ? 'ENTREGADO' : 'EN CUSTODIA',
                    $o->nombre_reclamador ?? '—',
                    $o->fecha_entrega ?? '—',
                ])->all(),
            ],
            'usuarios' => [
                'Reporte de Usuarios y Roles',
                ['CI', 'Nombre Completo', 'Email', 'Rol', 'Estado'],
                collect($this->service->reporteUsuarios($filtros)['detalle'])->map(fn ($u) => [
                    $u['ci'],
                    $u['nombre'],
                    $u['email'],
                    $u['rol'],
                    $u['estado'],
                ])->all(),
            ],
            default => [
                'Reporte de Accesos y Bitácora',
                ['Fecha', 'Hora', 'Usuario', 'CI', 'Evento', 'IP'],
                collect($this->service->reporteAccesos($desde, $hasta, $filtros)['bitacora'])->map(fn ($b) => [
                    $b->fecha,
                    $b->hora,
                    trim("{$b->nombres} {$b->apellidos}"),
                    $b->usuario_ci ?? 'Sistema',
                    $b->tipo_evento,
                    $b->direccion_ip,
                ])->all(),
            ],
        };
    }
}
