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

    public function reporteReservas(string $desde, string $hasta, array $filtros = []): array
    {
        $aplicar = function ($query, string $alias = '') use ($desde, $hasta, $filtros) {
            $col = fn (string $c) => $alias ? "{$alias}.{$c}" : $c;
            $query->whereBetween($col('fecha_reserva'), [$desde, $hasta]);
            if (!empty($filtros['laboratorio_id'])) {
                $query->where($col('laboratorio_id'), (int) $filtros['laboratorio_id']);
            }
            if (!empty($filtros['estado'])) {
                $query->where($col('estado'), strtoupper((string) $filtros['estado']));
            }
            if (!empty($filtros['usuario_ci'])) {
                $query->where($col('solicitante_ci'), (string) $filtros['usuario_ci']);
            }
            return $query;
        };

        $porEstado = $aplicar(DB::table('Reserva'))
            ->select('estado', DB::raw('COUNT(*) AS total'))
            ->groupBy('estado')
            ->orderByDesc('total')
            ->get();

        $porLaboratorio = $aplicar(
            DB::table('Reserva AS r')->join('Laboratorio AS l', 'l.id', '=', 'r.laboratorio_id'),
            'r'
        )
            ->select('l.nombre AS laboratorio', 'l.codigo', DB::raw('COUNT(*) AS total'))
            ->groupBy('l.id', 'l.nombre', 'l.codigo')
            ->orderByDesc('total')
            ->get();

        $porPrioridad = $aplicar(DB::table('Reserva'))
            ->select('prioridad', DB::raw('COUNT(*) AS total'))
            ->groupBy('prioridad')
            ->orderByDesc('prioridad')
            ->get();

        $detalle = $aplicar(
            DB::table('Reserva AS r')
                ->join('Laboratorio AS l', 'l.id', '=', 'r.laboratorio_id')
                ->join('Usuario AS u', 'u.ci', '=', 'r.solicitante_ci'),
            'r'
        )
            ->orderByDesc('r.fecha_reserva')
            ->orderBy('r.hora_inicio')
            ->limit(200)
            ->select(
                'r.id', 'r.fecha_reserva', 'r.hora_inicio', 'r.hora_fin', 'r.estado', 'r.prioridad', 'r.motivo',
                'l.codigo AS laboratorio_codigo', 'l.nombre AS laboratorio_nombre',
                DB::raw("TRIM(u.nombres || ' ' || u.apellidos) AS solicitante")
            )
            ->get();

        return [
            'por_estado'      => $porEstado,
            'por_laboratorio' => $porLaboratorio,
            'por_prioridad'   => $porPrioridad,
            'detalle'         => $detalle,
        ];
    }

    public function reporteInventario(array $filtros = []): array
    {
        $aplicar = function ($query, string $alias = '') use ($filtros) {
            $col = fn (string $c) => $alias ? "{$alias}.{$c}" : $c;
            if (!empty($filtros['laboratorio_id'])) {
                $query->where($col('laboratorio_id'), (int) $filtros['laboratorio_id']);
            }
            if (!empty($filtros['estado'])) {
                $query->where($col('estado'), strtoupper((string) $filtros['estado']));
            }
            return $query;
        };

        $items = $aplicar(
            DB::table('Item_inventario AS i')->leftJoin('Laboratorio AS l', 'l.id', '=', 'i.laboratorio_id'),
            'i'
        )
            ->select(
                'i.id', 'i.codigo', 'i.nombre', 'i.stock', 'i.tipo', 'i.estado', 'i.ubicacion',
                'l.codigo AS laboratorio_codigo', 'l.nombre AS laboratorio_nombre'
            )
            ->orderBy('i.codigo')
            ->get();

        $porTipo = $aplicar(DB::table('Item_inventario'))
            ->select('tipo', DB::raw('COUNT(*) AS total'))
            ->groupBy('tipo')
            ->orderByDesc('total')
            ->get();

        $porEstado = $aplicar(DB::table('Item_inventario'))
            ->select('estado', DB::raw('COUNT(*) AS total'))
            ->groupBy('estado')
            ->orderByDesc('total')
            ->get();

        $porUbicacion = $aplicar(DB::table('Item_inventario'))
            ->select('ubicacion', DB::raw('COUNT(*) AS total'))
            ->groupBy('ubicacion')
            ->get();

        $pcsQuery = DB::table('Item_inventario AS i')
            ->join('Laboratorio AS l', 'l.id', '=', 'i.laboratorio_id')
            ->where('i.tipo', 'PC');
        if (!empty($filtros['laboratorio_id'])) {
            $pcsQuery->where('i.laboratorio_id', (int) $filtros['laboratorio_id']);
        }
        $pcsPorLaboratorio = $pcsQuery
            ->groupBy('l.id', 'l.codigo', 'l.nombre')
            ->orderBy('l.id')
            ->select(
                'l.id AS laboratorio_id',
                'l.codigo AS laboratorio_codigo',
                'l.nombre AS laboratorio',
                DB::raw('COUNT(*) AS total'),
                DB::raw("COUNT(*) FILTER (WHERE i.estado = 'OPERATIVO') AS operativas"),
                DB::raw("COUNT(*) FILTER (WHERE i.estado = 'EN_MANTENIMIENTO') AS mantenimiento"),
                DB::raw("COUNT(*) FILTER (WHERE i.estado = 'DANADO') AS danadas")
            )
            ->get();

        return [
            'total_items'         => $items->count(),
            'stock_total'         => $items->sum('stock'),
            'total_pcs'           => $items->where('tipo', 'PC')->count(),
            'por_tipo'            => $porTipo,
            'por_estado'          => $porEstado,
            'por_ubicacion'       => $porUbicacion,
            'pcs_por_laboratorio' => $pcsPorLaboratorio,
            'items'               => $items,
        ];
    }

    public function reporteTickets(string $desde, string $hasta, array $filtros = []): array
    {
        $aplicar = function ($query, string $alias = '') use ($desde, $hasta, $filtros) {
            $col = fn (string $c) => $alias ? "{$alias}.{$c}" : $c;
            $query->whereBetween(DB::raw("DATE({$col('fecha_incidencia')})"), [$desde, $hasta]);
            if (!empty($filtros['laboratorio_id'])) {
                $query->where($col('laboratorio_id'), (int) $filtros['laboratorio_id']);
            }
            if (!empty($filtros['estado'])) {
                $query->where($col('estado'), strtoupper((string) $filtros['estado']));
            }
            if (!empty($filtros['usuario_ci'])) {
                $ci = (string) $filtros['usuario_ci'];
                $query->where(function ($sub) use ($col, $ci) {
                    $sub->where($col('usuario_reporta_ci'), $ci)
                        ->orWhere($col('usuario_atiende_ci'), $ci);
                });
            }
            return $query;
        };

        $porEstado = $aplicar(DB::table('Ticket_incidencia'))
            ->select('estado', DB::raw('COUNT(*) AS total'))
            ->groupBy('estado')
            ->get();

        $porPrioridad = $aplicar(DB::table('Ticket_incidencia'))
            ->select('prioridad', DB::raw('COUNT(*) AS total'))
            ->groupBy('prioridad')
            ->get();

        $porLaboratorio = $aplicar(
            DB::table('Ticket_incidencia AS t')->leftJoin('Laboratorio AS l', 'l.id', '=', 't.laboratorio_id'),
            't'
        )
            ->select(DB::raw("COALESCE(l.codigo || ' · ' || l.nombre, 'General / Sin sala') AS laboratorio"), DB::raw('COUNT(*) AS total'))
            ->groupBy('l.codigo', 'l.nombre')
            ->orderByDesc('total')
            ->get();

        $detalle = $aplicar(
            DB::table('Ticket_incidencia AS t')
                ->leftJoin('Laboratorio AS l', 'l.id', '=', 't.laboratorio_id')
                ->leftJoin('Item_inventario AS i', 'i.id', '=', 't.item_inventario_id')
                ->leftJoin('Usuario AS ur', 'ur.ci', '=', 't.usuario_reporta_ci')
                ->leftJoin('Usuario AS ua', 'ua.ci', '=', 't.usuario_atiende_ci'),
            't'
        )
            ->orderByDesc('t.fecha_incidencia')
            ->limit(200)
            ->select(
                't.id', 't.asunto', 't.prioridad', 't.estado', 't.fecha_incidencia', 't.solucion_aplicada',
                'l.codigo AS laboratorio_codigo', 'i.codigo AS item_codigo', 'i.nombre AS item_nombre',
                DB::raw("TRIM(ur.nombres || ' ' || ur.apellidos) AS reporta"),
                DB::raw("TRIM(ua.nombres || ' ' || ua.apellidos) AS atiende")
            )
            ->get();

        $total = (int) $porEstado->sum('total');
        $resueltos = (int) ($porEstado->firstWhere('estado', 'RESUELTO')->total ?? 0);

        return [
            'por_estado'      => $porEstado,
            'por_prioridad'   => $porPrioridad,
            'por_laboratorio' => $porLaboratorio,
            'detalle'         => $detalle,
            'total_tickets'   => $total,
            'tasa_resolucion' => $total > 0 ? round(($resueltos / $total) * 100, 1) : 100.0,
        ];
    }

    public function reporteAsistencia(string $desde, string $hasta, array $filtros = []): array
    {
        $aplicar = function ($query, string $alias = '') use ($desde, $hasta, $filtros) {
            $col = fn (string $c) => $alias ? "{$alias}.{$c}" : $c;
            $query->whereBetween($col('fecha'), [$desde, $hasta]);
            if (!empty($filtros['estado'])) {
                $query->where($col('estado'), strtoupper((string) $filtros['estado']));
            }
            if (!empty($filtros['usuario_ci'])) {
                $query->where($col('auxiliar_ci'), (string) $filtros['usuario_ci']);
            }
            return $query;
        };

        $porEstado = $aplicar(DB::table('Asistencia_auxiliar'))
            ->select('estado', DB::raw('COUNT(*) AS total'))
            ->groupBy('estado')
            ->get();

        $porAuxiliar = $aplicar(
            DB::table('Asistencia_auxiliar AS a')->join('Usuario AS u', 'u.ci', '=', 'a.auxiliar_ci'),
            'a'
        )
            ->groupBy('a.auxiliar_ci', 'u.nombres', 'u.apellidos')
            ->orderByDesc(DB::raw('COUNT(*)'))
            ->select(
                'a.auxiliar_ci',
                DB::raw("TRIM(u.nombres || ' ' || u.apellidos) AS auxiliar"),
                DB::raw('COUNT(*) AS total'),
                DB::raw("COUNT(*) FILTER (WHERE a.estado = 'PRESENTE') AS presentes"),
                DB::raw("COUNT(*) FILTER (WHERE a.estado = 'RETRASO') AS retrasos"),
                DB::raw("COUNT(*) FILTER (WHERE a.estado = 'AUSENTE') AS ausentes")
            )
            ->get();

        return [
            'por_estado'   => $porEstado,
            'por_auxiliar' => $porAuxiliar,
        ];
    }

    public function reporteAccesos(string $desde, string $hasta, array $filtros = []): array
    {
        $visitas = ContadorPagina::orderByDesc('cantidad')->get()->map(fn ($c) => [
            'pagina'  => $c->nombre,
            'visitas' => $c->cantidad,
        ]);

        $bitacoraQuery = DB::table('bitacora AS b')
            ->leftJoin('Usuario AS u', 'u.ci', '=', 'b.usuario_ci')
            ->whereBetween('b.fecha', [$desde, $hasta])
            ->orderByDesc('b.fecha')
            ->orderByDesc('b.hora');

        if (!empty($filtros['usuario_ci'])) {
            $bitacoraQuery->where('b.usuario_ci', (string) $filtros['usuario_ci']);
        }
        if (!empty($filtros['estado'])) {
            $bitacoraQuery->where('b.tipo_evento', 'ILIKE', '%' . $filtros['estado'] . '%');
        }

        $bitacora = $bitacoraQuery
            ->limit(150)
            ->select('b.id', 'b.fecha', 'b.hora', 'b.tipo_evento', 'b.direccion_ip', 'b.usuario_ci', 'u.nombres', 'u.apellidos', 'u.email')
            ->get();

        return [
            'visitas_por_pagina' => $visitas,
            'bitacora'           => $bitacora,
        ];
    }

    public function reporteObjetosPerdidos(string $desde, string $hasta, array $filtros = []): array
    {
        $q = DB::table('Objeto_perdido AS o')
            ->leftJoin('Laboratorio AS l', 'l.id', '=', 'o.laboratorio_id')
            ->leftJoin('Usuario AS ur', 'ur.ci', '=', 'o.usuario_registra_ci')
            ->leftJoin('Usuario AS ue', 'ue.ci', '=', 'o.usuario_entrega_ci')
            ->whereBetween('o.fecha_hallazgo', [$desde, $hasta]);

        if (!empty($filtros['laboratorio_id'])) {
            $q->where('o.laboratorio_id', (int) $filtros['laboratorio_id']);
        }
        if (!empty($filtros['estado'])) {
            $est = strtoupper((string) $filtros['estado']);
            if ($est === 'ENTREGADO') $q->where('o.estado_devolucion', true);
            elseif ($est === 'EN_CUSTODIA') $q->where('o.estado_devolucion', false);
        }
        if (!empty($filtros['usuario_ci'])) {
            $ci = (string) $filtros['usuario_ci'];
            $q->where(function ($sub) use ($ci) {
                $sub->where('o.usuario_registra_ci', $ci)
                    ->orWhere('o.usuario_entrega_ci', $ci);
            });
        }

        $detalle = $q->orderByDesc('o.fecha_hallazgo')
            ->select(
                'o.id', 'o.nombre', 'o.descripcion_objeto', 'o.estado_devolucion',
                'o.fecha_hallazgo', 'o.fecha_entrega', 'o.nombre_reclamador', 'o.codigo_reclamador',
                'l.codigo AS laboratorio_codigo', 'l.nombre AS laboratorio_nombre',
                DB::raw("TRIM(ur.nombres || ' ' || ur.apellidos) AS registra_nombre"),
                DB::raw("TRIM(ue.nombres || ' ' || ue.apellidos) AS entrega_nombre")
            )
            ->get();

        $custodia = $detalle->where('estado_devolucion', false)->count();
        $entregados = $detalle->where('estado_devolucion', true)->count();

        $porEstado = collect([
            ['estado' => 'EN CUSTODIA', 'total' => $custodia],
            ['estado' => 'ENTREGADO', 'total' => $entregados],
        ]);

        return [
            'total'       => $detalle->count(),
            'en_custodia' => $custodia,
            'entregados'  => $entregados,
            'por_estado'  => $porEstado,
            'detalle'     => $detalle,
        ];
    }

    public function reporteUsuarios(array $filtros = []): array
    {
        $q = DB::table('Usuario')->orderBy('apellidos')->orderBy('nombres');
        if (!empty($filtros['estado'])) {
            $est = strtoupper((string) $filtros['estado']);
            if ($est === 'ACTIVO') $q->where('activo', true);
            elseif ($est === 'INACTIVO') $q->where('activo', false);
        }
        if (!empty($filtros['usuario_ci'])) {
            $q->where('ci', (string) $filtros['usuario_ci']);
        }

        $lista = $q->get()->map(function ($u) {
            $rol = 'Usuario';
            if ($u->is_decano)     $rol = 'Decano';
            elseif ($u->is_director)   $rol = 'Director';
            elseif ($u->is_encargado)  $rol = 'Encargado';
            elseif ($u->is_docente)    $rol = 'Docente';
            elseif ($u->is_auxiliar)   $rol = 'Auxiliar';
            elseif ($u->is_estudiante) $rol = 'Estudiante';

            return [
                'ci'      => $u->ci,
                'nombre'  => trim("{$u->nombres} {$u->apellidos}"),
                'email'   => $u->email,
                'rol'     => $rol,
                'activo'  => (bool) $u->activo,
                'estado'  => $u->activo ? 'ACTIVO' : 'INACTIVO',
            ];
        });

        $porRol = $lista->groupBy('rol')->map(fn ($grp, $rol) => ['rol' => $rol, 'total' => $grp->count()])->values();

        return [
            'total'     => $lista->count(),
            'activos'   => $lista->where('activo', true)->count(),
            'inactivos' => $lista->where('activo', false)->count(),
            'por_rol'   => $porRol,
            'detalle'   => $lista->values(),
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
