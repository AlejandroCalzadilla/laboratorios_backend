<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\GestionUsuariosController;
use App\Http\Controllers\ConfiguracionSemestralController as Semestral;
use App\Http\Controllers\CargaHorariaController as Carga;
use App\Http\Controllers\GestionReservasController as Reservas;
use App\Http\Controllers\GestionPermutasChatController as PermutasChat;
use App\Http\Controllers\GestionInventarioController as Inventario;
use App\Http\Controllers\ControlAsistenciaController;
use App\Http\Controllers\ReportesEstadisticasController as Reportes;
use App\Http\Controllers\ConvocatoriaController;
use App\Http\Controllers\NotificacionController;
use App\Http\Middleware\RegistrarBitacora;

Route::middleware([RegistrarBitacora::class])->group(function () {

    /* ===================== Sesión y Acceso ===================== */
    Route::post('/login', [GestionUsuariosController::class, 'iniciar_sesion']);
    Route::post('/logout', [GestionUsuariosController::class, 'cerrar_sesion']);
    Route::post('/recuperar-contrasena', [GestionUsuariosController::class, 'cambiar_contrasena']);

    /* ================= Gestión de Usuarios (PK = ci) ================= */
    Route::prefix('usuarios')->group(function () {
        Route::get('/', [GestionUsuariosController::class, 'listar_todos_usuarios']);
        Route::post('/', [GestionUsuariosController::class, 'crear_usuario'])->middleware('rol:decano,director,encargado');
        Route::get('/{ci}/menu', [GestionUsuariosController::class, 'obtener_menu_usuario']);
        Route::put('/{ci}', [GestionUsuariosController::class, 'modificar_usuario'])->middleware('rol:decano,director,encargado');
        Route::delete('/{ci}', [GestionUsuariosController::class, 'eliminar_usuario'])->middleware('rol:decano,director,encargado');
    });

    Route::get('/roles', [GestionUsuariosController::class, 'listar_roles']);

    /* ================= Convocatorias de Auxiliares (Punto 1) ================= */
    Route::prefix('convocatorias')->group(function () {
        Route::get('/', [ConvocatoriaController::class, 'index']);
        Route::post('/', [ConvocatoriaController::class, 'store'])->middleware('rol:decano,director,encargado');
        Route::put('/{id}', [ConvocatoriaController::class, 'update'])->whereNumber('id')->middleware('rol:decano,director,encargado');
        Route::delete('/{id}', [ConvocatoriaController::class, 'destroy'])->whereNumber('id')->middleware('rol:decano,director,encargado');
    });

    /* ================= Notificaciones (Puntos 3 y 10) ================= */
    Route::prefix('notificaciones')->group(function () {
        Route::get('/', [NotificacionController::class, 'index']);
        Route::patch('/leer-todas', [NotificacionController::class, 'marcarTodas']);
        Route::patch('/{id}/leer', [NotificacionController::class, 'marcarLeida'])->whereNumber('id');
    });

    /* ================= Configuración Semestral ================= */
    Route::prefix('periodos')->group(function () {
        Route::get('/', [Semestral::class, 'listar_periodos']);
        Route::post('/', [Semestral::class, 'crear_periodo'])->middleware('rol:decano,director,encargado');
        Route::put('/{id}', [Semestral::class, 'modificar_periodo'])->whereNumber('id')->middleware('rol:decano,director,encargado');
        Route::delete('/{id}', [Semestral::class, 'eliminar_periodo'])->whereNumber('id')->middleware('rol:decano,director,encargado');
    });

    Route::prefix('grupos')->group(function () {
        Route::get('/', [Semestral::class, 'listar_grupos']);
        Route::post('/', [Semestral::class, 'crear_grupo'])->middleware('rol:decano,director,encargado');
        Route::delete('/{id}', [Semestral::class, 'eliminar_grupo'])->whereNumber('id')->middleware('rol:decano,director,encargado');
    });

    Route::prefix('materias')->group(function () {
        Route::get('/', [Semestral::class, 'listar_materias']);
        Route::post('/', [Semestral::class, 'crear_materia'])->middleware('rol:decano,director,encargado');
        Route::put('/{id}', [Semestral::class, 'modificar_materia'])->whereNumber('id')->middleware('rol:decano,director,encargado');
        Route::delete('/{id}', [Semestral::class, 'eliminar_materia'])->whereNumber('id')->middleware('rol:decano,director,encargado');
    });

    Route::prefix('carreras')->group(function () {
        Route::get('/', [Semestral::class, 'listar_carreras']);
        Route::post('/', [Semestral::class, 'crear_carrera'])->middleware('rol:decano,director,encargado');
        Route::put('/{id}', [Semestral::class, 'modificar_carrera'])->whereNumber('id')->middleware('rol:decano,director,encargado');
        Route::delete('/{id}', [Semestral::class, 'eliminar_carrera'])->whereNumber('id')->middleware('rol:decano,director,encargado');
    });

    /* ================= Carga Horaria Base y Turnos Auxiliares ================= */
    Route::prefix('laboratorios')->group(function () {
        Route::get('/', [Carga::class, 'listar_laboratorios']);
        Route::post('/', [Carga::class, 'crear_laboratorio'])->middleware('rol:encargado,director');
        Route::put('/{id}', [Carga::class, 'modificar_laboratorio'])->whereNumber('id')->middleware('rol:encargado,director');
        Route::patch('/{id}/desactivar', [Carga::class, 'desactivar_laboratorio'])->whereNumber('id')->middleware('rol:encargado,director');
        Route::patch('/{id}/activar', [Carga::class, 'activar_laboratorio'])->whereNumber('id')->middleware('rol:encargado,director');
        Route::delete('/{id}', [Carga::class, 'eliminar_laboratorio'])->whereNumber('id')->middleware('rol:encargado,director');
    });

    Route::prefix('horarios')->group(function () {
        Route::get('/', [Carga::class, 'listar_horarios']);
        Route::post('/', [Carga::class, 'crear_horario'])->middleware('rol:encargado,director');
        Route::delete('/{id}', [Carga::class, 'eliminar_horario'])->whereNumber('id')->middleware('rol:encargado,director');
    });

    Route::prefix('horarios-auxiliares')->group(function () {
        Route::get('/', [Carga::class, 'listar_horarios_auxiliares']);
        Route::post('/', [Carga::class, 'crear_horario_auxiliar'])->middleware('rol:encargado,director');
        Route::delete('/{id}', [Carga::class, 'eliminar_horario_auxiliar'])->whereNumber('id')->middleware('rol:encargado,director');
    });

    /* ================= Consultar Disponibilidad (Punto 2 y 4) ================= */
    Route::get('/disponibilidad', [Carga::class, 'consultar_disponibilidad']);

    /* ================= CU4. Reservas Automáticas, Prioridades y Excepciones ================= */
    Route::prefix('reservas')->group(function () {
        Route::get('/', [Reservas::class, 'index']);
        Route::get('/solicitantes', [Reservas::class, 'solicitantes']);
        Route::get('/auxiliares-turno', [Reservas::class, 'auxiliaresTurno']);
        Route::post('/', [Reservas::class, 'store'])->middleware('rol:decano,director,encargado,docente,auxiliar');
        Route::patch('/{id}/resolver-excepcion', [Reservas::class, 'resolverExcepcion'])->whereNumber('id')->middleware('rol:director,encargado');
        Route::patch('/{id}/rechazar-excepcion', [Reservas::class, 'rechazarExcepcion'])->whereNumber('id')->middleware('rol:director,encargado');
        Route::patch('/{id}/cancelar', [Reservas::class, 'cancelar'])->whereNumber('id')->middleware('rol:decano,director,encargado,docente,auxiliar');
    });

    /* ================= CU5. Permutas de Horario y Chat Interno ================= */
    Route::prefix('permutas')->group(function () {
        Route::get('/', [PermutasChat::class, 'indexPermutas']);
        Route::get('/mis-horarios', [PermutasChat::class, 'misHorarios']);
        Route::get('/auxiliares-disponibles', [PermutasChat::class, 'auxiliaresDisponibles']);
        Route::post('/auxiliares-disponibles', [PermutasChat::class, 'auxiliaresDisponibles']);
        Route::post('/', [PermutasChat::class, 'storePermuta'])->middleware('rol:auxiliar,encargado');
        Route::patch('/{id}/responder', [PermutasChat::class, 'responderPermuta'])->whereNumber('id')->middleware('rol:auxiliar,encargado');
    });

    Route::prefix('chat')->group(function () {
        Route::get('/bandeja', [PermutasChat::class, 'bandejaChat']);
        Route::get('/conversacion/{contactoCi}', [PermutasChat::class, 'conversacionChat']);
        Route::post('/enviar', [PermutasChat::class, 'enviarMensaje']);
        Route::patch('/marcar-leido/{contactoCi}', [PermutasChat::class, 'marcarLeido']);
    });

    /* ================= CU6. Inventario, Incidencias y Objetos Perdidos ================= */
    Route::prefix('inventario')->group(function () {
        Route::prefix('items')->group(function () {
            Route::get('/', [Inventario::class, 'listarItems']);
            Route::post('/', [Inventario::class, 'crearItem'])->middleware('rol:encargado,auxiliar');
            Route::put('/{id}', [Inventario::class, 'actualizarItem'])->whereNumber('id')->middleware('rol:encargado,auxiliar');
            Route::delete('/{id}', [Inventario::class, 'eliminarItem'])->whereNumber('id')->middleware('rol:encargado,auxiliar');
        });
        Route::prefix('tickets')->group(function () {
            Route::get('/', [Inventario::class, 'listarTickets']);
            Route::post('/', [Inventario::class, 'crearTicket'])->middleware('rol:decano,director,encargado,docente,auxiliar');
            Route::put('/{id}', [Inventario::class, 'actualizarTicket'])->whereNumber('id')->middleware('rol:encargado,auxiliar');
            Route::delete('/{id}', [Inventario::class, 'eliminarTicket'])->whereNumber('id')->middleware('rol:encargado,auxiliar');
        });
        Route::prefix('objetos-perdidos')->group(function () {
            Route::get('/', [Inventario::class, 'listarObjetos']);
            Route::post('/', [Inventario::class, 'crearObjeto'])->middleware('rol:encargado,auxiliar');
            Route::put('/{id}', [Inventario::class, 'actualizarObjeto'])->whereNumber('id')->middleware('rol:encargado,auxiliar');
            Route::delete('/{id}', [Inventario::class, 'eliminarObjeto'])->whereNumber('id')->middleware('rol:encargado,auxiliar');
        });
    });

    /* ================= CU7. Control de Asistencia ================= */
    Route::prefix('asistencia')->group(function () {
        Route::get('/', [ControlAsistenciaController::class, 'listar']);
        Route::post('/marcar', [ControlAsistenciaController::class, 'marcar'])->middleware('rol:encargado');
        Route::post('/salida', [ControlAsistenciaController::class, 'registrarSalida'])->middleware('rol:encargado,auxiliar');
        Route::post('/justificar', [ControlAsistenciaController::class, 'justificar'])->middleware('rol:encargado');
        Route::post('/toma', [ControlAsistenciaController::class, 'iniciarToma'])->middleware('rol:encargado');
        Route::get('/toma/{sesion}/qr', [ControlAsistenciaController::class, 'qr'])->middleware('rol:encargado');
        Route::post('/toma/{sesion}/pausar', [ControlAsistenciaController::class, 'pausarToma'])->middleware('rol:encargado');
        Route::post('/escanear', [ControlAsistenciaController::class, 'escanear'])->middleware('rol:encargado,auxiliar');
    });

    /* ================= CU8. Reportes, Visitas, Búsqueda y Bitácora ================= */
    Route::post('/visitas', [Reportes::class, 'registrarVisita']);
    Route::get('/buscar', [Reportes::class, 'buscar']);

    Route::prefix('bitacora')->group(function () {
        Route::get('/', [Reportes::class, 'indexBitacora']);
        Route::delete('/{id}', [Reportes::class, 'destroyBitacora'])->whereNumber('id')->middleware('rol:decano,director,encargado');
    });

    Route::prefix('reportes')->group(function () {
        Route::get('/dashboard', [Reportes::class, 'dashboard']);
        Route::middleware('rol:decano,director,encargado,docente')->group(function () {
            Route::get('/reservas', [Reportes::class, 'reservas']);
            Route::get('/inventario', [Reportes::class, 'inventario']);
            Route::get('/tickets', [Reportes::class, 'tickets']);
        });
        Route::middleware('rol:decano,director,encargado')->group(function () {
            Route::get('/asistencia', [Reportes::class, 'asistencia']);
            Route::get('/accesos', [Reportes::class, 'accesos']);
            Route::get('/objetos-perdidos', [Reportes::class, 'objetosPerdidos']);
            Route::get('/usuarios', [Reportes::class, 'usuarios']);
            Route::get('/exportar/{tipo}', [Reportes::class, 'exportar']);
        });
    });
});
