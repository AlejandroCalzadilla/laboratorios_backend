<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>LabFICCT | Inicio</title>
    <link rel="icon" type="image/svg+xml" href="{{ asset('images/home_cliniq.svg') }}">
    <link rel="stylesheet" href="{{ asset('css/dashboard.css') }}">

    <!-- Estilos comunes y de cada módulo -->
    <link rel="stylesheet" href="{{ asset('css/modulos/comun.css') }}">
    <link rel="stylesheet" href="{{ asset('css/modulos/inicio.css') }}">
    <link rel="stylesheet" href="{{ asset('css/modulos/usuarios.css') }}">
    <link rel="stylesheet" href="{{ asset('css/modulos/semestre.css') }}">
    <link rel="stylesheet" href="{{ asset('css/modulos/horarios.css') }}">
    <link rel="stylesheet" href="{{ asset('css/modulos/reservas.css') }}">
    <link rel="stylesheet" href="{{ asset('css/modulos/permutas.css') }}">
    <link rel="stylesheet" href="{{ asset('css/modulos/inventario.css') }}">
    <link rel="stylesheet" href="{{ asset('css/modulos/reportes.css') }}">
    <link rel="stylesheet" href="{{ asset('css/modulos/perfil.css') }}">
</head>
<body>

<div class="dashboard-container">
    <!-- NAVBAR -->
    <nav class="navbar-dashboard" id="navbarDashboard">
        <!-- Logo + rol principal -->
        <div class="navbar-logo">
            <img src="{{ asset('images/home_cliniq.svg') }}" alt="Logo LabFICCT">
            <span class="logo-text">LabFICCT</span>
            <span class="logo-role" id="user-rol-logo"></span>
        </div>

        <!-- Menú central: cada opción es independiente.
             data-roles = roles que pueden ver la opción (según la matriz de casos de uso) -->
        <div class="navbar-menu">
            <a href="#inicio"     class="nav-item active hidden" data-view="inicio"     data-roles="Decano,Director,Encargado,Auxiliar">Inicio</a>
            <a href="#usuarios"   class="nav-item hidden"        data-view="usuarios"   data-roles="Decano,Director,Encargado">Usuarios</a>
            <a href="#semestre"   class="nav-item hidden"        data-view="semestre"   data-roles="Decano,Director">Semestre</a>
            <a href="#horarios"   class="nav-item hidden"        data-view="horarios"   data-roles="Decano,Director,Encargado,Auxiliar">Horarios</a>
            <a href="#reservas"   class="nav-item hidden"        data-view="reservas"   data-roles="Decano,Director,Encargado,Auxiliar">Reservas</a>
            <a href="#permutas"   class="nav-item hidden"        data-view="permutas"   data-roles="Decano,Director,Encargado,Auxiliar">Permutas</a>
            <a href="#inventario" class="nav-item hidden"        data-view="inventario" data-roles="Decano,Director,Encargado,Auxiliar">Inventario</a>
            <a href="#reportes"   class="nav-item hidden"        data-view="reportes"   data-roles="Decano,Director,Encargado">Reportes</a>
            <a href="#perfil"     class="nav-item hidden"        data-view="perfil"     data-roles="Decano,Director,Encargado,Auxiliar">Perfil</a>
        </div>

        <!-- Log out + perfil -->
        <div class="navbar-right">
            <form method="POST" action="{{ route('logout') }}" class="logout-form" onsubmit="limpiarSesion()">
                @csrf
                <button type="submit" class="btn-logout">Log Out</button>
            </form>

            <div class="user-info" data-go-view="perfil">
                <b id="user-nombre">Cargando...</b>
                <small id="user-email"></small>
            </div>

            <img id="user-foto" class="user-avatar" alt="Foto de perfil" data-go-view="perfil">
        </div>
    </nav>

    <!-- CONTENIDO: cada módulo es una vista independiente -->
    <main class="dashboard-content">
        @include('modulos.inicio')
        @include('modulos.usuarios')
        @include('modulos.semestre')
        @include('modulos.horarios')
        @include('modulos.reservas')
        @include('modulos.permutas')
        @include('modulos.inventario')
        @include('modulos.reportes')
        @include('modulos.perfil')
    </main>
</div>

<!-- 1. IMPORTAR AXIOS AQUÍ (antes de tu authService.js) -->
<script src="https://cdn.jsdelivr.net/npm/axios/dist/axios.min.js"></script>

<!-- 2. TU SERVICIO -->
<script src="{{ asset('js/services/authService.js') }}"></script>

