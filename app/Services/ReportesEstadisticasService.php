<?php

namespace App\Services;

use App\Models\Bitacora;
use App\Models\ContadorPagina;
use Illuminate\Support\Facades\DB;

class ReportesEstadisticasService
{
    public function dashboard(string $desde, string $hasta): array
    {
        return [
            'resumen'    => $this->resumenGeneral(),
            'reservas'   => $this->reporteReservas($desde, $hasta),
            'inventario' => $this->reporteInventario(),
            'tickets'    => $this->reporteTickets($desde, $hasta),
            'asistencia' => $this->reporteAsistencia($desde, $hasta),
            'accesos'    => $this->reporteAccesos($desde, $hasta),
        ];
    }

    public function resumenGeneral(): array
    {
        return [
            'usuarios_activos'    => DB::table('Usuario')->where('activo', true)->count(),
            'reservas_total'      => DB::table('Reserva')->count(),
            'items_inventario'    => DB::table('Item_inventario')->count(),
            'tickets_abiertos'    => DB::table('Ticket_incidencia')->where('estado', '<>', 'RESUELTO')->count(),
            'objetos_pendientes'  => DB::table('Objeto_perdido')->where('estado_devolucion', false)->count(),
            'permutas_pendientes' => DB::table('Permuta_horario')->where('estado', 'PENDIENTE')->count(),
            'convocatorias_vigentes' => DB::table('Convocatoria')->where('estado', 'VIGENTE')->count(),
        ];
    }

    public function reporteReservas(string $desde, string $hasta): array
    {
        $porEstado = DB::table('Reserva')
            ->select('estado', DB::raw('COUNT(*) AS total'))
            ->whereBetween('fecha_reserva', [$desde, $hasta])
            ->groupBy('estado')
            ->orderByDesc('total')
            ->get();

        $porLaboratorio = DB::table('Reserva AS r')
            ->join('Laboratorio AS l', 'l.id', '=', 'r.laboratorio_id')
            ->whereBetween('r.fecha_reserva', [$desde, $hasta])
            ->select('l.nombre AS laboratorio', 'l.codigo', DB::raw('COUNT(*) AS total'))
            ->groupBy('l.id', 'l.nombre', 'l.codigo')
            ->orderByDesc('total')
            ->get();

        $porPrioridad = DB::table('Reserva')
            ->whereBetween('fecha_reserva', [$desde, $hasta])
            ->select('prioridad', DB::raw('COUNT(*) AS total'))
            ->groupBy('prioridad')
            ->orderByDesc('prioridad')
            ->get();

        return [
            'por_estado'      => $porEstado,
            'por_laboratorio' => $porLaboratorio,
            'por_prioridad'   => $porPrioridad,
        ];
    }

    public function reporteInventario(): array
    {
        $items = DB::table('Item_inventario')
            ->select('id', 'codigo', 'nombre', 'stock')
            ->orderBy('nombre')
            ->get();

        return [
            'total_items' => $items->count(),
            'stock_total' => $items->sum('stock'),
            'items'       => $items,
        ];
    }

    public function reporteTickets(string $desde, string $hasta): array
    {
        $porEstado = DB::table('Ticket_incidencia')
            ->select('estado', DB::raw('COUNT(*) AS total'))
            ->groupBy('estado')
            ->get();

        $porPrioridad = DB::table('Ticket_incidencia')
            ->select('prioridad', DB::raw('COUNT(*) AS total'))
            ->groupBy('prioridad')
            ->get();

        return [
            'por_estado'    => $porEstado,
            'por_prioridad' => $porPrioridad,
        ];
    }

    public function reporteAsistencia(string $desde, string $hasta): array
    {
        $porEstado = DB::table('Asistencia_auxiliar')
            ->whereBetween('fecha', [$desde, $hasta])
            ->select('estado', DB::raw('COUNT(*) AS total'))
            ->groupBy('estado')
            ->get();

        return ['por_estado' => $porEstado];
    }

    public function reporteAccesos(string $desde, string $hasta): array
    {
        $visitas = ContadorPagina::orderByDesc('cantidad')->get()->map(fn ($c) => [
            'pagina'  => $c->nombre,
            'visitas' => $c->cantidad,
        ]);

        $bitacora = DB::table('bitacora AS b')
            ->leftJoin('Usuario AS u', 'u.ci', '=', 'b.usuario_ci')
            ->whereBetween('b.fecha', [$desde, $hasta])
            ->orderByDesc('b.fecha')
            ->orderByDesc('b.hora')
            ->limit(100)
            ->select('b.id', 'b.fecha', 'b.hora', 'b.tipo_evento', 'b.direccion_ip', 'b.usuario_ci', 'u.nombres', 'u.apellidos', 'u.email')
            ->get();

        return [
            'visitas_por_pagina' => $visitas,
            'bitacora'           => $bitacora,
        ];
    }

    public function registrarVisita(string $pagina): array
    {
        $registro = ContadorPagina::firstOrCreate(
            ['nombre' => $pagina],
            ['cantidad' => 0]
        );
        $registro->increment('cantidad');
        $totalSitio = (int) ContadorPagina::sum('cantidad');

        return [
            'pagina'      => $registro->nombre,
            'visitas'     => (int) $registro->cantidad,
            'total_sitio' => $totalSitio,
        ];
    }

    public function listarBitacora(array $filtros = []): array
    {
        $query = DB::table('bitacora AS b')
            ->leftJoin('Usuario AS u', 'u.ci', '=', 'b.usuario_ci')
            ->orderByDesc('b.fecha')
            ->orderByDesc('b.hora')
            ->orderByDesc('b.id')
            ->select(
                'b.id', 'b.fecha', 'b.hora', 'b.tipo_evento', 'b.direccion_ip', 'b.usuario_ci',
                'u.nombres', 'u.apellidos', 'u.email',
                'u.is_decano', 'u.is_director', 'u.is_encargado', 'u.is_docente', 'u.is_auxiliar', 'u.is_estudiante'
            );

        if (!empty($filtros['desde'])) $query->where('b.fecha', '>=', $filtros['desde']);
        if (!empty($filtros['hasta'])) $query->where('b.fecha', '<=', $filtros['hasta']);
        if (!empty($filtros['usuario_ci'])) $query->where('b.usuario_ci', $filtros['usuario_ci']);
        if (!empty($filtros['tipo_evento'])) $query->where('b.tipo_evento', 'ILIKE', '%' . $filtros['tipo_evento'] . '%');

        return $query->limit(300)->get()->map(function ($r) {
            $roles = [];
            if ($r->is_decano)     $roles[] = 'Decano';
            if ($r->is_director)   $roles[] = 'Director';
            if ($r->is_encargado)  $roles[] = 'Encargado';
            if ($r->is_docente)    $roles[] = 'Docente';
            if ($r->is_auxiliar)   $roles[] = 'Auxiliar';
            if ($r->is_estudiante) $roles[] = 'Estudiante';

            return [
                'id'             => $r->id,
                'fecha'          => $r->fecha,
                'hora'           => $r->hora,
                'tipo_evento'    => $r->tipo_evento,
                'direccion_ip'   => $r->direccion_ip,
                'usuario_ci'     => $r->usuario_ci,
                'usuario_id'     => $r->usuario_ci,
                'usuario_nombre' => trim("{$r->nombres} {$r->apellidos}"),
                'email'          => $r->email,
                'roles'          => $roles,
            ];
        })->values()->all();
    }
}
