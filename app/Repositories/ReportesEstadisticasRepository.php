<?php

namespace App\Repositories;

use App\Models\Bitacora;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;

/**
 * CU8. Reportes y Estadísticas
 * Consultas escritas para PostgreSQL + CRUD de Bitácora.
 */
class ReportesEstadisticasRepository
{
    // ==========================================
    // RESUMEN GENERAL (tarjetas del dashboard)
    // ==========================================

    public function resumenGeneral(): array
    {
        return [
            'usuarios_activos'    => DB::table('usuario')->where('estado', true)->count(),
            'reservas_total'      => DB::table('reserva')->count(),
            'items_inventario'    => DB::table('item_inventario')->count(),
            'tickets_abiertos'    => DB::table('ticket_incidencia')->whereNull('fecha_solucion')->count(),
            'objetos_pendientes'  => DB::table('objeto_perdido')->where('estado_devolucion', false)->count(),
            'permutas_pendientes' => DB::table('permuta_turno')->whereRaw("LOWER(estado) = 'pendiente'")->count(),
        ];
    }

    // ==========================================
    // RESERVAS
    // ==========================================

    public function reservasPorEstado(string $desde, string $hasta): Collection
    {
        return DB::table('reserva_horario')
            ->select('estado', DB::raw('COUNT(*) AS total'))
            ->whereBetween('fecha_uso', [$desde, $hasta])
            ->groupBy('estado')
            ->orderByDesc('total')
            ->get();
    }

    public function reservasPorMes(int $anio): Collection
    {
        return DB::table('reserva')
            ->selectRaw('EXTRACT(MONTH FROM fecha_solicitud)::int AS mes, COUNT(*) AS total')
            ->whereRaw('EXTRACT(YEAR FROM fecha_solicitud) = ?', [$anio])
            ->groupBy('mes')
            ->orderBy('mes')
            ->get();
    }

    public function reservasPorLaboratorio(string $desde, string $hasta): Collection
    {
        return DB::table('reserva_horario AS rh')
            ->join('horario AS h', 'h.id', '=', 'rh.horario_id')
            ->join('labarotario AS l', 'l.id', '=', 'h.labarotario_id')
            ->whereBetween('rh.fecha_uso', [$desde, $hasta])
            ->select('l.nombre AS laboratorio', DB::raw('COUNT(*) AS total'))
            ->groupBy('l.nombre')
            ->orderByDesc('total')
            ->get();
    }

    public function horariosMasReservados(string $desde, string $hasta, int $limite = 5): Collection
    {
        return DB::table('reserva_horario AS rh')
            ->join('horario AS h', 'h.id', '=', 'rh.horario_id')
            ->whereBetween('rh.fecha_uso', [$desde, $hasta])
            ->select('h.dia', 'h.hora_inicio', 'h.hora_fin', DB::raw('COUNT(*) AS total'))
            ->groupBy('h.dia', 'h.hora_inicio', 'h.hora_fin')
            ->orderByDesc('total')
            ->limit($limite)
            ->get();
    }

    // ==========================================
    // INVENTARIO
    // ==========================================

    public function inventarioPorEstadoFisico(): Collection
    {
        return DB::table('item_inventario')
            ->select('estado_fisico', DB::raw('COUNT(*) AS total'))
            ->groupBy('estado_fisico')
            ->orderByDesc('total')
            ->get();
    }

    public function inventarioPorLaboratorio(): Collection
    {
        return DB::table('labarotario AS l')
            ->leftJoin('item_inventario AS i', 'i.labarotario_id', '=', 'l.id')
            ->select('l.nombre AS laboratorio', DB::raw('COUNT(i.id) AS total'))
            ->groupBy('l.id', 'l.nombre')
            ->orderByDesc('total')
            ->get();
    }

    // ==========================================
    // TICKETS DE INCIDENCIA
    // ==========================================

