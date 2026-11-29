-- ==============================================================================
-- SEEDER UNIFICADO COMPLETO: SISTEMA DE GESTIÓN DE LABORATORIOS (PostgreSQL)
-- Compatible con database/sql/script.sql (BD: labs)
-- Contraseña usuarios base de prueba: 12345678
-- Contraseña 24 auxiliares FICCT (9000001..9000024): Password123*
-- ==============================================================================
BEGIN;

-- 1. USUARIOS (Decano, Director, Encargado, Docentes, Auxiliares, Estudiante)
INSERT INTO "public"."Usuario" (
    "ci", "codigo", "nombre_usuario", "nombres", "apellidos", "genero",
    "fecha_nacimiento", "telefono", "email", "password",
    "is_decano", "is_director", "is_encargado", "is_docente", "is_auxiliar", "is_estudiante", "activo"
) VALUES
('1000001', 'DEC-001', 'cmontano', 'Carlos', 'Montaño Pérez', 'M', '1972-04-12', '70000001', 'decano@uagrm.edu.bo', '$2y$12$KX8.tnDnGQSu9KD7x0/vJuJbwn.U5dky7Rp/jZ0h1tDdOhvmt00Sa', TRUE, FALSE, FALSE, FALSE, FALSE, FALSE, TRUE),
('1000002', 'DIR-001', 'pgutierrez', 'Patricia', 'Gutiérrez Rojas', 'F', '1978-08-20', '70000002', 'director@uagrm.edu.bo', '$2y$12$KX8.tnDnGQSu9KD7x0/vJuJbwn.U5dky7Rp/jZ0h1tDdOhvmt00Sa', FALSE, TRUE, FALSE, FALSE, FALSE, FALSE, TRUE),
('1000003', 'ENC-001', 'ehigueras', 'Enrique', 'Higueras', 'M', '1986-11-05', '70000003', 'encargado@uagrm.edu.bo', '$2y$12$KX8.tnDnGQSu9KD7x0/vJuJbwn.U5dky7Rp/jZ0h1tDdOhvmt00Sa', FALSE, FALSE, TRUE, FALSE, FALSE, FALSE, TRUE),
('1000004', 'DOC-001', 'jvallejos', 'Julio', 'Vallejos Morales', 'M', '1979-06-30', '70000004', 'docente@uagrm.edu.bo', '$2y$12$KX8.tnDnGQSu9KD7x0/vJuJbwn.U5dky7Rp/jZ0h1tDdOhvmt00Sa', FALSE, FALSE, FALSE, TRUE, FALSE, FALSE, TRUE),
('1000005', 'AUX-001', 'jperez', 'Juan', 'Pérez Mendoza', 'M', '2001-02-14', '70000005', 'auxiliar1@uagrm.edu.bo', '$2y$12$KX8.tnDnGQSu9KD7x0/vJuJbwn.U5dky7Rp/jZ0h1tDdOhvmt00Sa', FALSE, FALSE, FALSE, FALSE, TRUE, FALSE, TRUE),
('1000006', 'AUX-002', 'msoliz', 'Mariana', 'Soliz Vaca', 'F', '2002-05-19', '70000006', 'auxiliar2@uagrm.edu.bo', '$2y$12$KX8.tnDnGQSu9KD7x0/vJuJbwn.U5dky7Rp/jZ0h1tDdOhvmt00Sa', FALSE, FALSE, FALSE, FALSE, TRUE, FALSE, TRUE),
('1000007', 'EST-001', 'apaz', 'Alejandra', 'Paz Hurtado', 'F', '2004-09-18', '70000007', 'estudiante@uagrm.edu.bo', '$2y$12$KX8.tnDnGQSu9KD7x0/vJuJbwn.U5dky7Rp/jZ0h1tDdOhvmt00Sa', FALSE, FALSE, FALSE, FALSE, FALSE, TRUE, TRUE);

-- 2. CARRERAS Y ASIGNACIÓN A USUARIOS
INSERT INTO "public"."Carrera" ("id", "codigo", "nombre", "sigla") VALUES
(1, '187-3', 'Ingeniería Informática', 'INF'),
(2, '187-4', 'Ingeniería en Sistemas', 'SIS'),
(3, '187-5', 'Ingeniería en Redes y Telecomunicaciones', 'RED');

INSERT INTO "public"."Carrera_usuario" ("usuario_ci", "carrera_id") VALUES
('1000001', 2), ('1000002', 2), ('1000003', 1), ('1000004', 2),
('1000005', 2), ('1000006', 1), ('1000007', 2);

-- 3. MATERIAS Y GRUPOS
INSERT INTO "public"."Materia" ("id", "sigla", "nombre", "codigo") VALUES
(1, 'INF513', 'Tecnología Web', 'MAT-513'),
(2, 'INF312', 'Bases de Datos I', 'MAT-312'),
(3, 'INF412', 'Sistemas Operativos II', 'MAT-412'),
(4, 'RDS310', 'Redes I', 'MAT-310');

INSERT INTO "public"."Grupo" ("id", "codigo", "materia_id") VALUES
(1, 'SA', 1),
(2, 'SB', 1),
(3, 'SC', 2),
(4, 'SA', 3),
(5, 'SA', 4);

-- 4. PERIODO ACADÉMICO VIGENTE (2026-2) Y GRUPO_PERIODO
INSERT INTO "public"."Periodo" ("id", "gestion", "semestre", "fecha_apertura", "fecha_finalizacion", "activo") VALUES
(1, 2026, 2, '2026-08-01', '2026-12-31', TRUE);

INSERT INTO "public"."Grupo_periodo" ("id", "grupo_id", "periodo_id", "docente") VALUES
(1, 1, 1, 'Ing. Evans Balcázar Veizaga'),
(2, 3, 1, 'Ing. Julio Vallejos Morales'),
(3, 4, 1, 'Ing. Patricia Gutiérrez Rojas'),
(4, 5, 1, 'Ing. Carlos Montaño Pérez'),
(5, 2, 1, 'Ing. Evans Balcázar Veizaga');

-- 5. LABORATORIOS (LAB-41 al LAB-46 y LAB-123)
INSERT INTO "public"."Laboratorio" ("id", "codigo", "nombre", "capacidad", "estado", "edificio", "piso") VALUES
(1, 'LAB-41', 'Laboratorio 41 - Desarrollo Web y BD', 40, TRUE, 'Módulo 236 (FICCT)', 4),
(2, 'LAB-42', 'Laboratorio 42 - Redes y Telecomunicaciones', 35, TRUE, 'Módulo 236 (FICCT)', 4),
(3, 'LAB-43', 'Laboratorio 43 - Computación Científica', 30, TRUE, 'Módulo 236 (FICCT)', 4),
(4, 'LAB-44', 'Laboratorio 44 - Ingeniería de Software', 35, TRUE, 'Módulo 236 (FICCT)', 4),
(5, 'LAB-45', 'Laboratorio 45 - Sistemas Operativos y Linux', 35, TRUE, 'Módulo 236 (FICCT)', 4),
(6, 'LAB-46', 'Laboratorio 46 - Inteligencia Artificial y Robótica', 30, TRUE, 'Módulo 236 (FICCT)', 4),
(7, 'LAB-123', 'Laboratorio 123 - Sala de Cómputo General', 45, TRUE, 'Módulo 236 (FICCT)', 1);

-- 6. HORARIOS DE CLASES FIJAS BASE (Lunes 10:00-11:30 INF513 SA en LAB-41; el resto del horario semanal se completa en seeds_ficct_2_2026.sql)
-- De 12:15 a 16:00 y los sábados quedan libres para reservas
INSERT INTO "public"."horario_laboratorio" ("id", "dia_semana", "hora_inicio", "hora_fin", "grupo_periodo_id", "laboratorio_id") VALUES
(1, 1, '10:00:00', '11:30:00', 1, 1);  -- Lunes 2h acad LAB-41: Tecnología Web (SA)

