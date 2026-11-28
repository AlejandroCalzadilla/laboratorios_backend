const AuthService = {
    // Helper interno: cabeceras con el token CSRF
    _headers: function() {
        const csrfToken = document.querySelector('meta[name="csrf-token"]').content;
        return { 'X-CSRF-TOKEN': csrfToken };
    },

    // Helper interno: extrae el usuario de la respuesta del backend
    _extraerUsuario: function(response) {
        return response.data.data ? response.data.data.usuario : response.data.usuario;
    },

    login: async function(email, password) {
        // IMPORTANTE: Verifica que esta ruta coincida con tu archivo web.php o api.php
        return axios.post('/login', {
            email: email,
            password: password
        }, {
            headers: this._headers()
        }).then(response => {
            localStorage.setItem('labficct_usuario', JSON.stringify(this._extraerUsuario(response)));
            return response;
        });
    },

    cambiarContrasena: async function(email, nuevaContrasena) {
        // La ruta está en web.php (sin /api)
        return axios.post('/cambiar-contrasena', {
            email: email,
            nueva_contrasena: nuevaContrasena
        }, {
            headers: this._headers()
        });
    },

    // Actualiza el perfil del usuario logueado (refresca el localStorage)
    modificar: async function(id, datos) {
        return axios.put(`/api/usuarios/${id}`, datos, {
            headers: this._headers()
        }).then(response => {
            localStorage.setItem('labficct_usuario', JSON.stringify(this._extraerUsuario(response)));
            return response;
        });
    },

    // ===== Gestión de usuarios =====

    // GET /api/usuarios -> devuelve el arreglo de usuarios
    listarUsuarios: async function() {
        return axios.get('/api/usuarios', {
            headers: this._headers()
        }).then(response => {
            const data = response.data.data ?? response.data;
            return data.usuarios || [];
        });
    },

    // POST /api/usuarios -> crea un usuario nuevo
    crearUsuario: async function(datos) {
        return axios.post('/api/usuarios', datos, {
            headers: this._headers()
        });
    },

    // PUT /api/usuarios/{id} -> modifica a cualquier usuario.
    // Solo toca el localStorage si el usuario editado es el de la sesión actual.
    modificarUsuario: async function(id, datos) {
        return axios.put(`/api/usuarios/${id}`, datos, {
            headers: this._headers()
        }).then(response => {
            const actualizado = this._extraerUsuario(response);
            const sesion = JSON.parse(localStorage.getItem('labficct_usuario') || 'null');
            if (sesion && sesion.id === actualizado.id) {
                localStorage.setItem('labficct_usuario', JSON.stringify(actualizado));
            }
            return response;
        });
    },

    // DELETE /api/usuarios/{id}
    eliminarUsuario: async function(id) {
        return axios.delete(`/api/usuarios/${id}`, {
            headers: this._headers()
        });
    },

    // GET /api/carreras -> [{ sigla, nombre }]
    listarCarreras: async function() {
        return axios.get('/api/carreras', {
            headers: this._headers()
        }).then(response => {
            const data = response.data.data ?? response.data;
            return data.carreras || (Array.isArray(data) ? data : []);
        });
    },

    // Petición al backend para matar la sesión de Laravel
    logoutServidor: async function(csrfToken) {
        // IMPORTANTE: Verifica si tu ruta es /logout o /api/cerrar-sesion
        return axios.post('/logout', {}, {
            headers: { 'X-CSRF-TOKEN': csrfToken }
        });
    },

    // Limpieza de datos en el frontend
    logoutLocal: function() {
        localStorage.removeItem('labficct_usuario');
    }
};


/* =====================================================================
   Módulo: Usuarios (listar, buscar, ver detalles, modificar, eliminar)
   Se activa solo si la página contiene #view-usuarios.
   ===================================================================== */