    public function ticketsPorEstado(string $desde, string $hasta): Collection
    {
        return DB::table('ticket_incidencia')
            ->selectRaw("CASE WHEN fecha_solucion IS NULL THEN 'Abierto' ELSE 'Cerrado' END AS estado, COUNT(*) AS total")
            ->whereBetween('fecha_incidencia', [$desde, $hasta])
            ->groupByRaw('1')
            ->get();
    }

    public function ticketsPorMes(int $anio): Collection
    {
        return DB::table('ticket_incidencia')
            ->selectRaw('EXTRACT(MONTH FROM fecha_incidencia)::int AS mes, COUNT(*) AS total')
            ->whereRaw('EXTRACT(YEAR FROM fecha_incidencia) = ?', [$anio])
            ->groupBy('mes')
            ->orderBy('mes')
            ->get();
    }

    /** Promedio de días entre fecha_incidencia y fecha_solucion (solo tickets cerrados). */
    public function tiempoPromedioResolucion(string $desde, string $hasta): ?float
    {
        $valor = DB::table('ticket_incidencia')
            ->whereNotNull('fecha_solucion')
            ->whereBetween('fecha_incidencia', [$desde, $hasta])
            ->selectRaw('ROUND(AVG(fecha_solucion - fecha_incidencia), 1) AS promedio')
            ->value('promedio');

        return $valor !== null ? (float) $valor : null;
    }

    public function itemsConMasIncidencias(string $desde, string $hasta, int $limite = 5): Collection
    {
        return DB::table('ticket_incidencia AS t')
            ->join('item_inventario AS i', 'i.id', '=', 't.item_inventario_id')
            ->whereBetween('t.fecha_incidencia', [$desde, $hasta])
            ->select('i.codigo', 'i.nombre', DB::raw('COUNT(*) AS total'))
            ->groupBy('i.id', 'i.codigo', 'i.nombre')
            ->orderByDesc('total')
            ->limit($limite)
            ->get();
    }

    // ==========================================
    // ASISTENCIA
    // ==========================================

    public function asistenciaPorEstado(string $desde, string $hasta): Collection
    {
        return DB::table('asistencia')
            ->select('estado_asistencia AS estado', DB::raw('COUNT(*) AS total'))
            ->whereBetween('fecha', [$desde, $hasta])
            ->groupBy('estado_asistencia')
            ->orderByDesc('total')
            ->get();
    }

    public function faltasJustificadasVsNoJustificadas(string $desde, string $hasta): Collection
    {
        return DB::table('asistencia')
            ->selectRaw("CASE WHEN es_falta_justificada THEN 'Justificada' ELSE 'No justificada' END AS tipo, COUNT(*) AS total")
            ->whereBetween('fecha', [$desde, $hasta])
            ->whereRaw("LOWER(estado_asistencia) IN ('falta', 'ausente')")
            ->groupByRaw('1')
            ->get();
    }

    // ==========================================
    // OBJETOS PERDIDOS Y PERMUTAS
    // ==========================================

    public function objetosPerdidosPorEstado(string $desde, string $hasta): Collection
    {
        return DB::table('objeto_perdido')
            ->selectRaw("CASE WHEN estado_devolucion THEN 'Devuelto' ELSE 'Pendiente' END AS estado, COUNT(*) AS total")
            ->whereBetween('fecha_hallazgo', [$desde, $hasta])
            ->groupByRaw('1')
            ->get();
    }

    public function permutasPorEstado(string $desde, string $hasta): Collection
    {
        return DB::table('permuta_turno')
            ->select('estado', DB::raw('COUNT(*) AS total'))
            ->whereBetween('fecha_solicitud', [$desde, $hasta])
            ->groupBy('estado')
            ->orderByDesc('total')
            ->get();
    }

    // ==========================================
    // ESTADÍSTICAS DE ACCESO (bitacora + contador_pagina)
    // ==========================================