-- 7. HORARIOS DE AUXILIARES (turnos de 4 horas exactas de Lunes a Viernes, sin solapamientos; sábado queda libre)
-- LAB-41 mañana y media jornada: Juan (1000005) 07:00-11:00, Mariana (1000006) 11:00-15:00
INSERT INTO "public"."horario_auxiliares" ("id", "dia_semana", "hora_inicio", "hora_fin", "lat", "long", "auxiliar_ci", "periodo_id", "laboratorio_id") VALUES
(1,  1, '07:00:00', '11:00:00', -17.776500, -63.195100, '1000005', 1, 1),
(2,  2, '07:00:00', '11:00:00', -17.776500, -63.195100, '1000005', 1, 1),
(3,  3, '07:00:00', '11:00:00', -17.776500, -63.195100, '1000005', 1, 1),
(4,  4, '07:00:00', '11:00:00', -17.776500, -63.195100, '1000005', 1, 1),
(5,  5, '07:00:00', '11:00:00', -17.776500, -63.195100, '1000005', 1, 1),
(6,  1, '11:00:00', '15:00:00', -17.776500, -63.195100, '1000006', 1, 1),
(7,  2, '11:00:00', '15:00:00', -17.776500, -63.195100, '1000006', 1, 1),
(8,  3, '11:00:00', '15:00:00', -17.776500, -63.195100, '1000006', 1, 1),
(9,  4, '11:00:00', '15:00:00', -17.776500, -63.195100, '1000006', 1, 1),
(10, 5, '11:00:00', '15:00:00', -17.776500, -63.195100, '1000006', 1, 1);

-- Permuta de ejemplo ACEPTADA para el lunes 2026-11-30 entre Juan (id 1: 07-11) y Mariana (id 6: 11-15)
INSERT INTO "public"."Permuta_horario" ("id", "fecha_permuta", "motivo", "estado", "horario_origen_id", "horario_destino_id") VALUES
(1, '2026-11-30', 'Examen de grado en horario de la mañana', 'ACEPTADA', 1, 6);

-- 8. RESERVAS INICIALES (horas académicas de 45 min, incluye reserva de sábado)
INSERT INTO "public"."Reserva" (
    "id", "fecha_solicitud", "fecha_reserva", "hora_inicio", "hora_fin",
    "motivo", "prioridad", "es_excepcion", "estado", "observacion_resolucion",
    "laboratorio_id", "solicitante_ci", "aprobador_ci"
) VALUES
(1, '2026-11-27 09:15:00', '2026-11-30', '13:30:00', '15:00:00', 'Práctica extra de PostgreSQL GiST (2h acad.)', 2, FALSE, 'APROBADA', 'Aprobada automáticamente al encontrarse el laboratorio libre.', 1, '1000004', NULL),
(2, '2026-11-27 10:30:00', '2026-12-02', '15:00:00', '16:30:00', 'Laboratorio abierto de Redes Cisco (2h acad.)', 1, FALSE, 'APROBADA', 'Aprobada automáticamente.', 2, '1000006', NULL),
(3, '2026-11-27 11:45:00', '2026-12-05', '09:00:00', '11:15:00', 'Maratón de programación sabatina (3h acad.)', 2, FALSE, 'APROBADA', 'Aprobada automáticamente (sábado reservado).', 1, '1000004', NULL);

-- 9. CONVOCATORIA DE AUXILIARES (ÚNICA CONVOCATORIA VIGENTE DE LABORATORIO DE CÓMPUTO)
INSERT INTO "public"."Convocatoria" (
    "id", "titulo", "descripcion", "requisitos",
    "fecha_publicacion", "fecha_inicio", "fecha_cierre", "fecha_examen",
    "lugar_presentacion", "estado", "periodo_id", "creado_por_ci"
) VALUES
(1, 'Convocatoria Auxiliares de Laboratorio de Cómputo FICCT 2026-2',
    'La Facultad de Ingeniería en Ciencias de la Computación y Telecomunicaciones convoca a estudiantes regulares a postularse como Auxiliares de Laboratorio para soporte académico, control de equipos e inventario.',
    '• Ser estudiante regular inscrito en la gestión 2026-2.
• Tener vencido al menos el 5to semestre de la carrera (INF / SIS / RED).
• Promedio ponderado mínimo (PPA) de 60 puntos.
• Presentar fotocopia de CI, boleta de inscripción vigente y récord académico en Dirección de Laboratorios.',
    '2026-11-20', '2026-11-25', '2026-12-15', '2026-12-18',
    'Oficina de Encargado de Laboratorios (Ing. Enrique Higueras) - Módulo 236 Piso 4 (08:30 a 16:30)', 'VIGENTE', 1, '1000002');

-- 10. INVENTARIO, TICKETS Y OBJETOS PERDIDOS
INSERT INTO "public"."Item_inventario" (
    "id", "codigo", "nombre", "descripcion", "stock",
    "tipo", "estado", "ubicacion", "laboratorio_id", "item_padre_id"
) VALUES
-- Equipos base (IDs 1..3 preservados para integridad de tickets y pruebas)
(1, 'PC-LAB41-01', 'PC Estación 01 · Dell OptiPlex 7090', 'Core i7, 16GB RAM, SSD 512GB', 1, 'PC', 'OPERATIVO', 'LABORATORIO', 1, NULL),
(2, 'PROY-LAB41',  'Proyector Epson PowerLite X49', 'Proyector HD instalado en techo de Lab 41', 1, 'EQUIPO_GENERAL', 'OPERATIVO', 'LABORATORIO', 1, NULL),
(3, 'SW-LAB42-01', 'Switch Cisco Catalyst 2960', '24 puertos Gigabit Ethernet administrable', 6, 'EQUIPO_GENERAL', 'OPERATIVO', 'LABORATORIO', 2, NULL);

SELECT setval(pg_get_serial_sequence('"public"."Item_inventario"', 'id'), 3);

DO $$
DECLARE
    lab RECORD;
    lab_tag TEXT;
    pc_id INT;
    n INT;
    n_pad TEXT;
    pc_codigo TEXT;
    pc_estado TEXT;
BEGIN
    FOR lab IN SELECT id, codigo FROM "public"."Laboratorio" ORDER BY id LOOP
        lab_tag := REPLACE(lab.codigo, '-', '');

        -- 1 PC Docente por laboratorio + sus 4 componentes
        INSERT INTO "public"."Item_inventario" (
            "codigo", "nombre", "descripcion", "stock",
            "tipo", "estado", "ubicacion", "laboratorio_id", "item_padre_id"
        ) VALUES (
            'PC-' || lab_tag || '-DOC',
            'PC Docente · ' || lab.codigo,
            'Estación principal del docente · Core i7, 16GB RAM, SSD 512GB',
            1, 'PC', 'OPERATIVO', 'LABORATORIO', lab.id, NULL
        ) RETURNING id INTO pc_id;

        INSERT INTO "public"."Item_inventario" (
            "codigo", "nombre", "descripcion", "stock",
            "tipo", "estado", "ubicacion", "laboratorio_id", "item_padre_id"
        ) VALUES
        ('MON-' || lab_tag || '-DOC', 'Monitor 24" FHD · Docente ' || lab.codigo, 'Panel IPS FHD conectado a PC Docente', 1, 'COMPONENTE', 'OPERATIVO', 'LABORATORIO', lab.id, pc_id),
        ('CPU-' || lab_tag || '-DOC', 'Gabinete Workstation · Docente ' || lab.codigo, 'Core i7 / 16GB RAM / SSD 512GB', 1, 'COMPONENTE', 'OPERATIVO', 'LABORATORIO', lab.id, pc_id),
        ('TEC-' || lab_tag || '-DOC', 'Teclado USB · Docente ' || lab.codigo, 'Distribución Español Latino', 1, 'COMPONENTE', 'OPERATIVO', 'LABORATORIO', lab.id, pc_id),
        ('MOU-' || lab_tag || '-DOC', 'Mouse Óptico USB · Docente ' || lab.codigo, 'USB 1000 DPI', 1, 'COMPONENTE', 'OPERATIVO', 'LABORATORIO', lab.id, pc_id);

        -- 20 PCs Estudiantes por laboratorio + sus 4 componentes cada una
        FOR n IN 1..20 LOOP
            n_pad := LPAD(n::TEXT, 2, '0');
            pc_codigo := 'PC-' || lab_tag || '-' || n_pad;

            IF pc_codigo = 'PC-LAB41-01' THEN
                pc_id := 1;
                pc_estado := 'OPERATIVO';
            ELSE
                pc_estado := CASE
                    WHEN n = 10 OR (n = 18 AND lab.id % 2 = 1) THEN 'DANADO'
                    WHEN n = 6 OR (n = 14 AND lab.id % 2 = 0) THEN 'EN_MANTENIMIENTO'
                    ELSE 'OPERATIVO'
                END;

                INSERT INTO "public"."Item_inventario" (
                    "codigo", "nombre", "descripcion", "stock",
                    "tipo", "estado", "ubicacion", "laboratorio_id", "item_padre_id"
                ) VALUES (
                    pc_codigo,
                    'PC Estación ' || n_pad || ' · ' || lab.codigo,
                    CASE pc_estado
                        WHEN 'DANADO' THEN 'Reportada con falla de hardware para revisión técnica'
                        WHEN 'EN_MANTENIMIENTO' THEN 'En mantenimiento preventivo / actualización de software'
                        ELSE 'Core i7, 16GB RAM, SSD 512GB'
                    END,
                    1, 'PC', pc_estado, 'LABORATORIO', lab.id, NULL
                ) RETURNING id INTO pc_id;
            END IF;

            INSERT INTO "public"."Item_inventario" (
                "codigo", "nombre", "descripcion", "stock",
                "tipo", "estado", "ubicacion", "laboratorio_id", "item_padre_id"
            ) VALUES
            ('MON-' || lab_tag || '-' || n_pad, 'Monitor 24" FHD #' || n_pad, 'Resolución FHD IPS · ' || pc_codigo, 1, 'COMPONENTE', 'OPERATIVO', 'LABORATORIO', lab.id, pc_id),
            ('CPU-' || lab_tag || '-' || n_pad, 'Gabinete #' || n_pad || ' · ' || lab.codigo, 'Core i7 / 16GB RAM / SSD 512GB', 1, 'COMPONENTE', pc_estado, 'LABORATORIO', lab.id, pc_id),
            ('TEC-' || lab_tag || '-' || n_pad, 'Teclado USB #' || n_pad, 'Distribución Español Latino', 1, 'COMPONENTE', 'OPERATIVO', 'LABORATORIO', lab.id, pc_id),
            ('MOU-' || lab_tag || '-' || n_pad, 'Mouse Óptico #' || n_pad, 'USB 1000 DPI', 1, 'COMPONENTE', 'OPERATIVO', 'LABORATORIO', lab.id, pc_id);
        END LOOP;

        -- Equipo general de sala (proyector) para labs distintos de LAB-41
        IF lab.codigo <> 'LAB-41' THEN
            INSERT INTO "public"."Item_inventario" (
                "codigo", "nombre", "descripcion", "stock",
                "tipo", "estado", "ubicacion", "laboratorio_id", "item_padre_id"
            ) VALUES (
                'PROY-' || lab_tag,
                'Proyector Multimedia · ' || lab.codigo,
                'Proyector instalado en techo del aula',
                1, 'EQUIPO_GENERAL', 'OPERATIVO', 'LABORATORIO', lab.id, NULL
            );
        END IF;
    END LOOP;
