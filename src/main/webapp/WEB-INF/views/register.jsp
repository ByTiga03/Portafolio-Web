<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Registro | Portafolio Académico</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<main class="auth-page">
    <div class="auth-box">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <a class="brand" href="${pageContext.request.contextPath}/portafolio">
                <span class="brand-mark">PA</span>
                <span>Portafolio</span>
            </a>
            <button type="button" class="button-secondary theme-toggle" id="themeToggle" aria-label="Cambiar tema">
                <i class="bi bi-sun-fill" id="themeIcon"></i>
                <span id="themeLabel">Modo claro</span>
            </button>
        </div>

        <div class="section-label">Registro</div>
        <h1>Crear cuenta</h1>
        <p class="auth-intro">
            El portafolio es público para docentes y visitantes.
            El panel de publicación está reservado al administrador.
        </p>

        <c:if test="${not empty message}">
            <div class="form-success">
                <i class="bi bi-check-circle"></i> <c:out value="${message}"/>
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="form-error">
                <i class="bi bi-exclamation-circle"></i> <c:out value="${error}"/>
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/registro" class="auth-form" id="registerForm">
            <label class="field">
                Correo
                <input type="email" name="email" placeholder="correo@dominio.com" required>
            </label>

            <label class="field">
                Contraseña
                <input type="password" name="password" placeholder="Mínimo 6 caracteres" minlength="6" required>
            </label>

            <button class="button-primary" type="submit">Registrarse <i class="bi bi-arrow-right"></i></button>
        </form>

        <a class="button-secondary auth-back" href="${pageContext.request.contextPath}/login">
            Ir al login
        </a>
        <a class="button-secondary auth-back" href="${pageContext.request.contextPath}/portafolio">
            Volver al portafolio
        </a>
    </div>
</main>

<script>
document.getElementById('registerForm').addEventListener('submit', function (event) {
    const email = this.querySelector('input[name="email"]').value.trim();
    const password = this.querySelector('input[name="password"]').value.trim();

    if (!email || !email.includes('@')) {
        event.preventDefault();
        alert('Por favor ingresa un correo válido');
        return;
    }

    if (password.length < 6) {
        event.preventDefault();
        alert('La contraseña debe tener al menos 6 caracteres');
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