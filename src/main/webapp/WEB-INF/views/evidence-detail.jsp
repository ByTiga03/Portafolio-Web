<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Semana ${semanaSeleccionada} | Portafolio Académico</title>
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
            <a class="button-secondary" href="${pageContext.request.contextPath}/portafolio?semana=${semanaSeleccionada}#evidencias">
                <i class="bi bi-arrow-left"></i> Volver a evidencias
            </a>
        </div>
    </div>
</nav>

<main class="evidence-detail">
    <div class="container">
        <div class="section-label">Semana <c:out value="${semanaSeleccionada}"/></div>

        <div class="detail-heading">
            <div>
                <c:if test="${not empty entrega}">
                    <span class="status"><c:out value="${entrega.estado}"/></span>
                    <h1><c:out value="${entrega.titulo}"/></h1>
                </c:if>
                <c:if test="${empty entrega}">
                    <h1>Detalle de evidencias</h1>
                </c:if>
            </div>
        </div>

        <div class="detail-layout">
            <section class="evidence-document">
                <h2>Evidencias registradas</h2>
                <c:choose>
                    <c:when test="${empty evidencias}">
                        <p class="empty-state">
                            <i class="bi bi-info-circle"></i>
                            No hay evidencias registradas para esta semana todavía.
                        </p>
                    </c:when>
                    <c:otherwise>
                        <c:forEach items="${evidencias}" var="ev">
                            <div class="file-item">
                                <i class="bi bi-file-earmark-check"></i>
                                <div>
                                    <strong><c:out value="${ev.nombreArchivo}"/></strong>
                                    <small><c:out value="${ev.tipoArchivo}"/></small>
                                </div>
                                <div class="file-actions">
                                    <c:if test="${not empty ev.urlEvidencia}">
                                        <a class="mini-action" href="${ev.urlEvidencia}" target="_blank" rel="noopener noreferrer">
                                            <i class="bi bi-box-arrow-up-right"></i> Abrir
                                        </a>
                                    </c:if>
                                </div>
                            </div>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </section>
        </div>
    </div>
</main>

<footer>
    <div class="container footer-inner">
        <span>Portafolio Académico · Jakarta EE 11</span>
        <a href="${pageContext.request.contextPath}/portafolio">Volver al inicio</a>
    </div>
</footer>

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