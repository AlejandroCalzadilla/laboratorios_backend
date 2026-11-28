<div id="view-inicio" class="view-section active" data-roles="Decano,Director,Encargado,Auxiliar">
    <div class="modulo modulo-inicio">

        <!-- 1. BIENVENIDA -->
        <header class="inicio-bienvenida">
            <h2>¡Hola, <span id="user-nombre-inicio"></span>!</h2>
            <p>Has ingresado con el rol de <b id="user-rol-inicio"></b>. Este es el resumen de hoy en los laboratorios.</p>
        </header>

        <p class="inicio-aviso-ejemplo">Los datos de esta pantalla son un ejemplo; luego se llenarán con información real.</p>

        <!-- 2. RESUMEN EN NÚMEROS -->
        <section class="inicio-resumen">
            <div class="resumen-card">
                <span class="resumen-numero">8</span>
                <span class="resumen-texto">Reservas de hoy</span>
            </div>
            <div class="resumen-card">
                <span class="resumen-numero">3</span>
                <span class="resumen-texto">Laboratorios libres ahora</span>
            </div>
            <div class="resumen-card resumen-alerta">
                <span class="resumen-numero">2</span>
                <span class="resumen-texto">Incidencias abiertas</span>
            </div>
            <div class="resumen-card">
                <span class="resumen-numero">1</span>
                <span class="resumen-texto">Permutas pendientes</span>
            </div>
        </section>

        <!-- 3. ACCESOS RÁPIDOS (solo los módulos del rol) -->
        <section class="inicio-bloque">
            <h3>Accesos rápidos</h3>
            <div class="inicio-accesos">
                <a href="#usuarios"   class="acceso-rapido" data-view="usuarios"   data-roles="Decano,Director,Encargado"><b>Usuarios</b><small>Altas, bajas y edición</small></a>
                <a href="#semestre"   class="acceso-rapido" data-view="semestre"   data-roles="Decano,Director"><b>Semestre</b><small>Fechas y reglas del semestre</small></a>
                <a href="#horarios"   class="acceso-rapido" data-view="horarios"   data-roles="Decano,Director,Encargado,Auxiliar"><b>Horarios</b><small>Carga horaria y disponibilidad</small></a>
                <a href="#reservas"   class="acceso-rapido" data-view="reservas"   data-roles="Decano,Director,Encargado,Auxiliar"><b>Reservas</b><small>Solicitudes y conflictos</small></a>
                <a href="#permutas"   class="acceso-rapido" data-view="permutas"   data-roles="Decano,Director,Encargado,Auxiliar"><b>Permutas</b><small>Cambios de turno y chat</small></a>
                <a href="#inventario" class="acceso-rapido" data-view="inventario" data-roles="Decano,Director,Encargado,Auxiliar"><b>Inventario</b><small>Equipos e incidencias</small></a>
                <a href="#reportes"   class="acceso-rapido" data-view="reportes"   data-roles="Decano,Director,Encargado"><b>Reportes</b><small>Estadísticas de uso</small></a>
                <a href="#perfil"     class="acceso-rapido" data-view="perfil"     data-roles="Decano,Director,Encargado,Auxiliar"><b>Perfil</b><small>Tus datos de cuenta</small></a>
            </div>
        </section>

        <div class="inicio-columnas">
            <!-- 4. AGENDA DE HOY -->
            <section class="inicio-bloque">
                <h3>Agenda de hoy</h3>
                <table class="inicio-tabla">
                    <thead>
                        <tr><th>Hora</th><th>Laboratorio</th><th>Materia</th><th>Estado</th></tr>
                    </thead>
                    <tbody>
                        <tr><td>08:00 - 09:30</td><td>Lab. 1</td><td>Programación I</td><td><span class="estado estado-ok">Confirmada</span></td></tr>
                        <tr><td>09:45 - 11:15</td><td>Lab. 3</td><td>Base de Datos II</td><td><span class="estado estado-ok">Confirmada</span></td></tr>
                        <tr><td>11:30 - 13:00</td><td>Lab. 2</td><td>Redes</td><td><span class="estado estado-pendiente">Pendiente</span></td></tr>
                        <tr><td>14:30 - 16:00</td><td>Lab. 1</td><td>Sistemas Operativos</td><td><span class="estado estado-conflicto">Conflicto</span></td></tr>
                    </tbody>
                </table>
            </section>

            <!-- 5. AVISOS RECIENTES -->
            <section class="inicio-bloque">
                <h3>Avisos recientes</h3>
                <ul class="inicio-avisos">
                    <li><b>Incidencia:</b> Lab. 2, el equipo 14 no enciende.<small>Hace 1 hora</small></li>
                    <li><b>Permuta:</b> solicitud de cambio de turno del martes.<small>Hace 3 horas</small></li>
                    <li><b>Objeto encontrado:</b> pendrive negro en Lab. 3.<small>Ayer</small></li>
                </ul>
            </section>
        </div>

    </div>
</div>