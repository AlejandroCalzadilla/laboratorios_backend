<div id="view-usuarios" class="view-section" data-roles="Decano,Director,Encargado">
    <div class="modulo modulo-usuarios">
        <header class="modulo-header">
            <h2>Usuarios</h2>
            <span class="badge-acceso" data-modulo="usuarios"></span>
        </header>
        <p class="modulo-desc">Gestión de usuarios del sistema.</p>

        {{-- Buscador y filtros --}}
        <div class="usr-toolbar">
            <input type="search" id="usr-buscar" class="usr-input usr-buscar"
                   placeholder="Buscar por nombre, CI, teléfono, registro o correo" autocomplete="off">
            <select id="usr-filtro-rol" class="usr-input">
                <option value="">Todos los roles</option>
            </select>
            <select id="usr-filtro-estado" class="usr-input">
                <option value="">Todos los estados</option>
                <option value="1">Activos</option>
                <option value="0">Inactivos</option>
            </select>
            <button type="button" class="usr-btn usr-btn-primario" id="usr-nuevo">+ Crear usuario</button>
        </div>
        <p id="usr-contador" class="usr-contador"></p>

        {{-- Listado --}}
        <div id="usr-lista" class="usr-lista"></div>
        <div id="usr-vacio" class="modulo-vacio" hidden>No se encontraron usuarios con esos criterios.</div>

        {{-- Modal: detalles (se rellena desde JS con el mismo diseño del Perfil) --}}
        <dialog id="usr-dlg-detalle" class="usr-dialog usr-dialog-xl">
            <div class="usr-dlg-head">
                <h3>Detalles del usuario</h3>
                <button type="button" class="usr-x" data-cerrar aria-label="Cerrar">&times;</button>
            </div>
            <div id="usr-detalle-body" class="usr-dlg-body"></div>
        </dialog>

        {{-- Modal: modificar --}}
        <dialog id="usr-dlg-editar" class="usr-dialog usr-dialog-xl" data-modo="editar">
            <form id="usr-form-editar" novalidate>
                <div class="usr-dlg-head">
                    <h3 id="usr-form-titulo">Modificar usuario</h3>
                    <button type="button" class="usr-x" data-cerrar aria-label="Cerrar">&times;</button>
                </div>

                <div class="usr-dlg-body">
                    <div class="usr-perfil">
                        <aside class="usr-panel usr-aside">
                            <div id="usr-ed-avatar"></div>
                            <div class="usr-foto-acciones">
                                <input type="file" id="usr-ed-file" accept="image/png,image/jpeg,image/webp" hidden>
                                <button type="button" class="usr-btn" id="usr-ed-cambiar">Subir foto</button>
                                <button type="button" class="usr-link usr-link-suave" id="usr-ed-quitar" hidden>Quitar foto</button>
                            </div>
                            <p class="usr-aside-nombre" id="usr-ed-nombre"></p>
                            <p class="usr-email" id="usr-ed-email"></p>
                            <div class="usr-chips usr-chips-centro" id="usr-ed-chips"></div>
                        </aside>

                        <div class="usr-stack">
                            <section class="usr-panel">
                                <h4>Datos personales</h4>
                                <div class="usr-grid">
                                    <label>Nombres<input class="usr-input" name="nombres" required maxlength="64"></label>
                                    <label>Apellido paterno<input class="usr-input" name="apellido_p" required maxlength="30"></label>
                                    <label>Apellido materno<input class="usr-input" name="apellido_m" required maxlength="30"></label>
                                    <label>Género
                                        <select class="usr-input" name="genero">
                                            <option value="M">Masculino</option>
                                            <option value="F">Femenino</option>
                                        </select>
                                    </label>
                                    <label id="usr-fecha-wrap">Fecha de nacimiento<input class="usr-input" name="fecha_nacimiento" type="date"></label>
                                    <label>Teléfono<input class="usr-input" name="telefono" type="number" required></label>
                                    <label>Correo electrónico<input class="usr-input" name="email" type="email" required maxlength="100"></label>
                                </div>
                            </section>

                            <section class="usr-panel">
                                <h4>Información institucional</h4>
                                <div class="usr-grid">
                                    <label>Carnet de identidad<input class="usr-input" name="ci" type="number" required></label>
                                    <label>Registro institucional<input class="usr-input" name="registro_institucional" type="number" required></label>
                                    <label class="usr-solo-editar">Estado de la cuenta
                                        <select class="usr-input" name="estado">
                                            <option value="1">Activa</option>
                                            <option value="0">Inactiva</option>
                                        </select>
                                    </label>
                                    <label>Nueva contraseña
                                        <input class="usr-input" name="password" type="password" minlength="3" placeholder="Vacío = no cambiar" autocomplete="new-password">
                                    </label>
                                </div>
                                <fieldset class="usr-roles">
                                    <legend>Roles</legend>
                                    <div id="usr-roles-edit"></div>
                                    <small>Marca los roles del usuario y elige cuál es el principal.</small>
                                </fieldset>
                                <fieldset class="usr-roles">
                                    <legend>Carreras</legend>
                                    <div id="usr-carreras-edit" class="usr-checks"></div>
                                </fieldset>
                            </section>

                            <section class="usr-panel">
                                <div class="usr-panel-head">
                                    <h4>Horarios</h4>
                                    <button type="button" class="usr-link" id="usr-add-horario">+ Agregar horario</button>
                                </div>
                                <div id="usr-horarios-edit" class="usr-horarios"></div>
                                <p class="usr-nada" id="usr-hor-vacio" hidden>Este usuario no tiene horarios. Agrega uno con el botón de arriba.</p>
                            </section>

                            <ul id="usr-form-errores" class="usr-errores" hidden></ul>
                        </div>
                    </div>
                </div>

                <div class="usr-dlg-foot">
                    <button type="button" class="usr-btn" data-cerrar>Cancelar</button>
                    <button type="submit" class="usr-btn usr-btn-primario" id="usr-guardar">Guardar cambios</button>
                </div>
            </form>
        </dialog>

        {{-- Modal: eliminar --}}
        <dialog id="usr-dlg-eliminar" class="usr-dialog">
            <div class="usr-dlg-head">
                <h3>Eliminar usuario</h3>
                <button type="button" class="usr-x" data-cerrar aria-label="Cerrar">&times;</button>
            </div>
            <div class="usr-dlg-body">
                <p id="usr-eliminar-texto"></p>
            </div>
            <div class="usr-dlg-foot">
                <button type="button" class="usr-btn" data-cerrar>Cancelar</button>
                <button type="button" class="usr-btn usr-btn-peligro" id="usr-confirmar-eliminar">Eliminar</button>
            </div>
        </dialog>

        <div id="usr-toast" class="usr-toast" role="status" hidden></div>
    </div>
</div>

{{-- La lógica de Usuarios vive en js/services/authService.js, que ya carga el dashboard --}}