END $$;

-- Repuestos y consumibles en Depósito Central (ubicacion = 'DEPOSITO', laboratorio_id = NULL)
INSERT INTO "public"."Item_inventario" (
    "codigo", "nombre", "descripcion", "stock",
    "tipo", "estado", "ubicacion", "laboratorio_id", "item_padre_id"
) VALUES
('REP-MON-01',  'Monitor Dell 24" Repuesto A', 'Monitor de reemplazo en depósito central', 1, 'COMPONENTE', 'OPERATIVO', 'DEPOSITO', NULL, NULL),
('REP-TEC-01',  'Teclado Logitech K120 Repuesto', 'Nuevo en caja sin asignar', 1, 'COMPONENTE', 'OPERATIVO', 'DEPOSITO', NULL, NULL),
('REP-MOU-01',  'Mouse Óptico Logitech M90 Repuesto', 'Nuevo en caja sin asignar', 1, 'COMPONENTE', 'OPERATIVO', 'DEPOSITO', NULL, NULL),
('CON-HDMI-01', 'Cables HDMI 2.0 (2 metros)', 'Stock de cables HDMI de repuesto', 12, 'CONSUMIBLE', 'OPERATIVO', 'DEPOSITO', NULL, NULL),
('CON-UTP-01',  'Patch Cords Cat6 1.5m', 'Stock para prácticas de redes y reemplazos', 30, 'CONSUMIBLE', 'OPERATIVO', 'DEPOSITO', NULL, NULL);

INSERT INTO "public"."Ticket_incidencia" (
    "id", "asunto", "descripcion", "solucion_aplicada", "estado", "prioridad",
    "fecha_incidencia", "fecha_solucion", "laboratorio_id", "item_inventario_id", "usuario_reporta_ci", "usuario_atiende_ci"
) VALUES
(1, 'Cable HDMI con falso contacto en proyector', 'La imagen parpadea al conectar laptops al proyector del Lab 41.', NULL, 'PENDIENTE', 'ALTA', '2026-11-27 11:00:00', NULL, 1, 2, '1000005', NULL),
(2, 'Actualización de PostgreSQL en máquinas fila 2', 'Faltaba la extensión btree_gist en 3 equipos.', 'Instalado postgresql-contrib y reiniciado servicio.', 'RESUELTO', 'MEDIA', '2026-11-25 14:20:00', '2026-11-25 16:00:00', 1, 1, '1000004', '1000003');

INSERT INTO "public"."Objeto_perdido" (
    "id", "nombre", "descripcion_objeto", "estado_devolucion", "fecha_hallazgo",
    "laboratorio_id", "usuario_registra_ci"
) VALUES
(1, 'Flash Drive Kingston 64GB', 'Color negro con llavero azul encontrado en PC-12', FALSE, '2026-11-27', 1, '1000005'),
(2, 'Cargador Lenovo USB-C 65W', 'Dejado bajo el mesón del docente', FALSE, '2026-11-26', 2, '1000006');

-- 11. ASISTENCIAS Y CHAT
INSERT INTO "public"."Asistencia_auxiliar" (
    "id", "fecha", "hora_entrada", "hora_salida", "lat", "long", "estado", "observacion", "auxiliar_ci"
) VALUES
(1, '2026-11-27', '07:02:00', '11:00:00', -17.776510, -63.195120, 'PRESENTE', 'Turno cumplido sin novedades', '1000005'),
(2, '2026-11-27', '11:18:00', '15:00:00', -17.776520, -63.195115, 'RETRASO', 'Ingreso 18 min después por tráfico', '1000006');

INSERT INTO "public"."Chat" ("id", "contenido", "estado_lectura", "emisor_ci", "receptor_ci") VALUES
(1, 'Hola Mariana, ¿me podés cubrir el turno del lunes 30 en la mañana por favor?', TRUE, '1000005', '1000006'),
(2, 'Claro Juan, ya acepté la permuta en el sistema.', FALSE, '1000006', '1000005');

-- 12. NOTIFICACIONES
INSERT INTO "public"."Notificacion" ("id", "titulo", "mensaje") VALUES
(1, 'Nueva reserva automática confirmada', 'El docente Julio Vallejos Morales reservó Laboratorio 41 el 2026-11-30 de 13:30 a 15:00.');

INSERT INTO "public"."Notificacion_usuario" ("notificacion_id", "usuario_ci", "leida") VALUES
(1, '1000003', FALSE);

-- 13. CONTADOR DE PÁGINAS
INSERT INTO "public"."contador_pagina" ("nombre", "cantidad") VALUES
('inicio', 12), ('convocatorias', 5), ('horarios', 8);

