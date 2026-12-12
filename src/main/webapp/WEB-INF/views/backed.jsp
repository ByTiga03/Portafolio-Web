<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Panel Administrador | Portafolio Académico</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<nav class="site-nav is-scrolled">
    <div class="container nav-inner">
        <a class="brand" href="${pageContext.request.contextPath}/portafolio">
            <span class="brand-mark">PA</span>
            <span>Panel privado</span>
        </a>
        <div class="hero-actions">
            <button type="button" class="button-secondary theme-toggle" id="themeToggle" aria-label="Cambiar tema">
                <i class="bi bi-sun-fill" id="themeIcon"></i>
                <span id="themeLabel">Modo claro</span>
            </button>
            <a class="button-secondary" href="${pageContext.request.contextPath}/logout">
                <i class="bi bi-box-arrow-right"></i> Salir
            </a>
            <a class="button-primary" href="${pageContext.request.contextPath}/portafolio">
                <i class="bi bi-eye"></i> Ver portafolio
            </a>
        </div>
    </div>
</nav>

<main class="backed-page">
    <div class="container">
        <div class="section-label">Panel del administrador</div>
        <h1>Publicar evidencias.</h1>
        <p class="backed-intro">
            Gestiona las entregas y evidencias de las semanas 1 a 16 en el portafolio público.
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

        <div class="upload-grid">
            <section class="upload-panel">
                <h2><i class="bi bi-cloud-upload"></i> Subir evidencia</h2>
                <p class="panel-description">
                    Selecciona la semana y carga uno o varios archivos para registrar la evidencia.
                </p>

                <form method="post" action="${pageContext.request.contextPath}/admin/subir" enctype="multipart/form-data" class="auth-form">
                    <label class="field">
                        Semana
                        <select name="semana" required>
                            <option value="">-- Selecciona una semana --</option>
                            <c:forEach items="${semanas}" var="sem">
                                <option value="${sem.numeroSemana}">
                                    <c:out value="${not empty sem.codigoSemana ? sem.codigoSemana : sem.numeroSemana}"/>
                                </option>
                            </c:forEach>
                        </select>
                    </label>

                    <label class="field">
                        Título / Referencia
                        <input type="text" name="titulo" placeholder="Ej: Avance de arquitectura web" required>
                    </label>

                    <label class="field">
                        Archivos
                        <input type="file" name="files" multiple
                               accept=".pdf,.doc,.docx,.txt,.png,.jpg,.jpeg,.gif,.svg,.zip,.apk" required>
                        <small>Formatos permitidos: PDF, DOC, DOCX, TXT, PNG, JPG, JPEG, SVG, GIF, ZIP y APK.</small>
                    </label>

                    <button class="button-primary" type="submit">
                        <i class="bi bi-upload"></i> Publicar archivo
                    </button>
                </form>
            </section>

            <section class="upload-panel">
                <h2><i class="bi bi-link-45deg"></i> Agregar enlace</h2>
                <p class="panel-description">Publica un enlace a un repositorio, presentación o recurso externo.</p>

                <form method="post" action="${pageContext.request.contextPath}/admin/enlace" class="auth-form">
                    <label class="field">
                        Semana
                        <select name="semana" required>
                            <option value="">-- Selecciona una semana --</option>
                            <c:forEach items="${semanas}" var="sem">
                                <option value="${sem.numeroSemana}">
                                    <c:out value="${not empty sem.codigoSemana ? sem.codigoSemana : sem.numeroSemana}"/>
                                </option>
                            </c:forEach>
                        </select>
                    </label>

                    <label class="field">
                        Nombre del enlace
                        <input type="text" name="nombre" placeholder="Ej: Repositorio GitHub, Presentación PDF" required>
                    </label>

                    <label class="field">
                        URL del enlace
                        <input type="url" name="url" placeholder="https://ejemplo.com/recurso" required>
                    </label>

                    <button class="button-primary" type="submit">
                        <i class="bi bi-link-45deg"></i> Publicar enlace
                    </button>
                </form>
            </section>
        </div>

        <section class="upload-panel week-manager">
            <h2><i class="bi bi-pencil-square"></i> Actualizar entregas por semana</h2>
            <p class="panel-description">Revisa o edita la entrega y evidencias de una semana específica.</p>
            <div class="week-actions-grid">
                <c:forEach items="${semanas}" var="sem">
                    <a class="mini-action" href="${pageContext.request.contextPath}/admin/semana/${sem.numeroSemana}">
                        <i class="bi bi-pencil"></i> Semana <fmt:formatNumber value="${sem.numeroSemana}" minIntegerDigits="2" groupingUsed="false"/>
                    </a>
                </c:forEach>
            </div>
        </section>
    </div>
</main>

<script>
document.querySelectorAll('form').forEach(form => {
    form.addEventListener('submit', function (event) {
        const weekSelect = this.querySelector('select[name="semana"]');
        const fileInput = this.querySelector('input[type="file"]');
        const urlInput = this.querySelector('input[type="url"]');

        if (weekSelect && !weekSelect.value) {
            event.preventDefault();
            alert('Por favor selecciona una semana');
            return;
        }
        if (fileInput && fileInput.files.length === 0) {
            event.preventDefault();
            alert('Por favor selecciona al menos un archivo');
            return;
        }
        if (urlInput && !urlInput.value.trim()) {
            event.preventDefault();
            alert('Por favor ingresa una URL válida');
        }
    });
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