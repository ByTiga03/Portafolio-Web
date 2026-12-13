<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Portafolio profesional de Fernando Arias, diseñador y desarrollador web.">
    <title>Portafolio | <c:out value="${not empty perfil.nombre ? perfil.nombre : 'Fernando Arias'}" /></title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>

<nav class="site-nav">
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
            <button type="button" class="button-secondary theme-toggle" id="themeToggleBtn">
                <i class="bi bi-moon-stars" id="themeIcon"></i>
                <span id="themeText">Dark obsidian</span>
            </button>
            <a class="nav-cta" href="#contacto">Hablemos <i class="bi bi-arrow-up-right"></i></a>
        </div>
    </div>
</nav>

<main>
    <c:if test="${not empty errorDb}">
        <div class="container" style="padding-top: 1.5rem;">
            <div class="form-error">
                <i class="bi bi-exclamation-triangle"></i>
                <c:out value="${errorDb}" />
            </div>
        </div>
    </c:if>

    <%-- Hero --%>
    <section class="hero" id="inicio">
        <div class="container">
            <div class="eyebrow">DISEÑADOR &amp; DESARROLLADOR WEB</div>
            <h1 class="hero-title">
                Portafolio de <span class="accent-text"><c:out value="${not empty perfil.nombre ? perfil.nombre : 'Fernando Arias'}" /></span>
            </h1>
            <p class="hero-copy">
                <c:out value="${not empty perfil.titulo ? perfil.titulo : 'Apasionado por la creación de sitios web modernos y experiencias UX/UI.'}" />
            </p>
            <div class="hero-actions">
                <a class="button-primary" href="#evidencias">Ver evidencias <i class="bi bi-arrow-down-right"></i></a>
                <a class="button-secondary" href="#proyectos">Explorar proyectos</a>
            </div>
        </div>
    </section>

    <%-- 01 / Perfil --%>
    <section class="section" id="sobre-mi">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">01 / PERFIL</div>
                    <h2>Información<br>académica.</h2>
                </div>
                <div class="profile-meta">
                    <c:if test="${not empty perfil.ubicacion}">
                        <span><i class="bi bi-geo-alt"></i> <c:out value="${perfil.ubicacion}" /></span>
                    </c:if>
                    <c:if test="${not empty perfil.ubicacion and not empty perfil.email}">
                        <span>·</span>
                    </c:if>
                    <c:if test="${not empty perfil.email}">
                        <span><i class="bi bi-envelope"></i> <c:out value="${perfil.email}" /></span>
                    </c:if>
                </div>
            </div>
            <p class="about-lead">
                <c:out value="${not empty perfil.biografia ? perfil.biografia : 'Apasionado por la creación de sitios web modernos y experiencias UX/UI.'}" />
            </p>
        </div>
    </section>

    <%-- 02 / Capacidades --%>
    <section class="section" id="habilidades">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">02 / CAPACIDADES</div>
                    <h2>Habilidades<br>técnicas.</h2>
                </div>
            </div>
            <div class="skill-grid">
                <c:forEach items="${habilidades}" var="hab">
                    <div class="skill">
                        <i class="bi bi-code-slash"></i>
                        <div class="skill-info">
                            <strong><c:out value="${hab.nombre}" /></strong>
                            <span>
                                <c:out value="${hab.categoria}" />
                                <c:if test="${not empty hab.categoria and not empty hab.nivel}"> · </c:if>
                                <c:out value="${hab.nivel}" />
                            </span>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </section>

    <%-- 03 / Semanas 1-16 y Subida de Evidencias --%>
    <section class="section" id="evidencias">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">03 / SEMANAS 1–16</div>
                    <h2>Evidencias por<br>semana.</h2>
                </div>
                <p>Selecciona una semana para consultar sus entregas y evidencias registradas.</p>
            </div>

            <div class="filter-row" style="margin-bottom: 1.5rem;">
                <c:forEach items="${semanas}" var="sem">
                    <c:set var="esActiva" value="${sem.numeroSemana eq semanaSeleccionada}" />
                    <a class="filter ${esActiva ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/portafolio?semana=${sem.numeroSemana}#evidencias">
                        <c:choose>
                            <c:when test="${not empty sem.codigoSemana}">
                                <c:out value="${sem.codigoSemana}" />
                            </c:when>
                            <c:otherwise>
                                SEMANA <fmt:formatNumber value="${sem.numeroSemana}" minIntegerDigits="2" groupingUsed="false" />
                            </c:otherwise>
                        </c:choose>
                    </a>
                </c:forEach>
            </div>

            <c:if test="${not empty sessionScope.flashSuccess}">
                <div class="form-success">
                    <i class="bi bi-check-circle"></i>
                    <c:out value="${sessionScope.flashSuccess}" />
                </div>
                <c:remove var="flashSuccess" scope="session" />
            </c:if>

            <c:if test="${not empty sessionScope.flashError}">
                <div class="form-error">
                    <i class="bi bi-exclamation-circle"></i>
                    <c:out value="${sessionScope.flashError}" />
                </div>
                <c:remove var="flashError" scope="session" />
            </c:if>

            <form class="contact-form"
                  style="margin-bottom: 2rem;"
                  action="${pageContext.request.contextPath}/evidencias"
                  method="post"
                  enctype="multipart/form-data">
                <input type="hidden" name="semana" value="<c:out value='${semanaSeleccionada}' />">

                <div class="form-row">
                    <label class="field">
                        Tipo de evidencia
                        <select name="tipoArchivo" id="tipoEvidenciaSelect">
                            <option value="IMAGEN">Imagen (JPG, PNG, WEBP)</option>
                            <option value="PDF">Documento PDF</option>
                            <option value="LINK">Enlace externo (URL)</option>
                        </select>
                    </label>

                    <label class="field">
                        Título / Nombre de evidencia
                        <input type="text"
                               name="nombreArchivo"
                               placeholder="Ej. Captura BD o Guía Semana <c:out value='${semanaSeleccionada}' />"
                               required>
                    </label>
                </div>

                <div class="form-row">
                    <label class="field" id="grupoArchivoEvidencia">
                        Seleccionar archivo (Imagen o PDF)
                        <input type="file"
                               name="archivo"
                               id="inputArchivoEvidencia"
                               accept="image/jpeg,image/png,image/webp,application/pdf">
                    </label>

                    <label class="field" id="grupoLinkEvidencia" style="display: none;">
                        URL del enlace
                        <input type="url"
                               name="urlLink"
                               id="inputLinkEvidencia"
                               placeholder="https://...">
                    </label>
                </div>

                <div>
                    <button class="button-primary" type="submit">
                        Subir evidencia a Semana <c:out value="${semanaSeleccionada}" />
                        <i class="bi bi-cloud-upload"></i>
                    </button>
                </div>
            </form>

            <div class="evidence-grid">
                <c:choose>
                    <c:when test="${empty evidencias}">
                        <p class="empty-state">
                            No hay evidencias registradas para la semana <c:out value="${semanaSeleccionada}" />.
                        </p>
                    </c:when>
                    <c:otherwise>
                        <c:forEach items="${evidencias}" var="ev">
                            <article class="evidence-card">
                                <div class="evidence-body">
                                    <span class="week-tag">
                                        Semana <c:out value="${ev.numeroSemana}" /> · <c:out value="${ev.tipoArchivo}" />
                                    </span>
                                    <h3><c:out value="${ev.nombreArchivo}" /></h3>

                                    <c:choose>
                                        <c:when test="${ev.tipoArchivo eq 'IMAGEN' and not empty ev.urlEvidencia}">
                                            <div style="margin: 0.85rem 0;">
                                                <img src="<c:out value='${ev.urlEvidencia}' />"
                                                     alt="<c:out value='${ev.nombreArchivo}' />"
                                                     style="max-height: 220px; width: 100%; object-fit: cover; border-radius: 10px;">
                                            </div>
                                            <a class="evidence-link"
                                               href="<c:out value='${ev.urlEvidencia}' />"
                                               target="_blank"
                                               rel="noopener noreferrer">
                                                Ver imagen completa <i class="bi bi-arrow-up-right"></i>
                                            </a>
                                        </c:when>

                                        <c:when test="${ev.tipoArchivo eq 'PDF' and not empty ev.urlEvidencia}">
                                            <div style="margin: 0.85rem 0;">
                                                <iframe src="<c:out value='${ev.urlEvidencia}' />"
                                                        title="<c:out value='${ev.nombreArchivo}' />"
                                                        style="width: 100%; height: 220px; border: 1px solid var(--border-subtle); border-radius: 10px;"></iframe>
                                            </div>
                                            <a class="evidence-link"
                                               href="<c:out value='${ev.urlEvidencia}' />"
                                               target="_blank"
                                               rel="noopener noreferrer">
                                                Abrir PDF en nueva pestaña <i class="bi bi-file-earmark-pdf"></i>
                                            </a>
                                        </c:when>

                                        <c:otherwise>
                                            <c:if test="${not empty ev.urlEvidencia}">
                                                <p style="word-break: break-all; font-size: 0.85rem;">
                                                    <c:out value="${ev.urlEvidencia}" />
                                                </p>
                                                <a class="evidence-link"
                                                   href="<c:out value='${ev.urlEvidencia}' />"
                                                   target="_blank"
                                                   rel="noopener noreferrer">
                                                    Abrir enlace <i class="bi bi-box-arrow-up-right"></i>
                                                </a>
                                            </c:if>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </article>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </section>

    <%-- 04 / Proyectos --%>
    <section class="section" id="proyectos">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">04 / PROYECTOS</div>
                    <h2>Proyectos<br>desarrollados.</h2>
                </div>
            </div>
            <div class="project-grid">
                <c:forEach items="${proyectos}" var="proy">
                    <article class="project">
                        <c:if test="${not empty proy.imagenDestacada}">
                            <img src="<c:out value='${proy.imagenDestacada}' />"
                                 alt="<c:out value='${proy.titulo}' />"
                                 style="width: 100%; height: 200px; object-fit: cover; border-radius: 14px 14px 0 0;">
                        </c:if>
                        <div class="project-content">
                            <h3><c:out value="${proy.titulo}" /></h3>
                            <p><c:out value="${not empty proy.descripcionCorta ? proy.descripcionCorta : proy.descripcionDetallada}" /></p>
                            <c:if test="${not empty proy.habilidades}">
                                <div class="chips" style="margin-bottom: 0.9rem;">
                                    <c:forEach items="${proy.habilidades}" var="ph">
                                        <span class="chip"><c:out value="${ph.nombre}" /></span>
                                    </c:forEach>
                                </div>
                            </c:if>
                            <div class="hero-actions">
                                <c:if test="${not empty proy.urlDemo}">
                                    <a class="evidence-link" href="<c:out value='${proy.urlDemo}' />" target="_blank" rel="noopener noreferrer">
                                        Ver demo <i class="bi bi-arrow-up-right"></i>
                                    </a>
                                </c:if>
                                <c:if test="${not empty proy.urlGithub}">
                                    <a class="evidence-link" href="<c:out value='${proy.urlGithub}' />" target="_blank" rel="noopener noreferrer">
                                        GitHub <i class="bi bi-github"></i>
                                    </a>
                                </c:if>
                            </div>
                        </div>
                    </article>
                </c:forEach>

                <c:forEach items="${evidencias}" var="ev">
                    <article class="project">
                        <c:if test="${ev.tipoArchivo eq 'IMAGEN' and not empty ev.urlEvidencia}">
                            <img src="<c:out value='${ev.urlEvidencia}' />"
                                 alt="<c:out value='${ev.nombreArchivo}' />"
                                 style="width: 100%; height: 200px; object-fit: cover; border-radius: 14px 14px 0 0;">
                        </c:if>
                        <div class="project-content">
                            <span class="week-tag">Semana <c:out value="${ev.numeroSemana}" /> · <c:out value="${ev.tipoArchivo}" /></span>
                            <h3><c:out value="${ev.nombreArchivo}" /></h3>

                            <c:choose>
                                <c:when test="${ev.tipoArchivo eq 'PDF' and not empty ev.urlEvidencia}">
                                    <div style="margin: 0.75rem 0;">
                                        <iframe src="<c:out value='${ev.urlEvidencia}' />"
                                                title="<c:out value='${ev.nombreArchivo}' />"
                                                style="width: 100%; height: 180px; border: 1px solid var(--border-subtle); border-radius: 10px;"></iframe>
                                    </div>
                                    <a class="evidence-link"
                                       href="<c:out value='${ev.urlEvidencia}' />"
                                       target="_blank"
                                       rel="noopener noreferrer">
                                        Abrir PDF <i class="bi bi-file-earmark-pdf"></i>
                                    </a>
                                </c:when>

                                <c:when test="${not empty ev.urlEvidencia}">
                                    <a class="evidence-link"
                                       href="<c:out value='${ev.urlEvidencia}' />"
                                       target="_blank"
                                       rel="noopener noreferrer">
                                        Ver evidencia <i class="bi bi-arrow-up-right"></i>
                                    </a>
                                </c:when>
                            </c:choose>
                        </div>
                    </article>
                </c:forEach>
            </div>
        </div>
    </section>

    <%-- 05 / Contacto --%>
    <section class="section" id="contacto">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">05 / CONTACTO</div>
                    <h2>Envíame un<br>mensaje.</h2>
                </div>
            </div>
            <form class="contact-form" action="${pageContext.request.contextPath}/portafolio" method="post">
                <input type="hidden" name="semana" value="<c:out value='${semanaSeleccionada}' />">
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
                <div>
                    <button class="button-primary" type="submit">Enviar mensaje <i class="bi bi-arrow-up-right"></i></button>
                </div>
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
        const tipoSelect = document.getElementById("tipoEvidenciaSelect");
        const grupoArchivo = document.getElementById("grupoArchivoEvidencia");
        const grupoLink = document.getElementById("grupoLinkEvidencia");
        const inputArchivo = document.getElementById("inputArchivoEvidencia");
        const inputLink = document.getElementById("inputLinkEvidencia");

        function toggleCamposEvidencia() {
            if (!tipoSelect) return;
            const esLink = tipoSelect.value === "LINK";
            if (grupoLink) grupoLink.style.display = esLink ? "" : "none";
            if (grupoArchivo) grupoArchivo.style.display = esLink ? "none" : "";
            if (inputLink) {
                inputLink.required = esLink;
                if (!esLink) inputLink.value = "";
            }
            if (inputArchivo) {
                inputArchivo.required = !esLink;
                if (esLink) inputArchivo.value = "";
            }
        }

        if (tipoSelect) {
            tipoSelect.addEventListener("change", toggleCamposEvidencia);
            toggleCamposEvidencia();
        }

        const themeBtn = document.getElementById("themeToggleBtn");
        const themeText = document.getElementById("themeText");
        const themeIcon = document.getElementById("themeIcon");
        const root = document.documentElement;

        function aplicarTema(theme) {
            if (theme === "dark") {
                root.removeAttribute("data-theme");
                if (themeText) themeText.textContent = "Light mode";
                if (themeIcon) themeIcon.className = "bi bi-sun";
            } else {
                root.setAttribute("data-theme", "light");
                if (themeText) themeText.textContent = "Dark obsidian";
                if (themeIcon) themeIcon.className = "bi bi-moon-stars";
            }
        }

        const savedTheme = localStorage.getItem("theme") || "light";
        aplicarTema(savedTheme);

        if (themeBtn) {
            themeBtn.addEventListener("click", function () {
                const isLight = root.getAttribute("data-theme") === "light";
                const nextTheme = isLight ? "dark" : "light";
                localStorage.setItem("theme", nextTheme);
                aplicarTema(nextTheme);
            });
        }
    })();
</script>
</body>
</html>