function initModuloUsuarios() {
    'use strict';

    const root = document.getElementById('view-usuarios');
    if (!root || root.dataset.usrListo === '1') return;
    root.dataset.usrListo = '1';

    // Roles disponibles en el sistema (ajusta según tu tabla `rol`)
    const ROLES_SISTEMA = ['Decano', 'Director', 'Encargado', 'Auxiliar', 'Docente', 'Universitario'];

    // Roles que puede asignar cada rol de sesión:
    //   Decano    -> todos
    //   Director  -> todos menos Decano
    //   Encargado -> solo Auxiliar
    //   Auxiliar  -> ninguno (el botón "Crear usuario" no aparece)
    // Roles que puede asignar (y VER) cada rol de sesión:
    const ASIGNABLES = {
        Decano: [...ROLES_SISTEMA],
        Director: ROLES_SISTEMA.filter((r) => r !== 'Decano'),
        Encargado: ['Auxiliar', 'Universitario'], // <-- Agregado Universitario
        Auxiliar: [],
    };

    // Rol de la sesión: mismo criterio que el dashboard (rol principal guardado en localStorage)
    function rolSesion() {
        try {
            const roles = JSON.parse(localStorage.getItem('labficct_usuario'))?.roles || [];
            const principal = roles.find((r) => r.es_principal) || roles[0];
            if (principal && Object.hasOwn(ASIGNABLES, principal.nombre)) return principal.nombre;
            // Si el principal no es de gestión, se usa el primer rol que sí figure en la tabla
            return roles.map((r) => r.nombre).find((n) => Object.hasOwn(ASIGNABLES, n)) || null;
        } catch { return null; }
    }

    function rolesAsignables() {
        return ASIGNABLES[rolSesion()] || [];
    }

    const $ = (sel) => root.querySelector(sel);

    let usuarios = [];
    let seleccionado = null;
    const filtros = { q: '', rol: '', estado: '' };
    let modo = 'editar';   // 'crear' | 'editar'
    let carreras = [];     // [{ sigla, nombre }]
    let fotoNueva;      // undefined = sin cambios | null = quitar | string = base64 nueva
    let fotoActual = null;

    const el = {
        buscar: $('#usr-buscar'),
        filtroRol: $('#usr-filtro-rol'),
        filtroEstado: $('#usr-filtro-estado'),
        contador: $('#usr-contador'),
        lista: $('#usr-lista'),
        vacio: $('#usr-vacio'),
        dlgDetalle: $('#usr-dlg-detalle'),
        detalleBody: $('#usr-detalle-body'),
        dlgEditar: $('#usr-dlg-editar'),
        form: $('#usr-form-editar'),
        rolesEdit: $('#usr-roles-edit'),
        errores: $('#usr-form-errores'),
        guardar: $('#usr-guardar'),
        edAvatar: $('#usr-ed-avatar'),
        edNombre: $('#usr-ed-nombre'),
        edEmail: $('#usr-ed-email'),
        edChips: $('#usr-ed-chips'),
        edFile: $('#usr-ed-file'),
        edCambiar: $('#usr-ed-cambiar'),
        edQuitar: $('#usr-ed-quitar'),
        horariosEdit: $('#usr-horarios-edit'),
        horVacio: $('#usr-hor-vacio'),
        nuevo: $('#usr-nuevo'),
        titulo: $('#usr-form-titulo'),
        fechaWrap: $('#usr-fecha-wrap'),
        carrerasEdit: $('#usr-carreras-edit'),
        addHorario: $('#usr-add-horario'),
        dlgEliminar: $('#usr-dlg-eliminar'),
        eliminarTexto: $('#usr-eliminar-texto'),
        confirmarEliminar: $('#usr-confirmar-eliminar'),
        toast: $('#usr-toast'),
    };

    const ICONO_ELIMINAR = `<svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor"
        stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
        <path d="M3 6h18"/><path d="M8 6V4h8v2"/><path d="M19 6l-1 14H6L5 6"/><path d="M10 11v6M14 11v6"/></svg>`;

    const ICONO_USUARIO = `<svg viewBox="0 0 24 24" width="52" height="52" fill="none" stroke="currentColor"
        stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
        <circle cx="12" cy="8" r="4"/><path d="M4 21c0-4 4-6 8-6s8 2 8 6"/></svg>`;

    /* ---------- Utilidades ---------- */
    const esc = (v) => String(v ?? '').replace(/[&<>"']/g, (c) =>
        ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));

    const norm = (v) => String(v ?? '').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '');
    const nombreCompleto = (u) => `${u.nombres} ${u.apellido_p} ${u.apellido_m}`.trim();
    const iniciales = (u) => ((u.nombres?.[0] || '') + (u.apellido_p?.[0] || '')).toUpperCase();
    const generoTxt = (g) => (g === 'M' ? 'Masculino' : g === 'F' ? 'Femenino' : g || '—');

    function usuarioActualId() {
        try { return JSON.parse(localStorage.getItem('labficct_usuario'))?.id ?? null; }
        catch { return null; }
    }

    let toastTimer;
    function toast(msg, esError = false) {
        el.toast.textContent = msg;
        el.toast.className = 'usr-toast' + (esError ? ' error' : '');
        el.toast.hidden = false;
        clearTimeout(toastTimer);
        toastTimer = setTimeout(() => (el.toast.hidden = true), 3500);
    }

    function mensajeError(err) {
        const d = err.response?.data;
        if (d?.errors) return Object.values(d.errors).flat();
        return [d?.message || 'No se pudo completar la acción.'];
    }

    function avatar(u, extraClase = '', fotoOverride) {
        const foto = fotoOverride !== undefined ? fotoOverride : u.foto;
        return foto
            ? `<img class="usr-avatar ${extraClase}" src="${esc(foto)}" alt="Foto de ${esc(nombreCompleto(u))}">`
            : `<div class="usr-avatar ${extraClase}" aria-hidden="true">${esc(iniciales(u))}</div>`;
    }

    const chipsRoles = (u, conPrincipal = false) =>
        u.roles.map((r) => `<span class="usr-chip${r.es_principal ? ' principal' : ''}">${esc(r.nombre)}${conPrincipal && r.es_principal ? ' (principal)' : ''}</span>`).join('');

    const chipEstado = (u, largo = false) =>
        `<span class="usr-chip ${u.estado ? 'activo' : 'inactivo'}">${u.estado ? (largo ? 'Cuenta activa' : 'Activo') : (largo ? 'Cuenta inactiva' : 'Inactivo')}</span>`;

    /* ---------- Carga y listado ---------- */
    /* ---------- Carga y listado ---------- */
    async function cargar() {
        el.contador.textContent = 'Cargando usuarios…';
        try {
            const rawUsuarios = await AuthService.listarUsuarios();
            
            // NUEVO: Filtro estricto basado en el rol de quien inició sesión
            const miRol = rolSesion();
            const rolesPermitidos = rolesAsignables();

            if (miRol === 'Decano') {
                usuarios = rawUsuarios; // El Decano puede ver a todos
            } else {
                // Filtramos la lista: solo te muestro usuarios cuyos roles 
                // pertenezcan a los que tú tienes permiso de ver/asignar.
                usuarios = rawUsuarios.filter(u => 
                    u.roles.every(r => rolesPermitidos.includes(r.nombre))
                );
            }

            carreras = await obtenerCarreras();
            llenarFiltroRoles();
            render();
        } catch (err) {
            el.contador.textContent = '';
            toast(mensajeError(err)[0], true);
        }
    }

    // Carreras del backend; si ese endpoint falla, se usan las que ya tienen los usuarios cargados
    async function obtenerCarreras() {
        const mapa = new Map();
        try { (await AuthService.listarCarreras()).forEach((c) => mapa.set(c.nombre, c)); } catch (_) { /* sin endpoint */ }
        usuarios.forEach((u) => (u.carreras || []).forEach((c) => { if (!mapa.has(c.nombre)) mapa.set(c.nombre, c); }));
        return [...mapa.values()].sort((a, b) => a.nombre.localeCompare(b.nombre));
    }

    function llenarFiltroRoles() {
        const sel = $('#usr-filtro-rol');
        
        // En lugar de ROLES_SISTEMA, usamos solo los roles que el usuario puede ver
        const rolesPermitidos = rolesAsignables(); 
        
        sel.innerHTML = '<option value="">Todos los roles permitidos</option>' +
            rolesPermitidos.sort().map((r) => `<option value="${esc(r)}">${esc(r)}</option>`).join('');
            
        sel.value = filtros.rol;
    }

    function filtrar() {
        const q = norm(filtros.q.trim());
        const rol = norm(filtros.rol);
        const estado = filtros.estado;

        return usuarios.filter((u) => {
            if (rol && !u.roles.some((r) => norm(r.nombre) === rol)) return false;
            if (estado !== '' && String(u.estado ? 1 : 0) !== estado) return false;
            if (!q) return true;
            const pajar = norm([
                nombreCompleto(u), u.ci, u.telefono, u.registro_institucional, u.email,
                ...u.roles.map((r) => r.nombre),
            ].join(' '));
            return q.split(/\s+/).every((t) => pajar.includes(t));
        });
    }

    function render() {
        const lista = filtrar();
        // Se buscan los elementos en cada render y se re-sincronizan los controles con el estado
        const selRol = $('#usr-filtro-rol');
        const selEstado = $('#usr-filtro-estado');
        if (selRol && selRol.value !== filtros.rol) selRol.value = filtros.rol;
        if (selEstado && selEstado.value !== filtros.estado) selEstado.value = filtros.estado;

        $('#usr-contador').textContent = `${lista.length} de ${usuarios.length} usuarios`;
        $('#usr-vacio').hidden = lista.length > 0;

        $('#usr-lista').innerHTML = lista.map((u) => `
            <article class="usr-card" data-id="${u.id}">
                <div class="usr-card-top">
                    ${avatar(u)}
                    <div>
                        <p class="usr-nombre">${esc(nombreCompleto(u))}</p>
                        <p class="usr-email">${esc(u.email)}</p>
                    </div>
                </div>
                <div class="usr-chips">${chipsRoles(u)}${chipEstado(u)}</div>
                <dl class="usr-datos">
                    <div><dt>CI</dt><dd>${esc(u.ci)}</dd></div>
                    <div><dt>Registro</dt><dd>${esc(u.registro_institucional)}</dd></div>
                    <div><dt>Teléfono</dt><dd>${esc(u.telefono)}</dd></div>
                    <div><dt>Edad</dt><dd>${esc(u.edad)} años</dd></div>
                </dl>
                <div class="usr-acciones">
                    <button type="button" class="usr-link" data-accion="detalle">Ver detalles</button>
                    <button type="button" class="usr-btn usr-btn-primario" data-accion="editar">Modificar</button>
                    <button type="button" class="usr-icon-btn" data-accion="eliminar"
                            title="Eliminar usuario" aria-label="Eliminar a ${esc(nombreCompleto(u))}">${ICONO_ELIMINAR}</button>
                </div>
            </article>`).join('');
    }

    /* ---------- Detalles (estilo Perfil) ---------- */
    function abrirDetalle(u) {
        const carreras = u.carreras?.length
            ? `<ul>${u.carreras.map((c) => `<li>${esc(c.nombre)} (${esc(c.sigla)})</li>`).join('')}</ul>`
            : '<p class="usr-nada">Sin carreras asignadas.</p>';

        const horarios = u.horarios?.length
            ? `<div class="usr-tabla-wrap"><table class="usr-tabla">
                <thead><tr><th>Día</th><th>Inicio</th><th>Fin</th><th>Turno</th></tr></thead>
                <tbody>${u.horarios.map((h) => `<tr>
                    <td>${esc(h.dia)}</td><td>${esc(String(h.hora_inicio).slice(0, 5))}</td>
                    <td>${esc(String(h.hora_fin).slice(0, 5))}</td><td>${esc(h.tipo_turno)}</td></tr>`).join('')}</tbody></table></div>`
            : '<p class="usr-nada">Sin horarios asignados.</p>';

        el.detalleBody.innerHTML = `
            <div class="usr-perfil">
                <aside class="usr-panel usr-aside">
                    ${avatar(u, 'usr-avatar-xl')}
                    <p class="usr-aside-nombre">${esc(nombreCompleto(u))}</p>
                    <p class="usr-email">${esc(u.email)}</p>
                    <div class="usr-chips usr-chips-centro">${chipsRoles(u, true)}</div>
                    <div class="usr-chips usr-chips-centro">${chipEstado(u, true)}</div>
                </aside>
                <div class="usr-stack">
                    <section class="usr-panel">
                        <h4>Datos personales</h4>
                        <dl class="usr-datos usr-datos-2">
                            <div><dt>Nombres</dt><dd>${esc(u.nombres)}</dd></div>
                            <div><dt>Apellido paterno</dt><dd>${esc(u.apellido_p)}</dd></div>
                            <div><dt>Apellido materno</dt><dd>${esc(u.apellido_m)}</dd></div>
                            <div><dt>Género</dt><dd>${esc(generoTxt(u.genero))}</dd></div>
                            <div><dt>Teléfono</dt><dd>${esc(u.telefono)}</dd></div>
                            <div><dt>Correo electrónico</dt><dd>${esc(u.email)}</dd></div>
                        </dl>
                    </section>
                    <section class="usr-panel">
                        <h4>Información institucional</h4>
                        <dl class="usr-datos usr-datos-2">
                            <div><dt>Carnet de identidad</dt><dd>${esc(u.ci)}</dd></div>
                            <div><dt>Edad</dt><dd>${esc(u.edad)} años</dd></div>
                            <div><dt>Registro institucional</dt><dd>${esc(u.registro_institucional)}</dd></div>
                            <div><dt>ID de usuario</dt><dd>${esc(u.id)}</dd></div>
                        </dl>
                    </section>
                    <section class="usr-panel"><h4>Carreras</h4>${carreras}</section>
                    <section class="usr-panel"><h4>Horarios</h4>${horarios}</section>
                </div>
            </div>`;
        el.dlgDetalle.showModal();
    }

    /* ---------- Modificar (estilo Perfil) ---------- */
    function pintarAsideEdicion() {
        const u = seleccionado;
        el.edAvatar.innerHTML = fotoActual
            ? `<img class="usr-avatar usr-avatar-xl" src="${esc(fotoActual)}" alt="Foto del usuario">`
            : `<div class="usr-avatar usr-avatar-xl" aria-hidden="true">${u ? esc(iniciales(u)) : ICONO_USUARIO}</div>`;
        el.edQuitar.hidden = !fotoActual;
    }

    /* ---------- Horarios en el modal de edición ---------- */
    const DIAS = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado'];
    const TURNOS = ['Mañana', 'Tarde', 'Noche'];

    function opciones(lista, actual) {
        const l = actual && !lista.includes(actual) ? [...lista, actual] : lista;
        return l.map((v) => `<option value="${esc(v)}" ${v === actual ? 'selected' : ''}>${esc(v)}</option>`).join('');
    }

    function filaHorario(h = {}) {
        return `<div class="usr-hor-fila" data-id="${esc(h.id ?? '')}">
            <label>Día<select class="usr-input" data-campo="dia">${opciones(DIAS, h.dia || 'Lunes')}</select></label>
            <label>Inicio<input class="usr-input" type="time" data-campo="hora_inicio" value="${esc(String(h.hora_inicio || '').slice(0, 5))}" required></label>
            <label>Fin<input class="usr-input" type="time" data-campo="hora_fin" value="${esc(String(h.hora_fin || '').slice(0, 5))}" required></label>
            <label>Turno<select class="usr-input" data-campo="tipo_turno">${opciones(TURNOS, h.tipo_turno || 'Mañana')}</select></label>
            <button type="button" class="usr-icon-btn usr-hor-quitar" title="Quitar horario" aria-label="Quitar horario">${ICONO_ELIMINAR}</button>
        </div>`;
    }

    function actualizarVacioHorarios() {
        el.horVacio.hidden = el.horariosEdit.children.length > 0;
    }

    // Lee las filas del formulario. Las que tienen id se actualizan; las nuevas se crean;
    // las que quites no se envían y el backend las desvincula del usuario.
    function recogerHorarios() {
        const lista = [];
        const errores = [];
        el.horariosEdit.querySelectorAll('.usr-hor-fila').forEach((fila, i) => {
            const v = (c) => fila.querySelector(`[data-campo="${c}"]`).value;
            const h = { dia: v('dia'), hora_inicio: v('hora_inicio'), hora_fin: v('hora_fin'), tipo_turno: v('tipo_turno') };
            if (!h.hora_inicio || !h.hora_fin) {
                errores.push(`Horario ${i + 1}: completa la hora de inicio y la de fin.`);
            } else if (h.hora_fin <= h.hora_inicio) {
                errores.push(`Horario ${i + 1}: la hora de fin debe ser posterior a la de inicio.`);
            }
            if (fila.dataset.id) h.id = Number(fila.dataset.id);
            lista.push(h);
        });
        return { lista, errores };
    }

    // u = usuario -> modo editar | null -> modo crear
    function abrirFormulario(u = null) {
        modo = u ? 'editar' : 'crear';
        seleccionado = u;
        fotoNueva = undefined;
        fotoActual = u?.foto || null;
        el.form.reset();
        el.errores.hidden = true;
        el.edFile.value = '';
        el.dlgEditar.dataset.modo = modo;
        el.titulo.textContent = u ? 'Modificar usuario' : 'Crear usuario';
        el.guardar.textContent = u ? 'Guardar cambios' : 'Crear usuario';

        const f = el.form.elements;
        ['nombres', 'apellido_p', 'apellido_m', 'ci', 'telefono', 'email', 'registro_institucional']
            .forEach((k) => (f[k].value = u?.[k] ?? ''));
        f.genero.value = u?.genero || 'M';
        f.fecha_nacimiento.value = String(u?.fecha_nacimiento || '').slice(0, 10);
        // En edición la fecha solo se muestra si el backend la devuelve
        el.fechaWrap.hidden = !!u && !u.fecha_nacimiento;
        f.password.value = '';
        f.password.placeholder = u ? 'Vacío = no cambiar' : 'Mínimo 3 caracteres';
        f.estado.value = u ? (u.estado ? '1' : '0') : '1';

        el.edNombre.textContent = u ? nombreCompleto(u) : 'Nuevo usuario';
        el.edEmail.textContent = u?.email || '';
        el.edChips.innerHTML = u ? chipsRoles(u) + chipEstado(u, true) : '';
        pintarAsideEdicion();

        // Roles: solo los que el usuario en sesión puede asignar (los demás, si ya los tiene, quedan bloqueados)
        const asignables = rolesAsignables();
        const delUsuario = (u?.roles || []).map((r) => r.nombre);
        const orden = (n) => (ROLES_SISTEMA.indexOf(n) === -1 ? 99 : ROLES_SISTEMA.indexOf(n));
        const todos = [...new Set([...asignables, ...delUsuario])].sort((a, b) => orden(a) - orden(b));
        const principal = u ? (u.roles.find((r) => r.es_principal)?.nombre ?? u.roles[0]?.nombre) : null;

        el.rolesEdit.innerHTML = todos.map((nombre) => {
            const bloqueado = !asignables.includes(nombre) ? 'disabled' : '';
            return `<div class="usr-rol-fila">
                <label><input type="checkbox" name="rol" value="${esc(nombre)}" ${delUsuario.includes(nombre) ? 'checked' : ''} ${bloqueado}> ${esc(nombre)}</label>
                <label class="principal"><input type="radio" name="rol_principal" value="${esc(nombre)}" ${nombre === principal ? 'checked' : ''} ${bloqueado}> Principal</label>
            </div>`;
        }).join('');

        // Carreras
        const delUsuarioCar = (u?.carreras || []).map((c) => c.nombre);
        const listaCar = [...carreras];
        delUsuarioCar.forEach((n) => { if (!listaCar.some((c) => c.nombre === n)) listaCar.push({ nombre: n, sigla: '' }); });
        el.carrerasEdit.innerHTML = listaCar.length
            ? listaCar.map((c) => `<label class="usr-check"><input type="checkbox" name="carrera" value="${esc(c.nombre)}" ${delUsuarioCar.includes(c.nombre) ? 'checked' : ''}> ${esc(c.nombre)}${c.sigla ? ` (${esc(c.sigla)})` : ''}</label>`).join('')
            : '<p class="usr-nada">No hay carreras disponibles.</p>';

        // Horarios
        el.horariosEdit.innerHTML = (u?.horarios || []).map(filaHorario).join('');
        actualizarVacioHorarios();

        el.dlgEditar.showModal();
    }

    // Redimensiona a un cuadrado de 320px y lo convierte a JPEG base64 (cabe en el límite del backend)
    function procesarFoto(file) {
        return new Promise((resolve, reject) => {
            if (!/^image\/(png|jpe?g|webp)$/.test(file.type)) {
                return reject(new Error('La foto debe ser PNG, JPG o WEBP.'));
            }
            const reader = new FileReader();
            reader.onerror = () => reject(new Error('No se pudo leer la imagen.'));
            reader.onload = () => {
                const img = new Image();
                img.onerror = () => reject(new Error('La imagen no es válida.'));
                img.onload = () => {
                    const lado = 320;
                    const corte = Math.min(img.width, img.height);
                    const canvas = document.createElement('canvas');
                    canvas.width = canvas.height = lado;
                    canvas.getContext('2d').drawImage(
                        img, (img.width - corte) / 2, (img.height - corte) / 2, corte, corte, 0, 0, lado, lado
                    );
                    resolve(canvas.toDataURL('image/jpeg', 0.82));
                };
                img.src = reader.result;
            };
            reader.readAsDataURL(file);
        });
    }