<script>
    // Limpia los datos guardados en el navegador (funciona con cualquiera de los dos nombres)
    function limpiarSesion() {
        if (typeof AuthService.logoutLocal === 'function') {
            AuthService.logoutLocal();
        } else if (typeof AuthService.logout === 'function') {
            AuthService.logout();
        } else {
            localStorage.removeItem('labficct_usuario');
        }
    }

    document.addEventListener('DOMContentLoaded', () => {

        // ===== 1. LEER USUARIO DESDE LOCALSTORAGE =====
        let usuario = null;
        try {
            usuario = JSON.parse(localStorage.getItem('labficct_usuario'));
        } catch (e) {}

        if (!usuario) {
            window.location.href = '/';
            return;
        }

        // Roles: [{ nombre, es_principal }]
        const rawRoles = Array.isArray(usuario.roles) ? usuario.roles : [];
        const roles = rawRoles.map(r => r.nombre);
        const principal = rawRoles.find(r => r.es_principal) || rawRoles[0];
        const rolPrincipal = principal ? principal.nombre : 'Usuario';

        // Solo estos roles pueden ver el dashboard
        const ROLES_PERMITIDOS = ['Decano', 'Director', 'Encargado', 'Auxiliar'];
        if (!roles.some(r => ROLES_PERMITIDOS.includes(r))) {
            limpiarSesion();
            window.location.href = '/';
            return;
        }

        // ===== 2. NOMBRE, EMAIL Y ROL =====
        const nombreCompleto = [usuario.nombres, usuario.apellido_p, usuario.apellido_m].filter(Boolean).join(' ');
        document.getElementById('user-nombre').textContent = nombreCompleto;
        document.getElementById('user-email').textContent = usuario.email || '';
        document.getElementById('user-rol-logo').textContent = rolPrincipal;
        document.getElementById('user-rol-inicio').textContent = rolPrincipal;
        document.getElementById('user-nombre-inicio').textContent = usuario.nombres || nombreCompleto;

        // ===== 3. FOTO DE PERFIL (base64) O GENÉRICA =====
        const svgGenerico = `
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100">
                <rect width="100" height="100" fill="#dbe7fd"/>
                <circle cx="50" cy="38" r="18" fill="#2563eb"/>
                <path d="M14 100c0-22 16-36 36-36s36 14 36 36z" fill="#2563eb"/>
            </svg>`;
        const fotoGenerica = 'data:image/svg+xml;utf8,' + encodeURIComponent(svgGenerico);

        let fotoSrc = fotoGenerica;
        if (usuario.foto) {
            fotoSrc = usuario.foto.startsWith('data:')
                ? usuario.foto
                : 'data:image/jpeg;base64,' + usuario.foto;
        }

        const imgFoto = document.getElementById('user-foto');
        imgFoto.src = fotoSrc;
        imgFoto.onerror = () => { imgFoto.onerror = null; imgFoto.src = fotoGenerica; };

        // ===== 4. NIVEL DE ACCESO POR MÓDULO (matriz de casos de uso) =====
        // Rol que no aparece = sin acceso
        const PERMISOS = {
            usuarios:   { Decano: 'Total', Director: 'Encargados y Auxiliares', Encargado: 'Auxiliares' },
            semestre:   { Decano: 'Aceptar y consultar', Director: 'Total' },
            horarios:   { Decano: 'Aceptar y consultar', Director: 'Total', Encargado: 'Consulta', Auxiliar: 'Consulta' },
            reservas:   { Decano: 'Consulta', Director: 'Consulta', Encargado: 'Consulta', Auxiliar: 'Total' },
            permutas:   { Decano: 'Consulta', Director: 'Consulta', Encargado: 'Total', Auxiliar: 'Consulta' },
            inventario: { Decano: 'Consulta', Director: 'Consulta', Encargado: 'Consulta', Auxiliar: 'Total' },
            reportes:   { Decano: 'Total', Director: 'Encargados y Auxiliares', Encargado: 'Auxiliares' }
        };

        const tieneAcceso = el => {
            const permitidos = (el.dataset.roles || '').split(',').map(s => s.trim());
            return permitidos.some(r => roles.includes(r));
        };

        // ===== 5. MENÚ Y VISTAS SEGÚN ROLES =====
        document.querySelectorAll('.navbar-menu .nav-item[data-roles]').forEach(item => {
            if (tieneAcceso(item)) item.classList.remove('hidden');
        });

        // Elimina las vistas a las que el rol no tiene acceso
        document.querySelectorAll('.view-section[data-roles]').forEach(sec => {
            if (!tieneAcceso(sec)) sec.remove();
        });

        // Quita de Inicio los accesos rápidos a los que el rol no tiene acceso
        document.querySelectorAll('.acceso-rapido[data-roles]').forEach(card => {
            if (!tieneAcceso(card)) card.remove();
        });

        // Muestra el nivel de acceso del usuario en cada módulo
        document.querySelectorAll('.badge-acceso[data-modulo]').forEach(badge => {
            const mapa = PERMISOS[badge.dataset.modulo] || {};
            const nivel = mapa[rolPrincipal] || roles.map(r => mapa[r]).find(Boolean);
            if (nivel) badge.textContent = 'Acceso: ' + nivel;
        });

        // ===== 6. CAMBIO ENTRE VISTAS (SPA) =====
        // Nombre que se muestra en la pestaña del navegador
        const TITULOS = {
            inicio: 'Inicio',
            usuarios: 'Usuarios',
            semestre: 'Semestre',
            horarios: 'Horarios',
            reservas: 'Reservas',
            permutas: 'Permutas',
            inventario: 'Inventario',
            reportes: 'Reportes',
            perfil: 'Perfil'
        };

        function mostrarVista(nombre) {
            const seccion = document.getElementById(`view-${nombre}`);
            if (!seccion) return false;   // no existe o el rol no tiene acceso

            document.querySelectorAll('.view-section').forEach(s => s.classList.remove('active'));
            seccion.classList.add('active');

            document.querySelectorAll('.navbar-menu .nav-item').forEach(el => {
                el.classList.toggle('active', el.dataset.view === nombre);
            });

            history.replaceState(null, '', '#' + nombre);
            document.title = 'LabFICCT | ' + (TITULOS[nombre] || nombre);
            return true;
        }

        // Clic en opciones del menú, y en nombre/foto (llevan a Perfil)
        document.querySelectorAll('[data-view], [data-go-view]').forEach(item => {
            item.addEventListener('click', (e) => {
                e.preventDefault();
                mostrarVista(item.dataset.view || item.dataset.goView);
            });
        });

        // Vista inicial: la del hash de la URL (si tiene acceso) o Inicio
        const inicial = location.hash.replace('#', '');
        if (!inicial || !mostrarVista(inicial)) mostrarVista('inicio');
    });
</script>
</body>
</html>