-- Sincronizar secuencias IDENTITY para futuros INSERTs sin especificar id
SELECT setval(pg_get_serial_sequence('"public"."Carrera"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Carrera"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Materia"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Materia"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Grupo"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Grupo"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Periodo"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Periodo"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Grupo_periodo"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Grupo_periodo"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Laboratorio"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Laboratorio"), 1));
SELECT setval(pg_get_serial_sequence('"public"."horario_laboratorio"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."horario_laboratorio"), 1));
SELECT setval(pg_get_serial_sequence('"public"."horario_auxiliares"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."horario_auxiliares"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Permuta_horario"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Permuta_horario"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Reserva"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Reserva"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Convocatoria"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Convocatoria"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Item_inventario"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Item_inventario"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Ticket_incidencia"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Ticket_incidencia"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Objeto_perdido"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Objeto_perdido"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Asistencia_auxiliar"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Asistencia_auxiliar"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Chat"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Chat"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Notificacion"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Notificacion"), 1));


-- ==============================================================================
-- 14. MAESTRO DE OFERTA FICCT 2-2026 Y 24 AUXILIARES DE LABORATORIO
-- ==============================================================================
-- 2. Usuarios Auxiliares de Laboratorio (24 auxiliares FICCT cubriendo turnos de 4h L-V en LAB-41..46 y LAB-123; contraseña: Password123*)
INSERT INTO "public"."Usuario" ("ci", "codigo", "nombre_usuario", "nombres", "apellidos", "email", "password", "is_auxiliar", "is_estudiante", "activo") VALUES
('9000001', '2200001', 'gabriel.mariscal', 'Gabriel', 'Mariscal Montenegro', 'gabriel.mariscal@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000002', '2200002', 'eliezer.chavez', 'Eliezer', 'Chavez Salas', 'eliezer.chavez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000003', '2200003', 'gonzalo.tarqui', 'Gonzalo', 'Tarqui Ignacio', 'gonzalo.tarqui@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000004', '2200004', 'juliano.eguez', 'Juliano Rodrigo', 'Eguez Montero', 'juliano.eguez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000005', '2200005', 'luis.fernandez', 'Luis Miguel', 'Fernandez Beltran', 'luis.fernandez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000006', '2200006', 'jose.fernandez', 'José Carlo', 'Fernandez Rodas', 'jose.fernandez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000007', '2200007', 'gabriel.lopez', 'Gabriel Andrés', 'López Franco', 'gabriel.lopez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000008', '2200008', 'alicia.rivas', 'Alicia', 'Rivas Romana', 'alicia.rivas@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000009', '2200009', 'nicolas.verduguez', 'Nicolas', 'Verduguez Teran', 'nicolas.verduguez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000010', '2200010', 'raul.farrel', 'Raul', 'Farrel Vaca', 'raul.farrel@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000011', '2200011', 'cesar.caballero', 'Cesar Alejandro', 'Caballero Caballero', 'cesar.caballero@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000012', '2200012', 'camila.galviz', 'Camila Adriana', 'Galviz Aramayo', 'camila.galviz@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000013', '2200013', 'freddy.padilla', 'Freddy Andre', 'Padilla Nina', 'freddy.padilla@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000014', '2200014', 'carlos.rivero', 'Carlos', 'Rivero Ardaya', 'carlos.rivero@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000015', '2200015', 'diego.yebara', 'Diego Rodrigo', 'Yebara Velazquez', 'diego.yebara@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000016', '2200016', 'jorge.rojas', 'Jorge Leonel', 'Rojas Farell', 'jorge.rojas@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000017', '2200017', 'gilmer.torrico', 'Gilmer Luis', 'Torrico Maquera', 'gilmer.torrico@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000018', '2200018', 'nataly.martinez', 'Nataly Vanessa', 'Martinez Martinez', 'nataly.martinez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000019', '2200019', 'arnulfo.velasquez', 'Arnulfo', 'Velasquez Paz', 'arnulfo.velasquez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000020', '2200020', 'mauro.gutierrez', 'Mauro Boris', 'Gutierrez Primintela', 'mauro.gutierrez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000021', '2200021', 'benjamin.condori', 'Benjamin', 'Condori Vasquez', 'benjamin.condori@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000022', '2200022', 'carlos.barrios', 'Carlos Leonel', 'Barrios Mayorga', 'carlos.barrios@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000023', '2200023', 'jairo.sanabria', 'Jairo', 'Sanabria Ortega', 'jairo.sanabria@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE),
('9000024', '2200024', 'edmundo.zenteno', 'Edmundo Junior', 'Zenteno Rojas', 'edmundo.zenteno@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, FALSE, TRUE)
ON CONFLICT ("ci") DO NOTHING;

-- 3. Horarios de Auxiliares: bloques exactos de 4 horas Lunes a Viernes sin solapamientos
-- LAB-41 ya tiene 07-11 (1000005) y 11-15 (1000006); aquí se asignan los 24 auxiliares FICCT
WITH asignaciones(aux_ci, lab_code, hi, hf) AS (
  VALUES
    ('9000001', 'LAB-41',  TIME '15:00:00', TIME '19:00:00'),
    ('9000002', 'LAB-41',  TIME '19:00:00', TIME '23:00:00'),
    ('9000003', 'LAB-42',  TIME '07:00:00', TIME '11:00:00'),
    ('9000004', 'LAB-42',  TIME '11:00:00', TIME '15:00:00'),
    ('9000005', 'LAB-42',  TIME '15:00:00', TIME '19:00:00'),
    ('9000006', 'LAB-42',  TIME '19:00:00', TIME '23:00:00'),
    ('9000007', 'LAB-43',  TIME '07:00:00', TIME '11:00:00'),
    ('9000008', 'LAB-43',  TIME '11:00:00', TIME '15:00:00'),
    ('9000009', 'LAB-43',  TIME '15:00:00', TIME '19:00:00'),
    ('9000010', 'LAB-43',  TIME '19:00:00', TIME '23:00:00'),
    ('9000011', 'LAB-44',  TIME '07:00:00', TIME '11:00:00'),
    ('9000012', 'LAB-44',  TIME '11:00:00', TIME '15:00:00'),
    ('9000013', 'LAB-44',  TIME '15:00:00', TIME '19:00:00'),
    ('9000014', 'LAB-44',  TIME '19:00:00', TIME '23:00:00'),
    ('9000015', 'LAB-45',  TIME '07:00:00', TIME '11:00:00'),
    ('9000016', 'LAB-45',  TIME '11:00:00', TIME '15:00:00'),
    ('9000017', 'LAB-45',  TIME '15:00:00', TIME '19:00:00'),
    ('9000018', 'LAB-45',  TIME '19:00:00', TIME '23:00:00'),
    ('9000019', 'LAB-46',  TIME '07:00:00', TIME '11:00:00'),
    ('9000020', 'LAB-46',  TIME '11:00:00', TIME '15:00:00'),
    ('9000021', 'LAB-46',  TIME '15:00:00', TIME '19:00:00'),
    ('9000022', 'LAB-46',  TIME '19:00:00', TIME '23:00:00'),
    ('9000023', 'LAB-123', TIME '07:00:00', TIME '11:00:00'),
    ('9000024', 'LAB-123', TIME '11:00:00', TIME '15:00:00')
)
INSERT INTO "public"."horario_auxiliares" ("dia_semana", "hora_inicio", "hora_fin", "lat", "long", "auxiliar_ci", "periodo_id", "laboratorio_id")
SELECT d.dia, a.hi, a.hf, -17.776340, -63.195050, a.aux_ci, p."id", l."id"
FROM asignaciones a
CROSS JOIN (VALUES (1), (2), (3), (4), (5)) AS d(dia)
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
JOIN "public"."Laboratorio" l ON l."codigo" = a.lab_code
ON CONFLICT DO NOTHING;

-- 4. Materias del Maestro de Oferta 2-2026
INSERT INTO "public"."Materia" ("sigla", "nombre", "codigo") VALUES
('ADM100', 'ADMINISTRACION', 'ADM100'),
('ADM200', 'CONTABILIDAD', 'ADM200'),
('ADM320', 'FINANZAS PARA LA EMPRESA', 'ADM320'),
('ADM330', 'ORGANIZACIÓN Y METODOS', 'ADM330'),
('ECO300', 'ECONOMIA PARA LA GESTION', 'ECO300'),
('ECO449', 'PREPARACION Y EVALUACION PROYECTOS', 'ECO449'),
('ELC002', 'COSTOS Y PRESUPUESTOS', 'ELC002'),
('ELC003', 'PRODUCCIÓN Y MARKETING', 'ELC003'),
('ELC005', 'INGENIERIA DE LA CALIDAD', 'ELC005'),
('ELC008', 'LEGISLACION EN CS DE LA COMPUTACION', 'ELC008'),
('ELC102', 'PROGRAMACION GRAFICA', 'ELC102'),
('ELC103', 'TOPIC. AVANZ DE PROGRAMACION', 'ELC103'),
('ELC105', 'INTERACCIÓN HOMBRE COMPUTADOR', 'ELC105'),
('ELC107', 'CRIPTOGRAFIA Y SEGURIDAD', 'ELC107'),
('ELC201', 'DISEÑO DE CIRCUITOS INTEGRADOS', 'ELC201'),
('ELC203', 'SISTEMAS DE COMUNICACIÓN SCADA', 'ELC203'),
('ELC204', 'TELEVISION DIGITAL', 'ELC204'),
('ELC206', 'LINEAS DE TRANSMISION Y ANTENAS', 'ELC206'),
('ELC208', 'REDES ADHOC', 'ELC208'),
('ELT241', 'TEORIA DE CAMPOS', 'ELT241'),
('ELT352', 'CIRCUITOS DIGITALES', 'ELT352'),
('ELT354', 'SEÑALES Y SISTEMAS', 'ELT354'),
('ELT362', 'SISTEMAS LOGICOS Y DIGITALES II', 'ELT362'),
('ELT374', 'SISTEMAS DE COMUNICACIÓN I', 'ELT374'),
('ELT384', 'SISTEMAS DE COMUNICACIÓN II', 'ELT384'),
('FIS100', 'FISICA I', 'FIS100'),
('FIS102', 'FISICA II', 'FIS102'),
('FIS120', 'FISICA II', 'FIS120'),
('FIS200', 'FISICA III', 'FIS200'),
('INF110', 'INTRODUCCION A LA INFORMATICA', 'INF110'),
('INF111', 'ARQUITECTURA DE COMPUTADORES', 'INF111'),
('INF112', 'BASE DE DATOS I', 'INF112'),
('INF119', 'ESTRUCTURAS DISCRETAS', 'INF119'),
('INF120', 'PROGRAMACION I', 'INF120'),
('INF123', 'SISTEMAS OPERATIVOS I', 'INF123'),
('INF210', 'PROGRAMACION II', 'INF210'),
('INF211', 'ARQUITECTURA DE COMPUTADORES', 'INF211'),
('INF212', 'BASE DE DATOS II', 'INF212'),
('INF219', 'INGENIERÍA DE REQUISITOS Y MODELADO', 'INF219'),
('INF220', 'ESTRUCTURA DE DATOS I', 'INF220'),
('INF221', 'PROGRAMACION ENSAMBLADOR', 'INF221'),
('INF225', 'REDES I', 'INF225'),
('INF252', 'ARQUITECTURA DE SOFTWARE', 'INF252'),
('INF307', 'CRIPTOGRAFIA', 'INF307'),
('INF310', 'ESTRUCTURA DE DATOS II', 'INF310'),
('INF312', 'BASE DE DATOS I', 'INF312'),
('INF318', 'PROGRAMACION LOGICA Y FUNCIONAL', 'INF318'),
('INF319', 'LENGUAJES FORMALES', 'INF319'),
('INF322', 'BASE DE DATOS II', 'INF322'),
('INF323', 'SISTEMAS OPERATIVOS I', 'INF323'),
('INF329', 'COMPILADORES', 'INF329'),
('INF342', 'SISTEMAS DE INFORMACION I', 'INF342'),
('INF412', 'SISTEMAS DE INFORMACION II', 'INF412'),
('INF413', 'SISTEMAS OPERATIVOS II', 'INF413'),
('INF418', 'INTELIGENCIA ARTIFICIAL', 'INF418'),
('INF422', 'INGENIERIA DE SOFTWARE I', 'INF422'),
('INF423', 'REDES II', 'INF423'),
('INF428', 'SISTEMAS EXPERTOS', 'INF428'),
('INF432', 'SISTEMAS SOPORTE A TOMA DECISIONES', 'INF432'),
('INF433', 'REDES I', 'INF433'),
('INF442', 'SISTEMAS DE INFORMACION GEOGRAFICA', 'INF442'),
('INF462', 'AUDITORIA INFORMATICA', 'INF462'),
('INF511', 'TALLER DE GRADO I (INFORMÁTICA)', 'INF511'),
('INF512', 'INGENIERIA DE SOFTWARE II', 'INF512'),
('INF513', 'TECNOLOGIA WEB', 'INF513'),
('INF552', 'ARQUITECTURA DE SOFTWARE', 'INF552'),
('LIN100', 'INGLES TECNICO I', 'LIN100'),
('LIN101', 'INGLES TECNICO II', 'LIN101'),
('MAT101', 'CALCULO I', 'MAT101'),
('MAT102', 'CALCULO II', 'MAT102'),
('MAT103', 'ALGEBRA LINEAL', 'MAT103'),
('MAT202', 'PROBABILIDADES Y ESTADISTICA I', 'MAT202'),
('MAT205', 'METODOS NUMERICOS', 'MAT205'),
('MAT207', 'ECUACIONES DIFERENCIALES', 'MAT207'),
('MAT302', 'PROBABILIDADES Y ESTADISTICA II', 'MAT302'),
('MAT329', 'INVESTIGACION OPERATIVA I', 'MAT329'),
('MAT419', 'INVESTIGACION OPERATIVA II', 'MAT419'),
('MET100', 'METODOLOGÍA DE LA INVESTIGACIÓN', 'MET100'),
('RDS210', 'ANALISIS DE CIRCUITOS', 'RDS210'),
('RDS220', 'ANALISIS DE CIRCUITOS ELECTRONICOS', 'RDS220'),
('RDS310', 'ELECTRONICA APLICADA A REDES', 'RDS310'),
('RDS320', 'INTERPRETACION DE SISTEMAS Y SEÑALES', 'RDS320'),
('RDS410', 'APLICACIONES CON MICROPROCESADORES', 'RDS410'),
('RDS421', 'TALLER DE ANALISIS Y DISEÑO DE REDES', 'RDS421'),
('RDS429', 'LEGISLACION EN REDES Y TELECOMUNICA', 'RDS429'),
('RDS511', 'GESTION Y ADMINISTRACION DE REDES', 'RDS511'),
('RDS512', 'REDES INALAMBRICAS Y COM. MOVILES', 'RDS512'),
('RDS519', 'SEGURIDAD EN REDES Y TX DE DATOS', 'RDS519'),
('ROB101', 'INTRODUCCIÓN A LA ROBOTICA', 'ROB101'),
('ROB102', 'DIBUJO MECANICO EN CAD', 'ROB102'),
('ROB103', 'ESTATICA', 'ROB103'),
('ROB104', 'PENSAMIENTO CRITICO Y CREATIVO', 'ROB104'),
('ROB201', 'ELECTRICIDAD Y MAGNETISMO', 'ROB201'),
('ROB202', 'TECNOLOGIA DE LA MANUFACTURA', 'ROB202'),
('ROB203', 'DINAMICA', 'ROB203')
ON CONFLICT ("sigla") DO NOTHING;

-- 5. Grupos
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'BI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'C1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'C1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT205'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'CI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'ER', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELT352'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'F1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'I1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'I1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF111'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'I1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF123'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'I1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF212'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'I1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF219'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'I1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF312'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'I1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MET100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'I2', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'I2', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF123'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'I2', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'I2', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MET100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'I3', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MET100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'I4', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF112'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'MV', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ADM200'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'MV', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'MV', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF119'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'MV', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'LIN100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'MV', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'LIN101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'MV', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'MV', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'MV', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT103'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'MV', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT202'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'MV', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT205'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'MV', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT207'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'NW', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'NW', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'LIN100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'NW', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT207'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'NX', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'NX', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'LIN100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'NX', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT207'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELC203'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELT354'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELT362'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF119'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF211'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF220'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF423'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT202'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT207'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'R2', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ADM100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ADM200'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ADM320'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ADM330'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ECO300'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ECO449'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELC002'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELC003'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELC005'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELC008'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELC102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELC103'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELC105'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELC107'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELC201'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELC206'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELC208'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS200'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF112'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF120'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF210'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF211'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF220'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF221'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF252'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF310'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF318'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF319'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF323'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF329'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF342'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF412'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF413'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF418'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF432'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF433'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF442'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF462'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF511'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF513'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF552'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT103'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT207'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT302'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT419'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MET100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'RDS210'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'RDS320'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'RDS410'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'RDS421'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'RDS429'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'RDS511'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'RDS512'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SA', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'RDS519'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ADM100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ADM200'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ECO300'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS200'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF120'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF210'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF211'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF220'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF221'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF310'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF322'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF412'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF413'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF422'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF423'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF428'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF433'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF512'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'LIN101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT103'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT202'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT302'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT329'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MET100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'RDS210'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SB', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'RDS310'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ADM100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ADM320'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ADM330'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELT241'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS200'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF120'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF210'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF221'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF312'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF323'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF342'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF422'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF423'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF433'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF511'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF513'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'LIN101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT103'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT202'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT205'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT207'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SC', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT419'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SD', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SD', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF120'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SD', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF210'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SD', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF220'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SD', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF322'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SD', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SD', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT103'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SD', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT202'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SD', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT205'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SE', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF119'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SE', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'LIN101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SE', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT103'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SE', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT205'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SF', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SF', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF119'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SF', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF120'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SF', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SF', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT103'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SG', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SG', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF120'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SG', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SH', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF119'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SH', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF120'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SH', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ECO449'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF111'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF120'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF210'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF219'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF225'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF307'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF432'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF442'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT202'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SI', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT302'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SK', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SK', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF119'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SM', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SN', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SN', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SP', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SP', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF119'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SP', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SR', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELC204'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SR', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELT374'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SR', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ELT384'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SS', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SS', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF511'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SX', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF221'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SX', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF310'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SY', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SZ', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SZ', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'LIN101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SZ', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SZ', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT329'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'SZ', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'RDS220'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'W1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS120'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'W1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MET100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'W1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ROB101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'W1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ROB102'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'W1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ROB103'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'W1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ROB104'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'W1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ROB201'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'W1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ROB202'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'W1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'ROB203'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'W2', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MET100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF119'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'LIN100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z1', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z2', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z2', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z2', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF119'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z2', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'LIN100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z2', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z3', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z3', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF119'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z3', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z4', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z4', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z4', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF119'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z4', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z5', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z5', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z5', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF119'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z5', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'LIN100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z5', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z6', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'FIS100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z6', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF110'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z6', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'INF119'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z6', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'LIN100'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;
INSERT INTO "public"."Grupo" ("codigo", "materia_id")
SELECT 'Z6', m."id" FROM "public"."Materia" m WHERE m."sigla" = 'MAT101'
ON CONFLICT ("codigo", "materia_id") DO NOTHING;

-- 6. Grupos por Periodo 2-2026 (con Docente)
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'FLORES FLORES MARCOS OSCAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ADM100' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'FLORES FLORES MARCOS OSCAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ADM100' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CABELLO MERIDA JUAN RUBEN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ADM100' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ARANA GONZALES RODOLFO ERASMO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT103' AND g."codigo" = 'MV'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CORTEZ UZEDA JULIO MARTIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT103' AND g."codigo" = 'SD'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GUTIERREZ BRUNO KATIME ESTHER'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT103' AND g."codigo" = 'SE'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GIANELLA PEREDO EDUARDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT103' AND g."codigo" = 'SF'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CORTEZ UZEDA JULIO MARTIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT103' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CORTEZ UZEDA JULIO MARTIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT103' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CORTEZ UZEDA JULIO MARTIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT103' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MONRROY DIPP VICTOR FERNANDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'RDS210' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MONRROY DIPP VICTOR FERNANDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'RDS210' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MONRROY DIPP VICTOR FERNANDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'RDS220' AND g."codigo" = 'SZ'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CARVAJAL CORDERO MARCIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'RDS410' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'HINOJOSA SAAVEDRA JOSE SAID'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF211' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'HINOJOSA SAAVEDRA JOSE SAID'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF211' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'HINOJOSA SAAVEDRA JOSE SAID'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF111' AND g."codigo" = 'SI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CABALLERO RUA MAURICIO CHRISTIAN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF211' AND g."codigo" = 'R1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'HINOJOSA SAAVEDRA JOSE SAID'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF111' AND g."codigo" = 'I1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VEIZAGA GONZALES JOSUE OBED'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF252' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VEIZAGA GONZALES JOSUE OBED'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF552' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'AGUILAR VERDUGUEZ EDWIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF462' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VEIZAGA GONZALES JOSUE OBED'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF112' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VEIZAGA GONZALES JOSUE OBED'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF312' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'RAMIREZ ARISPE FELIX JORGE'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF312' AND g."codigo" = 'I1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PEINADO PEREIRA JUAN CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF112' AND g."codigo" = 'I4'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PEREZ FERREIRA UBALDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF322' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PEREZ FERREIRA UBALDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF322' AND g."codigo" = 'SD'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF212' AND g."codigo" = 'I1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ACOSTA CABEZAS BARTOLO JAVIER'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'Z5'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CARREÑO PEREIRA ANDRES'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'Z6'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'RODRIGUEZ LOPEZ ALAN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'MV'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'TEJERINA GUERRA JULIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'CI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MORALES MENDEZ MAGALY'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'SF'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'DURAN CESPEDES BERTHY RONALD'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'SP'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'JUSTINIANO VACA JUAN TOMAS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SILES MUÑOZ FELIX'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'Z1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ABARCA SOTA NANCY'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'Z2'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MIRANDA CARRASCO CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'Z3'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VALDELOMAR ORELLANA TOMAS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'Z4'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'JUSTINIANO VACA JUAN TOMAS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'SZ'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'AVENDAÑO GONZALES EUDAL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'F1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CALIZAYA AJHUACHO JONNY FIDEL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'SG'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'JUSTINIANO ROCA RONALD'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'I2'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT101' AND g."codigo" = 'R1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PONCE CALIZAYA JOHNY MIGUEL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT102' AND g."codigo" = 'MV'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MORALES MENDEZ MAGALY'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT102' AND g."codigo" = 'C1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VELASCO GUAMAN ANGEL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT102' AND g."codigo" = 'SH'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CALIZAYA AJHUACHO JONNY FIDEL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT102' AND g."codigo" = 'SN'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CANO CESPEDES EVER'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT102' AND g."codigo" = 'R2'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT102' AND g."codigo" = 'SD'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GUARACHI SOLANO JONATHAN FELIX'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT102' AND g."codigo" = 'R1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CABALLERO RUA MAURICIO CHRISTIAN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELT352' AND g."codigo" = 'ER'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'BARROSO VIRUEZ GINO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF329' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PARRADO RUIZ FERNANDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ADM200' AND g."codigo" = 'MV'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'OROSCO GOMEZ RUBEN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ADM200' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'FLORES FLORES MARCOS OSCAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ADM200' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CHAHIN AVICHACRA JUAN MANUEL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELC002' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PEREZ DELGADILLO SHIRLEY EULALIA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELC107' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PEREZ DELGADILLO SHIRLEY EULALIA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF307' AND g."codigo" = 'SI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'JUSTINIANO SUAREZ MIXY'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ROB102' AND g."codigo" = 'W1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SALVATIERRA MERCADO ROLANDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ROB203' AND g."codigo" = 'W1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'HINOJOSA SAAVEDRA JOSE SAID'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELC201' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'TERRAZAS SOTO RICARDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ECO300' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'TERRAZAS SOTO RICARDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ECO300' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT207' AND g."codigo" = 'MV'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MIRANDA CARRASCO CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT207' AND g."codigo" = 'NW'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GRAGEDA ESCUDERO MARIO WILSON'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT207' AND g."codigo" = 'NX'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GRAGEDA ESCUDERO MARIO WILSON'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT207' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'AVENDAÑO GONZALES EUDAL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT207' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SEÑA AVENDAÑO EULOGIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT207' AND g."codigo" = 'R1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ROSALES FUENTES JORGE MARCELO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ROB201' AND g."codigo" = 'W1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SILES MUÑOZ FELIX'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'RDS310' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GIANELLA PEREDO LUIS ANTONIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ROB103' AND g."codigo" = 'W1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'LOPEZ WINNIPEG MARIO MILTON'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF220' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CAMPOS BARRERA MARIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF220' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'LOPEZ WINNIPEG MARIO MILTON'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF220' AND g."codigo" = 'SD'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PEINADO PEREIRA JUAN CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF220' AND g."codigo" = 'R1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PEINADO PEREIRA JUAN CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF310' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VACA PINTO CESPEDES ROBERTO CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF310' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VARGAS YAPURA EDWIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF310' AND g."codigo" = 'SX'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MARTINEZ CARDONA SARAH MIRNA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF119' AND g."codigo" = 'SP'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GUTIERREZ BRUNO KATIME ESTHER'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF119' AND g."codigo" = 'Z1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GUTIERREZ BRUNO KATIME ESTHER'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF119' AND g."codigo" = 'Z5'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MARTINEZ CARDONA SARAH MIRNA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF119' AND g."codigo" = 'Z6'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VARGAS CASTILLO CIRO EDGAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF119' AND g."codigo" = 'SE'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MARTINEZ CARDONA SARAH MIRNA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF119' AND g."codigo" = 'SF'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MIRANDA CARRASCO CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF119' AND g."codigo" = 'SH'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GUTIERREZ BRUNO KATIME ESTHER'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF119' AND g."codigo" = 'SK'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ALVAREZ VEGA WILSON DARIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF119' AND g."codigo" = 'Z4'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'AGUILAR VALVERDE JHONNY'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF119' AND g."codigo" = 'Z2'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF119' AND g."codigo" = 'Z3'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'AGUILAR VALVERDE JHONNY'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF119' AND g."codigo" = 'R1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'INOCENTE BALDERRAMA DAVID'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF119' AND g."codigo" = 'MV'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'TERRAZAS SOTO RICARDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ADM320' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CABELLO MERIDA JUAN RUBEN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ADM320' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS100' AND g."codigo" = 'MV'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'LAMAS RODRIGUEZ MARCOS RODRIGO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS100' AND g."codigo" = 'I1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SANCHEZ HERVAS JOSE GABRIEL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS100' AND g."codigo" = 'SG'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CALDERON FLORES MODESTO FRANKLIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS100' AND g."codigo" = 'Z4'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CAYOJA LUCANA VICTOR MILTON'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS100' AND g."codigo" = 'SI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CAYOJA LUCANA VICTOR MILTON'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS100' AND g."codigo" = 'SK'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SANCHEZ VELASCO ENRIQUE'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS100' AND g."codigo" = 'SM'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CANO CESPEDES JORGE'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS100' AND g."codigo" = 'SP'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ORTIZ ARTEAGA VICTOR HUGO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS100' AND g."codigo" = 'Z1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ROMAN ROCA RUFINO WILBERTO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS100' AND g."codigo" = 'Z2'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'LAZO ARTEAGA CARLOS ROBERTO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS100' AND g."codigo" = 'Z5'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CABALLERO TRUJILLO YSELA ANGELICA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS100' AND g."codigo" = 'I2'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS100' AND g."codigo" = 'R1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS100' AND g."codigo" = 'Z6'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CALDERON FLORES MODESTO FRANKLIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS102' AND g."codigo" = 'NW'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CALDERON FLORES MODESTO FRANKLIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS102' AND g."codigo" = 'NX'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ZEBALLOS PAREDES DANIEL LUIS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS102' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ZEBALLOS PAREDES DANIEL LUIS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS102' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ZEBALLOS PAREDES DANIEL LUIS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS102' AND g."codigo" = 'BI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ROCHA ARGOTE FERNANDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS102' AND g."codigo" = 'R1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS120' AND g."codigo" = 'W1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SEÑA AVENDAÑO EULOGIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS200' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ARGOTE CLAROS IRMA ISABEL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS200' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SALVATIERRA MERCADO ROLANDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'FIS200' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'FLORES GARCIA CARLOS ISRAEL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'RDS511' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CALLE TERRAZAS EDWIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELC005' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GARZON CUELLAR ANGELICA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF219' AND g."codigo" = 'SI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF219' AND g."codigo" = 'I1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MARTINEZ CANEDO ROLANDO ANTONIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF422' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MARTINEZ CANEDO ROLANDO ANTONIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF422' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MARTINEZ CANEDO ROLANDO ANTONIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF512' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CLAURE MEDRANO DE OROPEZA ELIZABETH'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'LIN100' AND g."codigo" = 'Z1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CLAURE MEDRANO DE OROPEZA ELIZABETH'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'LIN100' AND g."codigo" = 'Z2'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CLAURE MEDRANO DE OROPEZA ELIZABETH'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'LIN100' AND g."codigo" = 'Z5'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CLAURE MEDRANO DE OROPEZA ELIZABETH'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'LIN100' AND g."codigo" = 'Z6'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CABRERA TOLEDO LORENA BIBI'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'LIN100' AND g."codigo" = 'NW'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'LIN100' AND g."codigo" = 'MV'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'DAZA BRUNO PATRICIA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'LIN100' AND g."codigo" = 'NX'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'HIGUERAS HUANCA LUIS ENRIQUE'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'LIN101' AND g."codigo" = 'MV'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CLAURE MEDRANO DE OROPEZA ELIZABETH'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'LIN101' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SUAREZ UGARTECHE YAMILE'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'LIN101' AND g."codigo" = 'SZ'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'APAZA LEON ROSNAY'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'LIN101' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'DAZA BRUNO PATRICIA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'LIN101' AND g."codigo" = 'SE'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VARGAS YAPURA EDWIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF418' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PEINADO PEREIRA MIGUEL JESUS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELC105' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'RISSIOTTI VELASQUEZ EDGAR ZACARIAS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'RDS320' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MOLLO MAMANI ALBERTO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'SD'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GARZON CUELLAR ANGELICA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'SF'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VEIZAGA GONZALES JOSUE OBED'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'SI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'TAPIA FLORES LUIS PERCY'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'SN'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ZUNA VILLAGOMEZ RICARDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'SS'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CONTRERAS VILLEGAS JUAN CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'SZ'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'LOPEZ WINNIPEG MARIO MILTON'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'Z1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GARZON CUELLAR ANGELICA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'Z2'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CONTRERAS VILLEGAS JUAN CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'Z4'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MOLLO MAMANI ALBERTO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'Z5'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'LOPEZ WINNIPEG MARIO MILTON'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'Z6'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ALIAGA HOWARD SHARON KENNY'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'SY'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ZUNA VILLAGOMEZ RICARDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ZUNA VILLAGOMEZ RICARDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'Z3'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VARGAS YAPURA EDWIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF110' AND g."codigo" = 'R1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'FLORES GUZMAN VALENTIN VICTOR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ROB101' AND g."codigo" = 'W1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SANCHEZ HERVAS JOSE GABRIEL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT329' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SUAREZ CESPEDES MELBY'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT329' AND g."codigo" = 'SZ'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'DAVALOS SANCHEZ DE MANCILLA PILAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT419' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SANCHEZ HERVAS JOSE GABRIEL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT419' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'JUSTINIANO FLORES CARMEN LILIAN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELC008' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'LAMAS RODRIGUEZ MARCOS RODRIGO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'RDS429' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MIRANDA CARRASCO CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF319' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'RISSIOTTI VELASQUEZ EDGAR ZACARIAS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELC206' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PEREZ DELGADILLO SHIRLEY EULALIA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MET100' AND g."codigo" = 'W1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SCHMITTER SCHMITTER EIDY'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MET100' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SCHMITTER SCHMITTER EIDY'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MET100' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MORALES MARIN GUIDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MET100' AND g."codigo" = 'I1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CACERES ANTELO CINDY ELISA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MET100' AND g."codigo" = 'I2'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SCHMITTER SCHMITTER EIDY'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MET100' AND g."codigo" = 'I3'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MET100' AND g."codigo" = 'W2'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GIANELLA PEREDO LUIS ANTONIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT205' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GIANELLA PEREDO EDUARDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT205' AND g."codigo" = 'SD'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GIANELLA PEREDO LUIS ANTONIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT205' AND g."codigo" = 'SE'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'BURGOA MOLINA RAMIRO MERARDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT205' AND g."codigo" = 'MV'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MORENO SUAREZ ENRIQUE'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT205' AND g."codigo" = 'C1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ADM330' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CABELLO MERIDA JUAN RUBEN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ADM330' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ALVAREZ DE RODRIGUEZ MARTHA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ROB104' AND g."codigo" = 'W1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GUTIERREZ BRUNO KATIME ESTHER'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ECO449' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PEREZ FERREIRA UBALDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ECO449' AND g."codigo" = 'SI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GARRON CUELLAR GIOVANNA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT202' AND g."codigo" = 'MV'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CANO CESPEDES JORGE'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT202' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CASTRO MARISCAL JHONNY'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT202' AND g."codigo" = 'SD'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ANTEQUERA VIRHUEZ DIEGO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT202' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SANCHEZ RIOJA EDWIN ALEJANDRO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT202' AND g."codigo" = 'SI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'HAQUIM QUEVEDO JUAN ARIEL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT202' AND g."codigo" = 'R1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CANO CESPEDES JORGE'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT302' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'LOZA RODRIGUEZ JUAN CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT302' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GUTHRIE PACHECO MIGUEL ANGEL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'MAT302' AND g."codigo" = 'SI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ATILA LIJERON JHONNY DAVID'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELC003' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VALLET VALLET CORRADO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF221' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VALLET VALLET CORRADO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF221' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'FLOREZ GUZMAN VALENTIN VICTOR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF221' AND g."codigo" = 'SX'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VALLET VALLET CORRADO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF221' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'KAWAIDA VILLEGAS KENJI'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELC102' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MOLLO MAMANI ALBERTO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF120' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VARGAS YAPURA EDWIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF120' AND g."codigo" = 'SD'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'BALCAZAR VEIZAGA EVANS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF120' AND g."codigo" = 'SF'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MOLLO MAMANI ALBERTO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF120' AND g."codigo" = 'SI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'BALCAZAR VEIZAGA EVANS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF120' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MOLLO MAMANI ALBERTO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF120' AND g."codigo" = 'SG'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ACOSTA ORTEGA VICTOR HUGO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF120' AND g."codigo" = 'SH'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ACOSTA ORTEGA VICTOR HUGO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF120' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CONTRERAS VILLEGAS JUAN CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF210' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CONTRERAS VILLEGAS JUAN CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF210' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CONTRERAS VILLEGAS JUAN CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF210' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PEREZ DELGADILLO SHIRLEY EULALIA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF210' AND g."codigo" = 'SI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'LOPEZ NEGRETTY MARY DUNNIA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF210' AND g."codigo" = 'SD'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'BARROSO VIRUEZ GINO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF318' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ZABALA QUIROZ NOLBERTO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELC208' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GONZALES SANDOVAL JORGE ANTONIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF433' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VILLAGOMEZ MELGAR JOSE JUNIOR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF433' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'VILLAGOMEZ MELGAR JOSE JUNIOR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF225' AND g."codigo" = 'SI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MONRROY DIPP VICTOR FERNANDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF433' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GONZALES SANDOVAL JORGE ANTONIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF423' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GONZALES SANDOVAL JORGE ANTONIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF423' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PAZ MENDOZA ROBERTO CARLOS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF423' AND g."codigo" = 'R1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CABALLERO RUA MAURICIO CHRISTIAN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'RDS512' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'BALCAZAR VEIZAGA EVANS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'RDS519' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'LAZO QUISPE SEBASTIAN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELT354' AND g."codigo" = 'R1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SEVERICHE TOLEDO SAUL'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELT374' AND g."codigo" = 'SR'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SELAYA GARVIZU IVAN VLADISHLAV'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELT384' AND g."codigo" = 'SR'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ROSALES FUENTES JORGE MARCELO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELC203' AND g."codigo" = 'R1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CALDERON FLORES MODESTO FRANKLIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF442' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PEREZ FERREIRA UBALDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF442' AND g."codigo" = 'SI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GARZON CUELLAR ANGELICA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF342' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GARZON CUELLAR ANGELICA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF342' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GARZON CUELLAR ANGELICA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF412' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MARTINEZ CANEDO ROLANDO ANTONIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF412' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'BARROSO VIRUEZ GINO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF428' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'HINOJOSA SAAVEDRA JOSE SAID'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELT362' AND g."codigo" = 'R1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'BARROSO VIRUEZ GINO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF323' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'BARROSO VIRUEZ GINO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF323' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CALLE TERRAZAS EDWIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF123' AND g."codigo" = 'I1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF123' AND g."codigo" = 'I2'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SANCHEZ VELASCO ENRIQUE'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF413' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'CALLE TERRAZAS EDWIN'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF413' AND g."codigo" = 'SB'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ARANIBAR QUIROZ MARTHA MONICA'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF432' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF432' AND g."codigo" = 'SI'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'GONZALES SANDOVAL JORGE ANTONIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'RDS421' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MARTINEZ CANEDO ROLANDO ANTONIO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF511' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PAREDES MOJYANO ADOLFO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF511' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'POR DESIGNAR'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF511' AND g."codigo" = 'SS'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'MARQUEZ PARADA GERMAN FERNANDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ROB202' AND g."codigo" = 'W1'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'BALCAZAR VEIZAGA EVANS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF513' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'BALCAZAR VEIZAGA EVANS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'INF513' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'ROSALES FUENTES JORGE MARCELO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELC204' AND g."codigo" = 'SR'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'SALVATIERRA MERCADO ROLANDO'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELT241' AND g."codigo" = 'SC'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;
INSERT INTO "public"."Grupo_periodo" ("grupo_id", "periodo_id", "docente")
SELECT g."id", p."id", 'PEINADO PEREIRA MIGUEL JESUS'
FROM "public"."Grupo" g
JOIN "public"."Materia" m ON g."materia_id" = m."id"
JOIN "public"."Periodo" p ON p."gestion" = 2026 AND p."semestre" = 2
WHERE m."sigla" = 'ELC103' AND g."codigo" = 'SA'
LIMIT 1
ON CONFLICT ("grupo_id", "periodo_id") DO NOTHING;

-- 6b. Horarios Fijos de Laboratorios (mañana llena 07:00-12:15 en horas académicas de 45m, libre 12:15-16:00 para reservas)
WITH slots(dia_semana, hi, hf) AS (
  VALUES
    (1, TIME '07:00:00', TIME '08:30:00'),
    (1, TIME '08:30:00', TIME '10:00:00'),
    (1, TIME '10:00:00', TIME '11:30:00'),
    (1, TIME '11:30:00', TIME '12:15:00'),
    (1, TIME '19:00:00', TIME '21:15:00'),
    (2, TIME '07:00:00', TIME '08:30:00'),
    (2, TIME '08:30:00', TIME '10:00:00'),
    (2, TIME '10:00:00', TIME '11:30:00'),
    (2, TIME '11:30:00', TIME '12:15:00'),
    (2, TIME '16:00:00', TIME '18:15:00'),
    (3, TIME '07:00:00', TIME '08:30:00'),
    (3, TIME '08:30:00', TIME '10:00:00'),
    (3, TIME '10:00:00', TIME '11:30:00'),
    (3, TIME '11:30:00', TIME '12:15:00'),
    (3, TIME '19:00:00', TIME '21:15:00'),
    (4, TIME '07:00:00', TIME '08:30:00'),
    (4, TIME '08:30:00', TIME '10:00:00'),
    (4, TIME '10:00:00', TIME '11:30:00'),
    (4, TIME '11:30:00', TIME '12:15:00'),
    (4, TIME '16:00:00', TIME '18:15:00'),
    (5, TIME '07:00:00', TIME '08:30:00'),
    (5, TIME '08:30:00', TIME '10:00:00'),
    (5, TIME '10:00:00', TIME '11:30:00'),
    (5, TIME '11:30:00', TIME '12:15:00'),
    (5, TIME '19:00:00', TIME '21:15:00')
),
grupos_num AS (
  SELECT gp."id" AS gp_id, ROW_NUMBER() OVER (ORDER BY gp."id") AS rn, COUNT(*) OVER () AS total
  FROM "public"."Grupo_periodo" gp
),
combinaciones AS (
  SELECT
    l."id" AS lab_id,
    s.dia_semana,
    s.hi,
    s.hf,
    ROW_NUMBER() OVER (ORDER BY l."id", s.dia_semana, s.hi) AS slot_rn
  FROM "public"."Laboratorio" l
  CROSS JOIN slots s
  WHERE l."estado" = TRUE
)
INSERT INTO "public"."horario_laboratorio" ("dia_semana", "hora_inicio", "hora_fin", "grupo_periodo_id", "laboratorio_id")
SELECT c.dia_semana, c.hi, c.hf, g.gp_id, c.lab_id
FROM combinaciones c
JOIN grupos_num g ON ((c.slot_rn - 1) % g.total) + 1 = g.rn
WHERE NOT EXISTS (
  SELECT 1 FROM "public"."horario_laboratorio" hl
  WHERE hl."laboratorio_id" = c.lab_id
    AND hl."dia_semana" = c.dia_semana
    AND tsrange(('2000-01-01'::date + hl."hora_inicio"), ('2000-01-01'::date + hl."hora_fin"))
        && tsrange(('2000-01-01'::date + c.hi), ('2000-01-01'::date + c.hf))
);

-- 7. Sincronizar secuencias IDENTITY
SELECT setval(pg_get_serial_sequence('"public"."horario_laboratorio"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."horario_laboratorio"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Carrera"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Carrera"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Materia"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Materia"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Grupo"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Grupo"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Periodo"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Periodo"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Grupo_periodo"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Grupo_periodo"), 1));
SELECT setval(pg_get_serial_sequence('"public"."Laboratorio"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."Laboratorio"), 1));
SELECT setval(pg_get_serial_sequence('"public"."horario_auxiliares"', 'id'), COALESCE((SELECT MAX("id") FROM "public"."horario_auxiliares"), 1));

COMMIT;
