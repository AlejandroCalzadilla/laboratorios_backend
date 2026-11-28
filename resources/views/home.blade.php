<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>LabFICCT | Home</title>
    <link rel="icon" type="image/svg+xml" href="{{ asset('images/home_cliniq.svg') }}">
    <link rel="stylesheet" href="{{ asset('css/home.css') }}">
    <link rel="stylesheet" href="{{ asset('css/login.css') }}">

    <!-- Axios para los modales de login y cambiar contraseña -->
    <script src="https://cdn.jsdelivr.net/npm/axios/dist/axios.min.js"></script>

    <style>
        .hidden { display: none !important; }
        .modal-overlay.is-active { display: flex; }
    </style>
</head>
<body>

<div class="home-wrapper">
    <nav class="navbar-home">
        <div class="navbar-brand">
            <img src="{{ asset('images/home_cliniq.svg') }}" alt="Logo LabFICCT" class="navbar-logo-img">
            <span class="navbar-logo-text">LabFICCT</span>
        </div>
        <button class="btn-nav-primary" onclick="toggleModal(true)">Iniciar sesión</button>
    </nav>

    <main class="hero-section">
        <!-- Columna izquierda: textos -->
        <div class="hero-content">
            <span class="hero-subtitle">EL CONTROL DE TUS ESPACIOS EN UN SOLO LUGAR</span>
            <h1 class="hero-title">¡Toma el control de los laboratorios con la mejor gestión!</h1>

            <p class="hero-desc">
                La optimización de los laboratorios de cómputo es fundamental para el desarrollo académico.
                <strong>LabFICCT</strong> centraliza la planificación semestral, la administración jerárquica de usuarios y el mapeo exhaustivo de la carga horaria y disponibilidad de espacios.
            </p>

            <p class="hero-desc">
                Elimina el conflicto en salas de cómputo con nuestro motor inteligente de reservas y validación de cruces en tiempo real. Además, gestiona el inventario de equipamiento, registra incidencias de hardware y lleva el seguimiento estricto de objetos encontrados dentro de los ambientes.
            </p>

            <p class="hero-desc">
                Garantiza un control administrativo riguroso mediante la supervisión de asistencia de auxiliares, resolución de permutas temporales con comunicación interna, y generación automatizada de reportes estadísticos e históricos de uso y mantenimiento.
            </p>

            <button class="btn-hero-action" onclick="toggleModal(true)">
                Iniciar sesión rápido
            </button>
        </div>

        <!-- Columna derecha: imagen genérica (luego pon tu imagen en public/images/hero-lab.jpg) -->
        <div class="hero-visuals">
            <img src="{{ asset('images/hero-lab.jpg') }}"
                 alt="Plataforma LabFICCT"
                 class="hero-image"
                 onerror="this.onerror=null; this.src='https://placehold.co/720x480/e2e8f0/64748b?text=Tu+imagen+aqu%C3%AD';">
        </div>
    </main>
</div>

<!-- Modal de login -->
@include('login')

<!-- Modal de cambiar contraseña -->
@include('cambiarPassword')

</body>
</html>