async function guardarEdicion(e) {
        e.preventDefault();
        const f = el.form.elements;
        const creando = modo === 'crear';

        const rolesMarcados = [...el.rolesEdit.querySelectorAll('input[name="rol"]:checked')].map((i) => i.value);
        if (!rolesMarcados.length) return mostrarErrores(['Selecciona al menos un rol.']);

        let principal = el.rolesEdit.querySelector('input[name="rol_principal"]:checked')?.value;
        if (!rolesMarcados.includes(principal)) principal = rolesMarcados[0];

        const datos = {
            nombres: f.nombres.value.trim(),
            apellido_p: f.apellido_p.value.trim(),
            apellido_m: f.apellido_m.value.trim(),
            genero: f.genero.value,
            ci: Number(f.ci.value),
            telefono: Number(f.telefono.value),
            email: f.email.value.trim(),
            registro_institucional: Number(f.registro_institucional.value),
            roles: rolesMarcados.map((nombre) => ({ nombre, es_principal: nombre === principal })),
            carreras: [...el.carrerasEdit.querySelectorAll('input[name="carrera"]:checked')].map((i) => i.value),
        };
        if (f.fecha_nacimiento.value) datos.fecha_nacimiento = f.fecha_nacimiento.value;
        if (f.password.value) datos.password = f.password.value;

        const { lista: horarios, errores: erroresHorarios } = recogerHorarios();
        if (erroresHorarios.length) return mostrarErrores(erroresHorarios);
        datos.horarios = horarios;

        // --- CORRECCIÓN AQUÍ ---
        // Adjuntar la foto independientemente de si estamos creando o editando
        if (fotoNueva !== undefined && fotoNueva !== null) {
            datos.foto = fotoNueva;
        }

        if (creando) {
            const faltan = [];
            [['nombres', 'Nombres'], ['apellido_p', 'Apellido paterno'], ['apellido_m', 'Apellido materno'],
             ['fecha_nacimiento', 'Fecha de nacimiento'], ['ci', 'Carnet de identidad'], ['telefono', 'Teléfono'],
             ['email', 'Correo electrónico'], ['registro_institucional', 'Registro institucional'], ['password', 'Contraseña']]
                .forEach(([k, nombre]) => { if (!String(f[k].value).trim()) faltan.push(nombre); });
            if (faltan.length) return mostrarErrores([`Completa los campos obligatorios: ${faltan.join(', ')}.`]);
        } else {
            // Si está editando, enviamos el estado (al crear se asume activo por defecto)
            datos.estado = f.estado.value === '1';
        }

        el.guardar.disabled = true;
        el.errores.hidden = true;
        try {
            if (creando) {
                await AuthService.crearUsuario(datos);
                el.dlgEditar.close();
                await cargar(); // Recarga la lista para que aparezca el nuevo usuario con su foto
                toast('Usuario registrado exitosamente');
            } else {
                // AuthService ya refresca el localStorage si editas tu propia cuenta
                const res = await AuthService.modificarUsuario(seleccionado.id, datos);
                const actualizado = (res.data.data ?? res.data).usuario;
                usuarios = usuarios.map((u) => (u.id === actualizado.id ? actualizado : u));
                el.dlgEditar.close();
                llenarFiltroRoles();
                render();
                toast('Usuario actualizado exitosamente');
            }
        } catch (err) {
            mostrarErrores(mensajeError(err));
        } finally {
            el.guardar.disabled = false;
        }
    }

    function mostrarErrores(lista) {
        el.errores.innerHTML = lista.map((m) => `<li>${esc(m)}</li>`).join('');
        el.errores.hidden = false;
    }

    /* ---------- Eliminar ---------- */
    function abrirEliminar(u) {
        seleccionado = u;
        const esPropio = u.id === usuarioActualId();
        el.eliminarTexto.textContent = esPropio
            ? 'No puedes eliminar tu propia cuenta mientras tienes la sesión iniciada.'
            : `¿Eliminar a ${nombreCompleto(u)}? Esta acción no se puede deshacer.`;
        el.confirmarEliminar.disabled = esPropio;
        el.dlgEliminar.showModal();
    }

    async function confirmarEliminar() {
        el.confirmarEliminar.disabled = true;
        try {
            await AuthService.eliminarUsuario(seleccionado.id);
            usuarios = usuarios.filter((u) => u.id !== seleccionado.id);
            el.dlgEliminar.close();
            render();
            toast('Usuario eliminado exitosamente');
        } catch (err) {
            el.dlgEliminar.close();
            toast(mensajeError(err)[0], true);
        } finally {
            el.confirmarEliminar.disabled = false;
        }
    }

    /* ---------- Eventos ---------- */
    let debounce;
    // Eventos delegados en la raíz: siguen funcionando aunque los controles se vuelvan a pintar
    root.addEventListener('input', (e) => {
        if (e.target.id !== 'usr-buscar') return;
        filtros.q = e.target.value;
        clearTimeout(debounce);
        debounce = setTimeout(render, 150);
    });
    root.addEventListener('change', (e) => {
        if (e.target.id === 'usr-filtro-rol') { filtros.rol = e.target.value; render(); }
        if (e.target.id === 'usr-filtro-estado') { filtros.estado = e.target.value; render(); }
    });

    el.lista.addEventListener('click', (e) => {
        const btn = e.target.closest('[data-accion]');
        if (!btn) return;
        const u = usuarios.find((x) => x.id === Number(btn.closest('.usr-card').dataset.id));
        if (!u) return;
        if (btn.dataset.accion === 'detalle') abrirDetalle(u);
        if (btn.dataset.accion === 'editar') abrirFormulario(u);
        if (btn.dataset.accion === 'eliminar') abrirEliminar(u);
    });

    root.querySelectorAll('dialog').forEach((dlg) => {
        dlg.addEventListener('click', (e) => {
            if (e.target === dlg || e.target.closest('[data-cerrar]')) dlg.close();
        });
    });

    // Foto en el modal de edición
    el.edCambiar.addEventListener('click', () => el.edFile.click());
    el.edFile.addEventListener('change', async () => {
        const file = el.edFile.files[0];
        if (!file) return;
        try {
            fotoNueva = await procesarFoto(file);
            fotoActual = fotoNueva;
            pintarAsideEdicion();
        } catch (err) {
            mostrarErrores([err.message]);
        }
        el.edFile.value = '';
    });
    el.edQuitar.addEventListener('click', () => {
        fotoNueva = null;
        fotoActual = null;
        pintarAsideEdicion();
    });

    el.addHorario.addEventListener('click', () => {
        el.horariosEdit.insertAdjacentHTML('beforeend', filaHorario());
        actualizarVacioHorarios();
        el.horariosEdit.lastElementChild.querySelector('[data-campo="hora_inicio"]').focus();
    });
    el.horariosEdit.addEventListener('click', (e) => {
        const btn = e.target.closest('.usr-hor-quitar');
        if (!btn) return;
        btn.closest('.usr-hor-fila').remove();
        actualizarVacioHorarios();
    });

    // Auxiliar (o sin permisos de gestión): el botón "Crear usuario" no aparece.
    // Se usa style.display porque la clase .usr-btn puede pisar el atributo `hidden`.
    if (rolesAsignables().length === 0) el.nuevo.style.display = 'none';
    el.nuevo.addEventListener('click', () => abrirFormulario(null));

    // Al marcar un rol, si aún no hay principal entre los marcados, este pasa a ser el principal
    el.rolesEdit.addEventListener('change', (e) => {
        if (e.target.name !== 'rol' || !e.target.checked) return;
        const hayPrincipal = [...el.rolesEdit.querySelectorAll('input[name="rol_principal"]:checked')]
            .some((r) => [...el.rolesEdit.querySelectorAll('input[name="rol"]:checked')].some((c) => c.value === r.value));
        if (!hayPrincipal) e.target.closest('.usr-rol-fila').querySelector('input[name="rol_principal"]').checked = true;
    });

    // Vista previa del nombre en el panel lateral al crear
    el.form.addEventListener('input', () => {
        if (modo !== 'crear') return;
        const f = el.form.elements;
        el.edNombre.textContent = [f.nombres.value, f.apellido_p.value, f.apellido_m.value].join(' ').trim() || 'Nuevo usuario';
        el.edEmail.textContent = f.email.value;
    });

    el.form.addEventListener('submit', guardarEdicion);
    el.confirmarEliminar.addEventListener('click', confirmarEliminar);

    // Exponer para que el router de vistas pueda recargar al entrar al módulo
    window.UsuariosModulo = { cargar };
    cargar();
}

// Inicializa cuando el DOM esté listo (funciona aunque el script cargue antes que la vista)
if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initModuloUsuarios);
} else {
    initModuloUsuarios();
}