    public function resumenAccesos(string $desde, string $hasta): array
    {
        $fila = DB::table('bitacora')
            ->whereBetween('fecha', [$desde, $hasta])
            ->selectRaw('COUNT(*) AS total_eventos, COUNT(DISTINCT usuario_id) AS usuarios_distintos, COUNT(DISTINCT direccion_ip) AS ips_distintas')
            ->first();

        return [
            'total_eventos'      => (int) $fila->total_eventos,
            'usuarios_distintos' => (int) $fila->usuarios_distintos,
            'ips_distintas'      => (int) $fila->ips_distintas,
            'total_visitas'      => (int) DB::table('contador_pagina')->sum('cantidad'),
        ];
    }

    public function accesosPorDia(string $desde, string $hasta, ?string $tipoEvento = null): Collection
    {
        return DB::table('bitacora')
            ->select('fecha', DB::raw('COUNT(*) AS total'))
            ->whereBetween('fecha', [$desde, $hasta])
            ->when($tipoEvento, fn ($q) => $q->where('tipo_evento', $tipoEvento))
            ->groupBy('fecha')
            ->orderBy('fecha')
            ->get();
    }

    public function accesosPorHora(string $desde, string $hasta): Collection
    {
        return DB::table('bitacora')
            ->selectRaw('EXTRACT(HOUR FROM hora)::int AS hora, COUNT(*) AS total')
            ->whereBetween('fecha', [$desde, $hasta])
            ->groupBy('hora')
            ->orderBy('hora')
            ->get();
    }

    public function eventosPorTipo(string $desde, string $hasta): Collection
    {
        return DB::table('bitacora')
            ->select('tipo_evento', DB::raw('COUNT(*) AS total'))
            ->whereBetween('fecha', [$desde, $hasta])
            ->groupBy('tipo_evento')
            ->orderByDesc('total')
            ->get();
    }

    public function usuariosMasActivos(string $desde, string $hasta, int $limite = 5): Collection
    {
        return DB::table('bitacora AS b')
            ->join('usuario AS u', 'u.id', '=', 'b.usuario_id')
            ->whereBetween('b.fecha', [$desde, $hasta])
            ->selectRaw("u.id, (u.nombres || ' ' || u.apellido_p) AS usuario, COUNT(*) AS total")
            ->groupBy('u.id', 'u.nombres', 'u.apellido_p')
            ->orderByDesc('total')
            ->limit($limite)
            ->get();
    }

    public function visitasPorPagina(int $limite = 10): Collection
    {
        return DB::table('contador_pagina')
            ->select('nombre AS pagina', 'cantidad AS total')
            ->orderByDesc('cantidad')
            ->limit($limite)
            ->get();
    }

    // ==========================================
    // REGISTRO DE ACCESOS (alimenta los reportes)
    // ==========================================

    public function registrarEvento(int $usuarioId, string $tipoEvento, string $ip): void
    {
        DB::table('bitacora')->insert([
            'usuario_id'   => $usuarioId,
            'tipo_evento'  => $tipoEvento,
            'direccion_ip' => $ip,
            // fecha y hora usan DEFAULT CURRENT_DATE / CURRENT_TIME
        ]);
    }

    /** Incremento atómico (evita condiciones de carrera con visitas simultáneas). */
    public function incrementarVisita(string $pagina): void
    {
        DB::statement(
            'INSERT INTO contador_pagina (nombre, cantidad) VALUES (?, 1)
             ON CONFLICT (nombre) DO UPDATE SET cantidad = contador_pagina.cantidad + 1',
            [$pagina]
        );
    }

    // ==========================================
    // CRUD DE BITÁCORA
    // ==========================================

