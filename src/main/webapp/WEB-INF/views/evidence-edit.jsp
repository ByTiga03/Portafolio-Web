<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Editar Semana ${entrega.numeroSemana} | Portafolio Académico</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<nav class="site-nav is-scrolled">
    <div class="container nav-inner">
        <a class="brand" href="${pageContext.request.contextPath}/admin">
            <span class="brand-mark">PA</span>
            <span>Editar entrega</span>
        </a>
        <div class="hero-actions">
            <button type="button" class="button-secondary theme-toggle" id="themeToggle" aria-label="Cambiar tema">
                <i class="bi bi-sun-fill" id="themeIcon"></i>
                <span id="themeLabel">Modo claro</span>
            </button>
            <a class="button-secondary" href="${pageContext.request.contextPath}/admin">
                <i class="bi bi-arrow-left"></i> Volver al panel
            </a>
        </div>
    </div>
</nav>

<main class="backed-page">
    <div class="container">
        <div class="section-label">Semana <c:out value="${entrega.numeroSemana}"/></div>
        <h1>Actualizar entrega.</h1>
        <p class="backed-intro">Modifica los datos de la entrega o administra las evidencias de esta semana.</p>

        <section class="upload-panel edit-panel">
            <form method="post" action="${pageContext.request.contextPath}/admin/semana/${entrega.numeroSemana}" enctype="multipart/form-data" class="auth-form">
                <label class="field">
                    Título de la entrega
                    <input type="text" name="titulo" value="${entrega.titulo}" required>
                </label>

                <label class="field">
                    Estado
                    <select name="estado">
                        <option value="Pendiente" ${entrega.estado == 'Pendiente' ? 'selected' : ''}>Pendiente</option>
                        <option value="En proceso" ${entrega.estado == 'En proceso' ? 'selected' : ''}>En proceso</option>
                        <option value="Completada" ${entrega.estado == 'Completada' ? 'selected' : ''}>Completada</option>
                    </select>
                </label>

                <label class="field">
                    Enlace externo (opcional)
                    <input type="url" name="enlaceExterno" value="${entrega.enlaceExterno}" placeholder="https://...">
                </label>

                <label class="field">
                    Archivos adicionales (opcional)
                    <input type="file" name="files" multiple accept=".pdf,.doc,.docx,.txt,.png,.jpg,.jpeg,.gif,.svg,.zip,.apk">
                </label>

                <div class="edit-actions">
                    <button class="button-primary" type="submit"><i class="bi bi-save"></i> Guardar cambios</button>
                    <a class="button-secondary" href="${pageContext.request.contextPath}/portafolio?semana=${entrega.numeroSemana}#evidencias">
                        <i class="bi bi-eye"></i> Ver semana
                    </a>
                </div>
            </form>
        </section>

        <section class="upload-panel current-files-panel">
            <h2><i class="bi bi-folder2-open"></i> Evidencias registradas</h2>
            <c:choose>
                <c:when test="${empty evidencias}">
                    <p class="empty-state">No hay evidencias registradas para esta semana.</p>
                </c:when>
                <c:otherwise>
                    <div class="file-list">
                        <c:forEach items="${evidencias}" var="ev">
                            <div class="file-item">
                                <i class="bi bi-file-earmark"></i>
                                <div>
                                    <c:choose>
                                        <c:when test="${not empty ev.urlEvidencia}">
                                            <a href="${ev.urlEvidencia}" target="_blank" rel="noopener noreferrer">
                                                <strong><c:out value="${ev.nombreArchivo}"/></strong>
                                            </a>
                                        </c:when>
                                        <c:otherwise>
                                            <strong><c:out value="${ev.nombreArchivo}"/></strong>
                                        </c:otherwise>
                                    </c:choose>
                                    <small><c:out value="${ev.tipoArchivo}"/></small>
                                </div>
                                <form method="post" action="${pageContext.request.contextPath}/admin/evidencia/eliminar/${ev.id}"
                                      onsubmit="return confirm('¿Eliminar esta evidencia?');">
                                    <button class="delete-action" type="submit" title="Eliminar evidencia" aria-label="Eliminar evidencia">
                                        <i class="bi bi-trash"></i>
                                    </button>
                                </form>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </section>
    </div>
</main>

<script>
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