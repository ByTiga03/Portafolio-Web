<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${not empty perfil.nombre ? perfil.nombre : 'Portafolio Académico'}"/></title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<nav class="site-nav is-scrolled">
    <div class="container nav-inner">
        <a class="brand" href="#inicio">
            <span class="brand-mark">PA</span>
            <span>Portafolio</span>
        </a>
        <div class="nav-links">
            <a href="#sobre-mi">Sobre mí</a>
            <a href="#habilidades">Habilidades</a>
            <a href="#evidencias">Evidencias</a>
            <a href="#proyectos">Proyectos</a>
            <a href="#contacto">Contacto</a>
        </div>
        <div class="hero-actions">
            <button type="button" class="button-secondary theme-toggle" id="themeToggle" aria-label="Cambiar tema">
                <i class="bi bi-sun-fill" id="themeIcon"></i>
                <span id="themeLabel">Modo claro</span>
            </button>
            <a class="nav-cta" href="#contacto">Hablemos <i class="bi bi-arrow-up-right"></i></a>
        </div>
    </div>
</nav>

<main>
    <c:if test="${not empty errorDb}">
        <div class="container mt-4">
            <div class="form-error"><i class="bi bi-exclamation-circle"></i> <c:out value="${errorDb}"/></div>
        </div>
    </c:if>

    <section class="hero" id="inicio">
        <div class="container hero-grid">
            <div>
                <div class="eyebrow"><c:out value="${not empty perfil.titulo ? perfil.titulo : 'Diseño y Programación Web'}"/></div>
                <h1 class="hero-title">
                    Portafolio de <span class="accent-text"><c:out value="${not empty perfil.nombre ? perfil.nombre : 'Estudiante'}"/></span>
                </h1>
                <p class="hero-copy">
                    <c:out value="${not empty perfil.biografia ? perfil.biografia : 'Registro semanal de evidencias, proyectos y aprendizaje en desarrollo web.'}"/>
                </p>
                <div class="hero-actions">
                    <a class="button-primary" href="#evidencias">Ver evidencias <i class="bi bi-arrow-down-right"></i></a>
                    <a class="button-secondary" href="#proyectos">Explorar proyectos</a>
                    <c:if test="${not empty perfil.urlCv}">
                        <a class="button-secondary" href="${perfil.urlCv}" target="_blank" rel="noopener noreferrer">
                            <i class="bi bi-file-earmark-person"></i> CV
                        </a>
                    </c:if>
                </div>
            </div>
        </div>
    </section>

    <section class="section" id="sobre-mi">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">01 / Perfil</div>
                    <h2>Información<br>académica.</h2>
                </div>
                <p>
                    <c:if test="${not empty perfil.ubicacion}"><i class="bi bi-geo-alt"></i> <c:out value="${perfil.ubicacion}"/> · </c:if>
                    <c:if test="${not empty perfil.email}"><i class="bi bi-envelope"></i> <c:out value="${perfil.email}"/></c:if>
                </p>
            </div>
            <div class="about-grid">
                <p class="about-lead"><c:out value="${perfil.biografia}"/></p>
            </div>
        </div>
    </section>

    <section class="section" id="habilidades">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">02 / Capacidades</div>
                    <h2>Habilidades<br>técnicas.</h2>
                </div>
            </div>
            <div class="skill-grid">
                <c:forEach items="${habilidades}" var="hab">
                    <div class="skill">
                        <i class="bi bi-code-slash"></i>
                        <div>
                            <strong><c:out value="${hab.nombre}"/></strong>
                            <small class="d-block"><c:out value="${hab.categoria}"/> · <c:out value="${hab.nivel}"/></small>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <section class="section" id="evidencias">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">03 / Semanas 1–16</div>
                    <h2>Evidencias por<br>semana.</h2>
                </div>
                <p>Selecciona una semana para consultar sus entregas y evidencias registradas.</p>
            </div>

            <div class="filter-row mb-4">
                <c:forEach items="${semanas}" var="sem">
                    <a class="filter ${sem.numeroSemana == semanaSeleccionada ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/portafolio?semana=${sem.numeroSemana}#evidencias">
                        <c:out value="${not empty sem.codigoSemana ? sem.codigoSemana : sem.numeroSemana}"/>
                    </a>
                </c:forEach>
            </div>

            <div class="evidence-grid">
                <c:choose>
                    <c:when test="${empty evidencias}">
                        <p class="empty-state">No hay evidencias registradas para la semana <c:out value="${semanaSeleccionada}"/>.</p>
                    </c:when>
                    <c:otherwise>
                        <c:forEach items="${evidencias}" var="ev">
                            <article class="evidence-card">
                                <div class="evidence-body">
                                    <span class="week-tag">Semana <c:out value="${ev.numeroSemana}"/></span>
                                    <h3><c:out value="${ev.nombreArchivo}"/></h3>
                                    <p>Tipo: <c:out value="${ev.tipoArchivo}"/></p>
                                    <c:if test="${not empty ev.urlEvidencia}">
                                        <a class="evidence-link" href="${ev.urlEvidencia}" target="_blank" rel="noopener noreferrer">
                                            Abrir evidencia <i class="bi bi-arrow-up-right"></i>
                                        </a>
                                    </c:if>
                                </div>
                            </article>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </section>

    <section class="section" id="proyectos">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">04 / Proyectos</div>
                    <h2>Proyectos<br>desarrollados.</h2>
                </div>
            </div>
            <div class="project-grid">
                <c:forEach items="${proyectos}" var="proy">
                    <article class="project">
                        <c:if test="${not empty proy.imagenDestacada}">
                            <img src="${proy.imagenDestacada}" alt="<c:out value='${proy.titulo}'/>">
                        </c:if>
                        <div class="project-content">
                            <h3><c:out value="${proy.titulo}"/></h3>
                            <p><c:out value="${proy.descripcionCorta}"/></p>
                            <div class="chips">
                                <c:forEach items="${proy.habilidades}" var="h">
                                    <span class="chip"><c:out value="${h.nombre}"/></span>
                                </c:forEach>
                            </div>
                            <div class="mt-2">
                                <c:if test="${not empty proy.urlDemo}">
                                    <a class="evidence-link" href="${proy.urlDemo}" target="_blank" rel="noopener noreferrer">Demo <i class="bi bi-arrow-up-right"></i></a>
                                </c:if>
                                <c:if test="${not empty proy.urlGithub}">
                                    <a class="evidence-link ms-3" href="${proy.urlGithub}" target="_blank" rel="noopener noreferrer">GitHub <i class="bi bi-github"></i></a>
                                </c:if>
                            </div>
                        </div>
                    </article>
                </c:forEach>
            </div>
        </div>
    </section>

    <section class="section" id="contacto">
        <div class="container contact-grid">
            <div class="contact-details">
                <div class="section-label">05 / Contacto</div>
                <h2>Envíame un<br>mensaje.</h2>
                <c:if test="${not empty sessionScope.flashSuccess}">
                    <div class="form-success"><i class="bi bi-check-circle"></i> <c:out value="${sessionScope.flashSuccess}"/></div>
                    <c:remove var="flashSuccess" scope="session"/>
                </c:if>
                <c:if test="${not empty sessionScope.flashError}">
                    <div class="form-error"><i class="bi bi-exclamation-circle"></i> <c:out value="${sessionScope.flashError}"/></div>
                    <c:remove var="flashError" scope="session"/>
                </c:if>
            </div>

            <form class="contact-form" action="${pageContext.request.contextPath}/portafolio" method="post">
                <input type="hidden" name="semana" value="${semanaSeleccionada}">
                <div class="form-row">
                    <label class="field">
                        Nombre
                        <input type="text" name="nombre" placeholder="Tu nombre" required>
                    </label>
                    <label class="field">
                        Correo
                        <input type="email" name="email" placeholder="tu@correo.com" required>
                    </label>
                </div>
                <label class="field">
                    Asunto
                    <input type="text" name="asunto" placeholder="Asunto del mensaje">
                </label>
                <label class="field">
                    Mensaje
                    <textarea name="mensaje" placeholder="Escribe tu mensaje..." required></textarea>
                </label>
                <button class="button-primary" type="submit">Enviar mensaje <i class="bi bi-arrow-up-right"></i></button>
            </form>
        </div>
    </section>
</main>

<footer>
    <div class="container footer-inner">
        <span>Portafolio Académico · Jakarta EE 11</span>
        <div class="footer-links">
            <a href="#inicio">Volver arriba</a>
            <a href="${pageContext.request.contextPath}/portafolio">Inicio</a>
        </div>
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