    public function listarBitacora(?string $desde = null, ?string $hasta = null, ?int $usuarioId = null, ?string $tipoEvento = null): Collection
    {
        return Bitacora::with('usuario:id,nombres,apellido_p,email')
            ->when($desde && $hasta, fn ($q) => $q->whereBetween('fecha', [$desde, $hasta]))
            ->when($usuarioId, fn ($q) => $q->where('usuario_id', $usuarioId))
            ->when($tipoEvento, fn ($q) => $q->where('tipo_evento', 'ILIKE', "%{$tipoEvento}%"))
            ->orderByDesc('fecha')
            ->orderByDesc('hora')
            ->orderByDesc('id')
            ->get();
    }

    public function obtenerBitacoraPorId(int $id): ?Bitacora
    {
        return Bitacora::with('usuario:id,nombres,apellido_p,email')->find($id);
    }

    public function crearBitacora(array $datos): Bitacora
    {
        $registro = Bitacora::create($datos);

        return $registro->load('usuario:id,nombres,apellido_p,email');
    }

    public function actualizarBitacora(Bitacora $bitacora, array $datos): Bitacora
    {
        $bitacora->update($datos);

        return $bitacora->fresh(['usuario:id,nombres,apellido_p,email']);
    }

    public function eliminarBitacora(Bitacora $bitacora): bool
    {
        return (bool) $bitacora->delete();
    }

    // ==========================================
    // DETALLE PARA EXPORTACIÓN
    // ==========================================

    public function detalleReservas(string $desde, string $hasta): Collection
    {
        return DB::table('reserva_horario AS rh')
            ->join('reserva AS r', 'r.id', '=', 'rh.reserva_id')
            ->join('usuario AS u', 'u.id', '=', 'r.usuario_solicitante_id')
            ->join('horario AS h', 'h.id', '=', 'rh.horario_id')
            ->leftJoin('labarotario AS l', 'l.id', '=', 'h.labarotario_id')
            ->whereBetween('rh.fecha_uso', [$desde, $hasta])
            ->selectRaw("r.id AS reserva_id, (u.nombres || ' ' || u.apellido_p) AS solicitante,
                         l.nombre AS laboratorio, h.dia, h.hora_inicio, h.hora_fin,
                         rh.fecha_uso, rh.estado, rh.motivo")
            ->orderBy('rh.fecha_uso')
            ->get();
    }

    public function detalleTickets(string $desde, string $hasta): Collection
    {
        return DB::table('ticket_incidencia AS t')
            ->join('item_inventario AS i', 'i.id', '=', 't.item_inventario_id')
            ->join('usuario AS ur', 'ur.id', '=', 't.usuario_reporta_id')
            ->leftJoin('usuario AS ua', 'ua.id', '=', 't.usuario_atiende_id')
            ->whereBetween('t.fecha_incidencia', [$desde, $hasta])
            ->selectRaw("t.id, t.asunto, t.descripcion, i.nombre AS item,
                         (ur.nombres || ' ' || ur.apellido_p) AS reportado_por,
                         (ua.nombres || ' ' || ua.apellido_p) AS atendido_por,
                         t.fecha_incidencia, t.fecha_solucion, t.solucion_aplicada")
            ->orderBy('t.fecha_incidencia')
            ->get();
    }

    public function detalleInventario(): Collection
    {
        return DB::table('item_inventario AS i')
            ->join('labarotario AS l', 'l.id', '=', 'i.labarotario_id')
            ->select('i.codigo', 'i.nombre', 'i.descripcion', 'i.estado_fisico', 'l.nombre AS laboratorio')
            ->orderBy('l.nombre')
            ->get();
    }

    public function detalleAccesos(string $desde, string $hasta): Collection
    {
        return DB::table('bitacora AS b')
            ->join('usuario AS u', 'u.id', '=', 'b.usuario_id')
            ->whereBetween('b.fecha', [$desde, $hasta])
            ->selectRaw("b.id, (u.nombres || ' ' || u.apellido_p) AS usuario,
                         b.tipo_evento, b.fecha, b.hora, b.direccion_ip")
            ->orderBy('b.fecha')
            ->orderBy('b.hora')
            ->get();
    }
}