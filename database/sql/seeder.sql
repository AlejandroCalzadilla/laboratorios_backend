-- ==============================================================================
-- SEEDER COMPLETO: SISTEMA DE GESTIÓN DE LABORATORIOS (PostgreSQL)
-- Compatible con schema_laboratorios.sql (BD: labs)
-- Contraseña de todos los usuarios de prueba: 12345678
-- ==============================================================================

BEGIN;

-- 1. USUARIOS (Decano, Director, Encargado, Docentes, Auxiliares, Estudiante)
INSERT INTO "public"."Usuario" (
    "ci", "codigo", "nombre_usuario", "nombres", "apellidos", "genero",
    "fecha_nacimiento", "telefono", "email", "password",
    "is_decano", "is_director", "is_encargado", "is_docente", "is_auxiliar", "is_estudiante", "activo"
) VALUES
('1000001', 'DEC-001', 'cmontano', 'Carlos', 'Montaño Pérez', 'M', '1972-04-12', '70000001', 'decano@uagrm.edu.bo', '$2y$12$KX8.tnDnGQSu9KD7x0/vJuJbwn.U5dky7Rp/jZ0h1tDdOhvmt00Sa', TRUE, FALSE, FALSE, TRUE, FALSE, FALSE, TRUE),
('1000002', 'DIR-001', 'pgutierrez', 'Patricia', 'Gutiérrez Rojas', 'F', '1978-08-20', '70000002', 'director@uagrm.edu.bo', '$2y$12$KX8.tnDnGQSu9KD7x0/vJuJbwn.U5dky7Rp/jZ0h1tDdOhvmt00Sa', FALSE, TRUE, FALSE, TRUE, FALSE, FALSE, TRUE),
('1000003', 'ENC-001', 'rfernandez', 'Roberto', 'Fernández Suárez', 'M', '1986-11-05', '70000003', 'encargado@uagrm.edu.bo', '$2y$12$KX8.tnDnGQSu9KD7x0/vJuJbwn.U5dky7Rp/jZ0h1tDdOhvmt00Sa', FALSE, FALSE, TRUE, FALSE, FALSE, FALSE, TRUE),
('1000004', 'DOC-001', 'jvallejos', 'Julio', 'Vallejos Morales', 'M', '1979-06-30', '70000004', 'docente@uagrm.edu.bo', '$2y$12$KX8.tnDnGQSu9KD7x0/vJuJbwn.U5dky7Rp/jZ0h1tDdOhvmt00Sa', FALSE, FALSE, FALSE, TRUE, FALSE, FALSE, TRUE),
('1000005', 'AUX-001', 'jperez', 'Juan', 'Pérez Mendoza', 'M', '2001-02-14', '70000005', 'auxiliar1@uagrm.edu.bo', '$2y$12$KX8.tnDnGQSu9KD7x0/vJuJbwn.U5dky7Rp/jZ0h1tDdOhvmt00Sa', FALSE, FALSE, FALSE, FALSE, TRUE, TRUE, TRUE),
('1000006', 'AUX-002', 'msoliz', 'Mariana', 'Soliz Vaca', 'F', '2002-05-19', '70000006', 'auxiliar2@uagrm.edu.bo', '$2y$12$KX8.tnDnGQSu9KD7x0/vJuJbwn.U5dky7Rp/jZ0h1tDdOhvmt00Sa', FALSE, FALSE, FALSE, FALSE, TRUE, TRUE, TRUE),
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

-- 9. CONVOCATORIAS DE AUXILIARES (PUNTO 1 DEL INGENIERO)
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
    'Oficina de Encargado de Laboratorios - Módulo 236 Piso 4 (08:30 a 16:30)', 'VIGENTE', 1, '1000002'),
(2, 'Convocatoria Auxiliares de Cátedra - Redes y Telecomunicaciones',
    'Convocatoria complementaria para apoyo en prácticas de enrutamiento, switching y servidores Linux en el Laboratorio 42.',
    '• Materia RDS310 (Redes I) aprobada con nota >= 70.
• Disponibilidad mínima de 12 horas semanales.
• Presentar currículum documentado y carta de postulación dirigida al Director de Carrera.',
    '2026-11-22', '2026-11-26', '2026-12-20', '2026-12-22',
    'Secretaría de Carrera Redes y Telecomunicaciones - Piso 2', 'VIGENTE', 1, '1000002');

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

COMMIT;
