<div id="view-perfil" class="view-section" data-roles="Decano,Director,Encargado,Auxiliar">
    <div class="modulo modulo-perfil">
        <header class="modulo-header">
            <h2>Perfil</h2>
        </header>
        <p class="modulo-desc">Información de tu cuenta.</p>

        <div id="perfil-alerta" class="perfil-alerta" role="status" hidden></div>

        <div class="perfil-grid">

            <!-- Resumen: foto, nombre, roles -->
            <aside class="perfil-card perfil-resumen">
                <img id="perfil-foto" class="perfil-foto" alt="Foto de perfil">

                <div class="perfil-foto-acciones">
                    <label for="perfil-foto-input" class="perfil-btn perfil-btn-sec">Cambiar foto</label>
                    <input type="file" id="perfil-foto-input" accept="image/png,image/jpeg,image/webp" hidden>
                    <button type="button" id="perfil-foto-quitar" class="perfil-btn perfil-btn-link">Quitar foto</button>
                </div>

                <h3 id="perfil-nombre-completo" class="perfil-nombre"></h3>
                <p id="perfil-email-resumen" class="perfil-email"></p>

                <div id="perfil-roles" class="perfil-chips"></div>
                <span id="perfil-estado" class="perfil-estado"></span>
            </aside>

            <div class="perfil-col">

                <!-- Datos editables -->
                <form id="perfil-form" class="perfil-card" autocomplete="off">
                    <h3 class="perfil-titulo">Datos personales</h3>

                    <div class="perfil-campos">
                        <div class="perfil-campo">
                            <label for="perfil-nombres">Nombres</label>
                            <input type="text" id="perfil-nombres" maxlength="64" required>
                        </div>
                        <div class="perfil-campo">
                            <label for="perfil-apellido-p">Apellido paterno</label>
                            <input type="text" id="perfil-apellido-p" maxlength="30" required>
                        </div>
                        <div class="perfil-campo">
                            <label for="perfil-apellido-m">Apellido materno</label>
                            <input type="text" id="perfil-apellido-m" maxlength="30" required>
                        </div>
                        <div class="perfil-campo">
                            <label for="perfil-genero">Género</label>
                            <select id="perfil-genero" required>
                                <option value="M">Masculino</option>
                                <option value="F">Femenino</option>
                            </select>
                        </div>
                        <div class="perfil-campo">
                            <label for="perfil-telefono">Teléfono</label>
                            <input type="tel" id="perfil-telefono" inputmode="numeric" pattern="[0-9]+" required>
                        </div>
                        <div class="perfil-campo">
                            <label for="perfil-email">Correo electrónico</label>
                            <input type="email" id="perfil-email" maxlength="100" required>
                        </div>
                    </div>

                    <div class="perfil-acciones">
                        <button type="button" id="perfil-descartar" class="perfil-btn perfil-btn-sec">Descartar cambios</button>
                        <button type="submit" id="perfil-guardar" class="perfil-btn perfil-btn-prim">Guardar cambios</button>
                    </div>
                </form>

                <!-- Datos de solo lectura -->
                <section class="perfil-card">
                    <h3 class="perfil-titulo">Información institucional</h3>
                    <p class="perfil-nota">Estos datos solo pueden ser modificados por un administrador.</p>
                    <dl class="perfil-datos">
                        <div><dt>Carnet de identidad</dt><dd id="perfil-ci"></dd></div>
                        <div><dt>Edad</dt><dd id="perfil-edad"></dd></div>
                        <div><dt>Registro institucional</dt><dd id="perfil-registro"></dd></div>
                        <div><dt>Carreras</dt><dd id="perfil-carreras"></dd></div>
                    </dl>
                </section>

                <section class="perfil-card">
                    <h3 class="perfil-titulo">Mis horarios</h3>
                    <div id="perfil-horarios-vacio" class="perfil-vacio" hidden>No tienes horarios asignados.</div>
                    <div id="perfil-horarios-wrap" class="perfil-tabla-wrap">
                        <table class="perfil-tabla">
                            <thead>
                                <tr>
                                    <th>Día</th>
                                    <th>Hora inicio</th>
                                    <th>Hora fin</th>
                                    <th>Turno</th>
                                </tr>
                            </thead>
                            <tbody id="perfil-horarios"></tbody>
                        </table>
                    </div>
                </section>
            </div>
        </div>
    </div>

    <script>
    (function () {
        const STORAGE_KEY = 'labficct_usuario';
        const CAMPOS = ['nombres', 'apellido_p', 'apellido_m', 'genero', 'telefono', 'email'];
        const TIPOS_IMAGEN = ['image/png', 'image/jpeg', 'image/webp'];
        const MAX_ARCHIVO = 5 * 1024 * 1024; // 5 MB antes de redimensionar

        // Imagen genérica de usuario (SVG embebido)
        const FOTO_GENERICA = 'data:image/svg+xml;utf8,' + encodeURIComponent(
            '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 120 120">' +
            '<rect width="120" height="120" fill="#e2e8f0"/>' +
            '<circle cx="60" cy="46" r="22" fill="#94a3b8"/>' +
            '<path d="M16 120c0-24 19-42 44-42s44 18 44 42z" fill="#94a3b8"/></svg>'
        );

        const $ = (id) => document.getElementById(id);
        const form = $('perfil-form');
        const campos = {
            nombres: $('perfil-nombres'),
            apellido_p: $('perfil-apellido-p'),
            apellido_m: $('perfil-apellido-m'),
            genero: $('perfil-genero'),
            telefono: $('perfil-telefono'),
            email: $('perfil-email')
        };

        let usuario = null;      // datos guardados actualmente
        let fotoActual = null;   // foto del formulario (data URI) o null
        let temporizadorAlerta = null;

        function leerUsuario() {
            try {
                return JSON.parse(localStorage.getItem(STORAGE_KEY));
            } catch (e) {
                return null;
            }
        }

        // Acepta tanto "data:image/...;base64,XXX" como base64 puro
        function srcFoto(foto) {
            if (!foto) return FOTO_GENERICA;
            return foto.startsWith('data:') ? foto : 'data:image/jpeg;base64,' + foto;
        }

        function crear(tag, clase, texto) {
            const nodo = document.createElement(tag);
            if (clase) nodo.className = clase;
            if (texto !== undefined) nodo.textContent = texto;
            return nodo;
        }

        function hhmm(hora) {
            return hora ? String(hora).substring(0, 5) : '';
        }

        function mostrarAlerta(mensaje, tipo) {
            const alerta = $('perfil-alerta');
            alerta.textContent = mensaje;
            alerta.className = 'perfil-alerta perfil-alerta--' + tipo;
            alerta.hidden = false;
            clearTimeout(temporizadorAlerta);
            if (tipo === 'ok') {
                temporizadorAlerta = setTimeout(() => { alerta.hidden = true; }, 4000);
            }
        }

        // Recorta al centro en cuadrado, redimensiona a 256px y devuelve un data URI JPEG liviano
        function redimensionarImagen(archivo, maxLado) {
            maxLado = maxLado || 256;
            return new Promise((resolve, reject) => {
                const lector = new FileReader();
                lector.onerror = () => reject(new Error('No se pudo leer la imagen.'));
                lector.onload = () => {
                    const img = new Image();
                    img.onerror = () => reject(new Error('El archivo no es una imagen válida.'));
                    img.onload = () => {
                        const lado = Math.min(img.width, img.height);
                        const sx = (img.width - lado) / 2;
                        const sy = (img.height - lado) / 2;
                        const destino = Math.min(maxLado, lado);

                        const canvas = document.createElement('canvas');
                        canvas.width = destino;
                        canvas.height = destino;
                        const ctx = canvas.getContext('2d');
                        ctx.fillStyle = '#ffffff'; // fondo para PNG con transparencia
                        ctx.fillRect(0, 0, destino, destino);
                        ctx.drawImage(img, sx, sy, lado, lado, 0, 0, destino, destino);

                        resolve(canvas.toDataURL('image/jpeg', 0.85));
                    };
                    img.src = lector.result;
                };
                lector.readAsDataURL(archivo);
            });
        }

        function renderRoles() {
            const cont = $('perfil-roles');
            cont.replaceChildren();
            (usuario.roles || []).forEach((rol) => {
                const chip = crear('span', 'perfil-chip' + (rol.es_principal ? ' perfil-chip--principal' : ''), rol.nombre);
                if (rol.es_principal) chip.title = 'Rol principal';
                cont.appendChild(chip);
            });
        }

        function renderHorarios() {
            const cuerpo = $('perfil-horarios');
            cuerpo.replaceChildren();
            const horarios = usuario.horarios || [];

            $('perfil-horarios-vacio').hidden = horarios.length > 0;
            $('perfil-horarios-wrap').hidden = horarios.length === 0;

            horarios.forEach((h) => {
                const fila = document.createElement('tr');
                [h.dia, hhmm(h.hora_inicio), hhmm(h.hora_fin), h.tipo_turno].forEach((valor) => {
                    fila.appendChild(crear('td', '', valor || ''));
                });
                cuerpo.appendChild(fila);
            });
        }

        function obtenerCambios() {
            const cambios = {};
            CAMPOS.forEach((c) => {
                const nuevo = campos[c].value.trim();
                if (nuevo !== String(usuario[c] == null ? '' : usuario[c])) cambios[c] = nuevo;
            });
            if ((fotoActual || null) !== (usuario.foto || null)) cambios.foto = fotoActual;
            return cambios;
        }

        function actualizarBotones() {
            const hayCambios = !!usuario && Object.keys(obtenerCambios()).length > 0;
            $('perfil-guardar').disabled = !hayCambios;
            $('perfil-descartar').disabled = !hayCambios;
        }

        function setCargando(cargando) {
            const btn = $('perfil-guardar');
            btn.disabled = cargando;
            btn.textContent = cargando ? 'Guardando...' : 'Guardar cambios';
        }

        function render() {
            usuario = leerUsuario();
            if (!usuario) return;

            fotoActual = usuario.foto || null;
            $('perfil-foto').src = srcFoto(fotoActual);

            $('perfil-nombre-completo').textContent =
                [usuario.nombres, usuario.apellido_p, usuario.apellido_m].filter(Boolean).join(' ');
            $('perfil-email-resumen').textContent = usuario.email || '';

            const estado = $('perfil-estado');
            estado.textContent = usuario.estado ? 'Cuenta activa' : 'Cuenta inactiva';
            estado.className = 'perfil-estado ' + (usuario.estado ? 'perfil-estado--activo' : 'perfil-estado--inactivo');

            CAMPOS.forEach((c) => { campos[c].value = usuario[c] == null ? '' : usuario[c]; });

            $('perfil-ci').textContent = usuario.ci == null ? '' : usuario.ci;
            $('perfil-edad').textContent = usuario.edad == null ? '' : usuario.edad + ' años';
            $('perfil-registro').textContent = usuario.registro_institucional == null ? '' : usuario.registro_institucional;
            $('perfil-carreras').textContent =
                (usuario.carreras || []).map((c) => c.nombre).join(', ') || 'Sin carreras asignadas';

            renderRoles();
            renderHorarios();
            actualizarBotones();
        }

        // --- Eventos ---

        form.addEventListener('input', actualizarBotones);

        $('perfil-descartar').addEventListener('click', render);

        $('perfil-foto-input').addEventListener('change', async (e) => {
            const archivo = e.target.files[0];
            e.target.value = '';
            if (!archivo) return;

            if (!TIPOS_IMAGEN.includes(archivo.type)) {
                mostrarAlerta('La foto debe ser PNG, JPG o WEBP.', 'error');
                return;
            }
            if (archivo.size > MAX_ARCHIVO) {
                mostrarAlerta('La imagen es muy pesada (máximo 5 MB).', 'error');
                return;
            }

            try {
                fotoActual = await redimensionarImagen(archivo);
                $('perfil-foto').src = fotoActual;
                actualizarBotones();
            } catch (err) {
                mostrarAlerta(err.message, 'error');
            }
        });

        $('perfil-foto-quitar').addEventListener('click', () => {
            fotoActual = null;
            $('perfil-foto').src = FOTO_GENERICA;
            actualizarBotones();
        });

        form.addEventListener('submit', async (e) => {
            e.preventDefault();
            if (!form.reportValidity()) return;

            const cambios = obtenerCambios();
            if (Object.keys(cambios).length === 0) return;

            setCargando(true);
            try {
                await AuthService.modificar(usuario.id, cambios);
                render();
                mostrarAlerta('Perfil actualizado correctamente.', 'ok');
                window.dispatchEvent(new CustomEvent('labficct:usuario-actualizado'));
            } catch (error) {
    // ESTO ES LO MÁS IMPORTANTE AHORA:
    console.error("🔍 RESPUESTA DEL BACKEND:", error.response); 
    
    const resp = error.response;
    let mensaje = 'No se pudo actualizar el perfil. Inténtalo de nuevo.';
    
    if (resp && resp.data) {
        const erroresVal = resp.data.errors || resp.data.data; 
        if (erroresVal && typeof erroresVal === 'object') {
            mensaje = Object.values(erroresVal).flat().join(' | ');
        } else {
            mensaje = resp.data.message || mensaje;
        }
    }
    mostrarAlerta(mensaje, 'error');
} finally {
    setCargando(false);
    actualizarBotones();
}
        });

        // Al volver a la pestaña Perfil se recargan los datos guardados
        window.addEventListener('hashchange', () => {
            if (location.hash === '#perfil') render();
        });

        render();
    })();
    </script>
</div>