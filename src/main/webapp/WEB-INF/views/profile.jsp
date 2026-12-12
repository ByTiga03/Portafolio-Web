<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Perfil | Portafolio Académico</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<nav class="site-nav is-scrolled">
    <div class="container nav-inner">
        <a class="brand" href="${pageContext.request.contextPath}/portafolio">
            <span class="brand-mark">PA</span>
            <span>Portafolio</span>
        </a>
        <div class="hero-actions">
            <button type="button" class="button-secondary theme-toggle" id="themeToggle" aria-label="Cambiar tema">
                <i class="bi bi-sun-fill" id="themeIcon"></i>
                <span id="themeLabel">Modo claro</span>
            </button>
            <a class="button-secondary" href="${pageContext.request.contextPath}/portafolio#evidencias">
                Evidencias
            </a>
            <a class="button-secondary" href="${pageContext.request.contextPath}/logout">
                <i class="bi bi-box-arrow-right"></i> Cerrar sesión
            </a>
        </div>
    </div>
</nav>

<main class="profile-page">
    <div class="container profile-shell">
        <section class="profile-card">
            <form method="post" action="${pageContext.request.contextPath}/perfil" class="profile-form" id="profileForm">
                <div class="profile-header">
                    <div class="profile-heading">
                        <div class="section-label">Perfil de usuario</div>
                        <h1><c:out value="${not empty perfil.nombre ? perfil.nombre : 'Perfil Académico'}"/></h1>
                        <p class="profile-email"><c:out value="${perfil.email}"/></p>
                    </div>
                </div>

                <c:if test="${not empty error}">
                    <div class="form-error"><c:out value="${error}"/></div>
                </c:if>
                <c:if test="${not empty message}">
                    <div class="form-success"><c:out value="${message}"/></div>
                </c:if>

                <label class="field">
                    Nombre
                    <input type="text" name="nombre" value="${perfil.nombre}" placeholder="Tu nombre">
                </label>

                <label class="field">
                    Correo
                    <input type="email" name="email" value="${perfil.email}" placeholder="correo@dominio.com">
                </label>

                <label class="field">
                    Título / Especialidad
                    <input type="text" name="titulo" value="${perfil.titulo}" placeholder="Diseño y Programación Web">
                </label>

                <label class="field">
                    Ubicación
                    <input type="text" name="ubicacion" value="${perfil.ubicacion}" placeholder="Ciudad / País">
                </label>

                <label class="field">
                    Biografía
                    <textarea name="biografia" placeholder="Describe tu enfoque académico o profesional">${perfil.biografia}</textarea>
                </label>

                <button class="button-primary" type="submit">
                    <i class="bi bi-check-circle"></i> Guardar cambios
                </button>
            </form>

            <a class="button-secondary" href="${pageContext.request.contextPath}/portafolio">
                <i class="bi bi-arrow-left"></i> Volver al portafolio
            </a>
        </section>
    </div>
</main>

<script>
document.getElementById('profileForm').addEventListener('submit', function (event) {
    const nombre = this.querySelector('input[name="nombre"]').value.trim();
    const email = this.querySelector('input[name="email"]').value.trim();

    if (!nombre) {
        event.preventDefault();
        alert('Por favor ingresa un nombre');
        return;
    }
    if (!email || !email.includes('@')) {
        event.preventDefault();
        alert('Por favor ingresa un correo válido');
    }
});

(function () {
    const STORAGE_KEY = 'portafolio_theme';
    const root = document.documentElement;
    const btn = document.getElementById('themeToggle');
    const icon = document.getElementById('themeIcon');
    const label = document.getElementById('themeLabel');

    function applyTheme(theme) {
        if (theme === 'light') {
            root.setAttribute('data-theme', 'light');
            if (icon) icon.className = 'bi bi-moon-stars-fill';
            if (label) label.textContent = 'Dark obsidian';
        } else {
            root.removeAttribute('data-theme');
            if (icon) icon.className = 'bi bi-sun-fill';
            if (label) label.textContent = 'Modo claro';
        }
    }

    applyTheme(localStorage.getItem(STORAGE_KEY) || 'dark');
    if (btn) {
        btn.addEventListener('click', function () {
            const next = root.getAttribute('data-theme') === 'light' ? 'dark' : 'light';
            localStorage.setItem(STORAGE_KEY, next);
            applyTheme(next);
        });
    }
})();
</script>
</body>
</html>