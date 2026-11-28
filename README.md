# LabFICCT — Backend API (Laravel + PostgreSQL)

API RESTful para la gestión integral de laboratorios académicos de la FICCT (UAGRM): disponibilidad horaria en tiempo real, reservas automáticas con jerarquía de prioridades y control FIFO, gestión de auxiliares, permutas, inventario, incidencias, objetos perdidos, asistencia por QR, convocatorias y bitácora de auditoría.

## Stack Tecnológico

- **Framework:** Laravel 12 (PHP 8.2+)
- **Base de datos:** PostgreSQL 16 (con extensión `btree_gist` para exclusión de solapamientos)
- **Pruebas:** PHPUnit 11 (Unit y Feature con `DatabaseTransactions` sobre PostgreSQL)

## Requisitos Previos

- PHP >= 8.2 (`pdo_pgsql`, `pgsql`, `mbstring`, `openssl`, `xml`)
- Composer
- PostgreSQL 16 en ejecución

## Instalación y Configuración

1. Instalar dependencias PHP:
   ```bash
   composer install
   ```

2. Configurar variables de entorno:
   ```bash
   cp .env.example .env
   php artisan key:generate
   ```
   Asegurar la configuración de PostgreSQL en `.env`:
   ```env
   DB_CONNECTION=pgsql
   DB_HOST=127.0.0.1
   DB_PORT=5432
   DB_DATABASE=labs
   DB_USERNAME=postgres
   DB_PASSWORD=tu_password
   ```

3. Crear esquema y sembrar la base de datos (`labs`) con los scripts incluidos en `database/sql/`:
   ```bash
   psql -h 127.0.0.1 -U postgres -d labs -v ON_ERROR_STOP=1 \
     -f database/sql/script.sql \
     -f database/sql/seeder.sql \
     -f database/sql/seeds_ficct_2_2026.sql
   ```

4. Iniciar servidor de desarrollo:
   ```bash
   php artisan serve --port=8000
   ```

## Reglas de Negocio Principales

- **Identificador de usuario:** `"Usuario"."ci"` (Cédula de Identidad) como clave primaria.
- **Prioridades en reservas:**
  - `4` — Decano
  - `3` — Director / Encargado
  - `2` — Docente
  - `1` — Auxiliar
  - `0` — Estudiante (solo consulta disponibilidad y convocatorias; bloqueado para reservar con `403`).
- **Aprobación automática y excepciones:**
  - Horario libre sin clases fijas ni reservas previas: aprobación automática (`201`, estado `APROBADA`), notificación al Encargado y resolución dinámica del auxiliar de turno (considerando permutas aceptadas).
  - Conflicto con clase fija o reserva de igual/mayor prioridad (respetando orden FIFO): rechazo (`409`) indicando causa exacta y docente/solicitante responsable.
  - Solicitud de mayor prioridad sobre una reserva existente: registro como excepción (`202`, estado `EN_CONFLICTO`) con notificaciones a los afectados y al Encargado para su resolución (`/api/reservas/{id}/resolver-excepcion`).

## Usuarios de Prueba

| Rol | CI | Correo | Contraseña |
| :--- | :--- | :--- | :--- |
| Decano | `1000001` | `decano@uagrm.edu.bo` | `12345678` |
| Director | `1000002` | `director@uagrm.edu.bo` | `12345678` |
| Encargado | `1000003` | `encargado@uagrm.edu.bo` | `12345678` |
| Docente | `1000004` | `docente@uagrm.edu.bo` | `12345678` |
| Auxiliar 1 | `1000005` | `auxiliar1@uagrm.edu.bo` | `12345678` |
| Auxiliar 2 | `1000006` | `auxiliar2@uagrm.edu.bo` | `12345678` |
| Estudiante | `1000007` | `estudiante@uagrm.edu.bo` | `12345678` |
| Auxiliares FICCT | `9000001`–`9000024` | `gabriel.mariscal@uagrm.edu.bo` (etc.) | `Password123*` |

## Pruebas Automatizadas

Las pruebas unitarias y de integración están ubicadas en `tests/Unit/` y `tests/Feature/`:

```bash
php artisan test
```
