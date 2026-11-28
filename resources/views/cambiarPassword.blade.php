<!-- Modal de Cambiar Contraseña -->
<div class="modal-overlay hidden" id="modalPassword" style="position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); justify-content: center; align-items: center; z-index: 1000;">
    <div class="modal-box" style="background: white; padding: 2rem; border-radius: 8px; width: 100%; max-width: 400px; position: relative;">
        <button class="close-btn" type="button" onclick="toggleModalPassword(false)" style="position: absolute; right: 15px; top: 15px; border: none; background: none; font-size: 20px; cursor: pointer;">&times;</button>

        <span class="modal-greeting">RECUPERACIÓN DE ACCESO</span>
        <h2 class="modal-title">Cambiar contraseña</h2>

        <div id="password-alert" class="alert-box hidden" style="background: #fee2e2; color: #dc2626; padding: 10px; border-radius: 4px; margin-bottom: 15px; font-size: 14px;"></div>

        <form class="auth-form" id="formChangePassword">
            <div style="margin-bottom: 15px;">
                <label for="cp_email" style="display: block; margin-bottom: 5px;">Correo institucional</label>
                <input type="email" id="cp_email" placeholder="usuario@ficct.uagrm.edu.bo" required style="width: 100%; padding: 8px; box-sizing: border-box;">
            </div>

            <div style="margin-bottom: 15px;">
                <label for="cp_nueva" style="display: block; margin-bottom: 5px;">Nueva contraseña</label>
                <input type="password" id="cp_nueva" placeholder="••••••••" required style="width: 100%; padding: 8px; box-sizing: border-box;">
            </div>

            <div style="margin-bottom: 20px;">
                <label for="cp_confirmar" style="display: block; margin-bottom: 5px;">Confirmar nueva contraseña</label>
                <input type="password" id="cp_confirmar" placeholder="••••••••" required style="width: 100%; padding: 8px; box-sizing: border-box;">
            </div>

            <button type="submit" id="btnSubmitPassword" class="btn-submit" style="width: 100%; padding: 10px; background: #2563eb; color: white; border: none; border-radius: 4px; cursor: pointer;">ACTUALIZAR CONTRASEÑA</button>

            <div style="text-align: center; margin-top: 15px;">
                <a href="#" onclick="volverALogin(event)" style="color: #2563eb; font-size: 14px; text-decoration: none;">
                    ← Volver al inicio de sesión
                </a>
            </div>
        </form>
    </div>
</div>

<script>
    const modalPassword = document.getElementById('modalPassword');
    const alertPassword = document.getElementById('password-alert');
    const formPassword = document.getElementById('formChangePassword');
    const btnSubmitPassword = document.getElementById('btnSubmitPassword');

    function toggleModalPassword(show) {
        if (show) {
            modalPassword.classList.remove('hidden');
            modalPassword.style.display = 'flex';
        } else {
            modalPassword.classList.add('hidden');
            modalPassword.style.display = 'none';
            alertPassword.classList.add('hidden');
            formPassword.reset();
        }
    }

    function volverALogin(e) {
        e.preventDefault();
        toggleModalPassword(false);
        toggleModal(true);
    }

    function resetBotonPassword() {
        btnSubmitPassword.disabled = false;
        btnSubmitPassword.innerText = 'ACTUALIZAR CONTRASEÑA';
    }

    function mostrarErrorPassword(texto) {
        alertPassword.style.background = '#fee2e2';
        alertPassword.style.color = '#dc2626';
        alertPassword.textContent = texto;
        alertPassword.classList.remove('hidden');
    }

    function mostrarExitoPassword(texto) {
        alertPassword.style.background = '#dcfce7';
        alertPassword.style.color = '#166534';
        alertPassword.textContent = texto;
        alertPassword.classList.remove('hidden');
    }

    formPassword.addEventListener('submit', function (e) {
        e.preventDefault();
        alertPassword.classList.add('hidden');

        const email = document.getElementById('cp_email').value.trim();
        const nueva = document.getElementById('cp_nueva').value;
        const confirmar = document.getElementById('cp_confirmar').value;

        if (nueva !== confirmar) {
            mostrarErrorPassword('Las contraseñas no coinciden. Verifícalas antes de continuar.');
            return;
        }

        if (nueva.length < 3) {
            mostrarErrorPassword('La nueva contraseña debe tener al menos 3 caracteres.');
            return;
        }

        btnSubmitPassword.disabled = true;
        btnSubmitPassword.innerText = 'ACTUALIZANDO...';

        AuthService.cambiarContrasena(email, nueva)
            .then(() => {
                resetBotonPassword();
                mostrarExitoPassword('¡Contraseña cambiada exitosamente! Redirigiendo al inicio de sesión...');
                setTimeout(() => {
                    toggleModalPassword(false);
                    toggleModal(true);
                }, 1800);
            })
            .catch(error => {
                resetBotonPassword();

                let mensajeError = 'Error al comunicarse con el servidor.';

                if (error.response) {
                    const data = error.response.data || {};
                    const status = error.response.status;

                    // 1. Prioridad: errores de validación (422) o mensaje del backend
                    if (data.errors || data.errores) {
                        mensajeError = Object.values(data.errors || data.errores).flat().join(' ');
                    } else if (data.error) {
                        mensajeError = data.error;
                    } else if (data.message) {
                        mensajeError = data.message;
                    // 2. Si el backend no manda mensaje, según el código HTTP
                    } else if (status === 404) {
                        mensajeError = 'El usuario no existe en el sistema.';
                    } else if (status === 422) {
                        mensajeError = 'Datos inválidos o incompletos.';
                    }
                }

                mostrarErrorPassword(mensajeError);
            });
    });
</script>