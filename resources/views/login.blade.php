<!-- Modal de Login -->
<div class="modal-overlay hidden" id="modalLogin" style="position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); justify-content: center; align-items: center; z-index: 1000;">
    <div class="modal-box" style="background: white; padding: 2rem; border-radius: 8px; width: 100%; max-width: 400px; position: relative;">
        <button class="close-btn" type="button" onclick="toggleModal(false)" style="position: absolute; right: 15px; top: 15px; border: none; background: none; font-size: 20px; cursor: pointer;">&times;</button>

        <span class="modal-greeting">BIENVENIDO A LABFICCT</span>
        <h2 class="modal-title">Iniciar Sesión</h2>

        <div id="login-alert" class="alert-box hidden" style="background: #fee2e2; color: #dc2626; padding: 10px; border-radius: 4px; margin-bottom: 15px; font-size: 14px;"></div>

        <form class="auth-form" id="formLogin">
            <div style="margin-bottom: 15px;">
                <label for="email" style="display: block; margin-bottom: 5px;">Correo institucional</label>
                <input type="email" id="email" placeholder="usuario@ficct.uagrm.edu.bo" required style="width: 100%; padding: 8px; box-sizing: border-box;">
            </div>

            <div style="margin-bottom: 20px;">
                <label for="password" style="display: block; margin-bottom: 5px;">Contraseña</label>
                <input type="password" id="password" placeholder="••••••••" required style="width: 100%; padding: 8px; box-sizing: border-box;">
            </div>

            <button type="submit" id="btnSubmit" class="btn-submit" style="width: 100%; padding: 10px; background: #2563eb; color: white; border: none; border-radius: 4px; cursor: pointer;">INICIAR SESIÓN</button>

            <!-- Enlace para cambiar contraseña -->
            <div style="text-align: center; margin-top: 15px;">
                <a href="#" onclick="abrirCambiarPassword(event)" style="color: #2563eb; font-size: 14px; text-decoration: none;">
                    ¿Olvidaste tu contraseña?
                </a>
            </div>
        </form>
    </div>
</div>

<script src="{{ asset('js/services/authService.js') }}"></script>

<script>
    // Solo estos roles pueden entrar al sistema
    const ROLES_PERMITIDOS = ['Decano', 'Director', 'Encargado', 'Auxiliar'];

    const modal = document.getElementById('modalLogin');
    const alertBox = document.getElementById('login-alert');
    const formLogin = document.getElementById('formLogin');
    const btnSubmit = document.getElementById('btnSubmit');

    function toggleModal(show) {
        if (show) {
            modal.classList.remove('hidden');
            modal.style.display = 'flex';
        } else {
            modal.classList.add('hidden');
            modal.style.display = 'none';
            alertBox.classList.add('hidden');
            formLogin.reset();
        }
    }

    // Cierra el modal de login y abre el de cambiar contraseña
    function abrirCambiarPassword(e) {
        e.preventDefault();
        toggleModal(false);
        toggleModalPassword(true);
    }

    function resetBoton() {
        btnSubmit.disabled = false;
        btnSubmit.innerText = 'INICIAR SESIÓN';
    }

    function mostrarError(texto) {
        alertBox.textContent = texto;
        alertBox.classList.remove('hidden');
    }

    // Rol sin permiso: muestra su rol + mensaje y cierra la sesión que Laravel acaba de abrir
    function denegarAcceso(roles) {
        const csrfToken = document.querySelector('meta[name="csrf-token"]').content;

        // 1. Cerrar sesión en el servidor (para que no pueda entrar manualmente a /dashboard)
        axios.post('/logout', {}, { headers: { 'X-CSRF-TOKEN': csrfToken } })
            .catch(() => {})
            .finally(() => {
                // 2. Limpiar el navegador
                AuthService.logout();
            });

        // 3. Mostrar mensaje
        const rolTexto = roles.length ? roles.join(', ') : 'Sin rol asignado';
        alertBox.innerHTML = '';

        const lineaRol = document.createElement('div');
        const etiqueta = document.createElement('b');
        etiqueta.textContent = 'Rol: ';
        lineaRol.appendChild(etiqueta);
        lineaRol.appendChild(document.createTextNode(rolTexto));

        const lineaMensaje = document.createElement('div');
        lineaMensaje.textContent = 'No tiene permiso de acceso.';

        alertBox.appendChild(lineaRol);
        alertBox.appendChild(lineaMensaje);
        alertBox.classList.remove('hidden');

        resetBoton();
    }

    formLogin.addEventListener('submit', function (e) {
        e.preventDefault();

        alertBox.classList.add('hidden');
        btnSubmit.disabled = true;
        btnSubmit.innerText = 'Verificando...';

        const emailInput = document.getElementById('email').value;
        const passwordInput = document.getElementById('password').value;

        AuthService.login(emailInput, passwordInput)
            .then(response => {
                const usuario = response.data.data.usuario;
                const roles = (usuario.roles || []).map(r => r.nombre);

                const tieneAcceso = roles.some(r => ROLES_PERMITIDOS.includes(r));

                if (!tieneAcceso) {
                    denegarAcceso(roles);
                    return;
                }

                window.location.href = '/dashboard';
            })
            .catch(error => {
                resetBoton();

                let mensajeError = 'Error al comunicarse con el servidor.';

                if (error.response) {
                    const data = error.response.data || {};
                    const status = error.response.status;

                    // 1. Prioridad: el mensaje que envía el backend
                    if (data.error) {
                        mensajeError = data.error;
                    } else if (data.message) {
                        mensajeError = data.message;
                    // 2. Si el backend no manda mensaje, según el código HTTP
                    } else if (status === 404) {
                        mensajeError = 'El usuario no existe en el sistema.';
                    } else if (status === 401) {
                        mensajeError = 'Correo o contraseña incorrectos.';
                    } else if (status === 422) {
                        mensajeError = 'Credenciales inválidas o incompletas.';
                    }
                }

                mostrarError(mensajeError);
            });
    });
</script>