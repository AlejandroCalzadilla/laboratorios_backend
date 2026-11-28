-- =============================================================================
-- SEEDER FICCT 2-2026: MAESTRO DE OFERTA Y AUXILIARES DE LABORATORIO
-- Generado desde FICCT_Maestro_de_oferta_2-2026 actualizado.pdf y Auxiliares FICCT 2026 (1).pdf
-- =============================================================================

BEGIN;

-- 1. Asegurar Carrera y Periodo 2-2026
INSERT INTO "public"."Carrera" ("codigo", "nombre", "sigla") VALUES
('187-4', 'Ingeniería en Sistemas', 'SIS')
ON CONFLICT ("codigo") DO NOTHING;

INSERT INTO "public"."Periodo" ("gestion", "semestre", "fecha_apertura", "fecha_finalizacion", "activo") VALUES
(2026, 2, '2026-08-01', '2026-12-31', TRUE)
ON CONFLICT ("gestion", "semestre") DO NOTHING;

-- 2. Usuarios Auxiliares de Laboratorio (24 auxiliares FICCT cubriendo turnos de 4h L-V en LAB-41..46 y LAB-123; contraseña: Password123*)
INSERT INTO "public"."Usuario" ("ci", "codigo", "nombre_usuario", "nombres", "apellidos", "email", "password", "is_auxiliar", "is_estudiante", "activo") VALUES
('9000001', '2200001', 'gabriel.mariscal', 'Gabriel', 'Mariscal Montenegro', 'gabriel.mariscal@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000002', '2200002', 'eliezer.chavez', 'Eliezer', 'Chavez Salas', 'eliezer.chavez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000003', '2200003', 'gonzalo.tarqui', 'Gonzalo', 'Tarqui Ignacio', 'gonzalo.tarqui@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000004', '2200004', 'juliano.eguez', 'Juliano Rodrigo', 'Eguez Montero', 'juliano.eguez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000005', '2200005', 'luis.fernandez', 'Luis Miguel', 'Fernandez Beltran', 'luis.fernandez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000006', '2200006', 'jose.fernandez', 'José Carlo', 'Fernandez Rodas', 'jose.fernandez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000007', '2200007', 'gabriel.lopez', 'Gabriel Andrés', 'López Franco', 'gabriel.lopez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000008', '2200008', 'alicia.rivas', 'Alicia', 'Rivas Romana', 'alicia.rivas@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000009', '2200009', 'nicolas.verduguez', 'Nicolas', 'Verduguez Teran', 'nicolas.verduguez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000010', '2200010', 'raul.farrel', 'Raul', 'Farrel Vaca', 'raul.farrel@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000011', '2200011', 'cesar.caballero', 'Cesar Alejandro', 'Caballero Caballero', 'cesar.caballero@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000012', '2200012', 'camila.galviz', 'Camila Adriana', 'Galviz Aramayo', 'camila.galviz@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000013', '2200013', 'freddy.padilla', 'Freddy Andre', 'Padilla Nina', 'freddy.padilla@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000014', '2200014', 'carlos.rivero', 'Carlos', 'Rivero Ardaya', 'carlos.rivero@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000015', '2200015', 'diego.yebara', 'Diego Rodrigo', 'Yebara Velazquez', 'diego.yebara@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000016', '2200016', 'jorge.rojas', 'Jorge Leonel', 'Rojas Farell', 'jorge.rojas@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000017', '2200017', 'gilmer.torrico', 'Gilmer Luis', 'Torrico Maquera', 'gilmer.torrico@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000018', '2200018', 'nataly.martinez', 'Nataly Vanessa', 'Martinez Martinez', 'nataly.martinez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000019', '2200019', 'arnulfo.velasquez', 'Arnulfo', 'Velasquez Paz', 'arnulfo.velasquez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000020', '2200020', 'mauro.gutierrez', 'Mauro Boris', 'Gutierrez Primintela', 'mauro.gutierrez@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000021', '2200021', 'benjamin.condori', 'Benjamin', 'Condori Vasquez', 'benjamin.condori@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000022', '2200022', 'carlos.barrios', 'Carlos Leonel', 'Barrios Mayorga', 'carlos.barrios@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000023', '2200023', 'jairo.sanabria', 'Jairo', 'Sanabria Ortega', 'jairo.sanabria@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE),
('9000024', '2200024', 'edmundo.zenteno', 'Edmundo Junior', 'Zenteno Rojas', 'edmundo.zenteno@uagrm.edu.bo', '$2y$12$nlJuAcAdHYekrMOQLJmfle2gXUPssXZfseHON9AaLxwbaSe/1spwW', TRUE, TRUE, TRUE)
ON CONFLICT ("ci") DO NOTHING;

-- 2b. Asegurar Laboratorios FICCT (LAB-41 al LAB-46 y LAB-123)
INSERT INTO "public"."Laboratorio" ("codigo", "nombre", "capacidad", "estado", "edificio", "piso") VALUES
('LAB-41', 'Laboratorio 41 - Desarrollo Web y BD', 40, TRUE, 'Módulo 236 (FICCT)', 4),
('LAB-42', 'Laboratorio 42 - Redes y Telecomunicaciones', 35, TRUE, 'Módulo 236 (FICCT)', 4),
('LAB-43', 'Laboratorio 43 - Computación Científica', 30, TRUE, 'Módulo 236 (FICCT)', 4),
('LAB-44', 'Laboratorio 44 - Ingeniería de Software', 35, TRUE, 'Módulo 236 (FICCT)', 4),
('LAB-45', 'Laboratorio 45 - Sistemas Operativos y Linux', 35, TRUE, 'Módulo 236 (FICCT)', 4),
('LAB-46', 'Laboratorio 46 - Inteligencia Artificial y Robótica', 30, TRUE, 'Módulo 236 (FICCT)', 4),
('LAB-123', 'Laboratorio 123 - Sala de Cómputo General', 45, TRUE, 'Módulo 236 (FICCT)', 1)
ON CONFLICT ("codigo") DO NOTHING;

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
