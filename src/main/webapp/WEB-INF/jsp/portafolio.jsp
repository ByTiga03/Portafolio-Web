<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Portafolio profesional de Fernando Arias, desarrollador web.">
    <title><c:out value="${not empty perfil.nombre ? perfil.nombre : 'Portafolio'} | ${not empty perfil.titulo ? perfil.titulo : 'Fernando Arias'}" /></title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="https://unpkg.com/aos@2.3.4/dist/aos.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>
<%-- Loader --%>
<div class="page-loader"><div class="loader-mark"></div></div>

<%-- Navegación --%>
<nav class="site-nav">
    <div class="container nav-inner">
        <a class="brand" href="#inicio">
            <span class="brand-mark">
                <img src="${pageContext.request.contextPath}/img/DPW.png" alt="DPW Diseño y Programación Web">
            </span>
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
            <span class="institution-mark">
                <img src="${pageContext.request.contextPath}/img/IESTP%20Cajas.png" alt="IESTP Andrés Avelino Cáceres Dorregaray">
            </span>
            <button type="button" class="button-secondary theme-toggle" id="themeToggleBtn">
                <i class="bi bi-moon-stars"></i> <span>Tema</span>
            </button>
            <c:choose>
                <c:when test="${not empty sessionScope.user or not empty sessionScope.admin}">
                    <a class="button-secondary" href="${pageContext.request.contextPath}/perfil">
                        <i class="bi bi-person-circle"></i> Perfil
                    </a>
                    <a class="button-secondary" href="${pageContext.request.contextPath}/logout">
                        <i class="bi bi-box-arrow-right"></i> Salir
                    </a>
                </c:when>
                <c:otherwise>
                    <a class="button-secondary" href="${pageContext.request.contextPath}/login">
                        <i class="bi bi-person"></i> Acceso
                    </a>
                </c:otherwise>
            </c:choose>
            <a class="nav-cta" href="#contacto">Hablemos <i class="bi bi-arrow-up-right"></i></a>
        </div>
    </div>
</nav>

<main>
    <c:if test="${not empty errorDb}">
        <div class="container mt-4">
            <div class="form-error">
                <i class="bi bi-exclamation-triangle"></i>
                <c:out value="${errorDb}" />
            </div>
        </div>
    </c:if>

    <%-- Sección Hero --%>
    <section class="hero" id="inicio">
        <div class="container hero-grid">
            <div data-aos="fade-up">
                <div class="eyebrow">Disponible para aprender y crear</div>
                <div class="hero-title-row">
                    <h1 class="hero-title">
                        Portafolio de<br>
                        <span class="accent-text">
                            <c:out value="${not empty perfil.nombre ? perfil.nombre : 'Fernando Arias'}" />
                        </span>
                    </h1>
                    <div class="hero-portrait-frame">
                        <span class="hero-portrait" role="img" aria-label="Iniciales de Fernando Arias">FA</span>
                    </div>
                </div>
                <p class="hero-copy">
                    <strong><c:out value="${not empty perfil.nombre ? perfil.nombre : 'Fernando Arias'}" /></strong> ·
                    <c:out value="${not empty perfil.titulo ? perfil.titulo : 'Estudiante de Diseño y Programación Web especializado en Desarrollo Web con Java.'}" />
                </p>
                <div class="hero-actions">
                    <a class="button-primary" href="#evidencias">Ver evidencias <i class="bi bi-arrow-down-right"></i></a>
                    <a class="button-secondary" href="#proyectos">Explorar proyectos</a>
                    <a class="button-secondary" href="https://github.com/ByTiga" target="_blank" rel="noopener noreferrer">
                        <i class="bi bi-github"></i> GitHub
                    </a>
                </div>
            </div>
        </div>
    </section>

    <%-- Sección Sobre mí --%>
    <section class="section" id="sobre-mi">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">01 / Perfil</div>
                    <h2>Aprender con<br>intención.</h2>
                </div>
                <p>Un espacio para documentar decisiones, resultados y aprendizajes con la mirada puesta en crear soluciones que sí importan.</p>
            </div>
            <div class="about-grid">
                <div>
                    <p class="about-lead">Estoy convirtiendo la curiosidad por la tecnología en productos web útiles, claros y mantenibles.</p>
                    <p class="about-text">
                        <c:choose>
                            <c:when test="${not empty perfil.biografia}">
                                <c:out value="${perfil.biografia}" />
                            </c:when>
                            <c:otherwise>
                                Actualmente estudio Diseño y Programación Web y profundizo en el ecosistema Java. Mi objetivo es unir pensamiento analítico, diseño de experiencias y buenas prácticas de programación para construir software que resuelva problemas reales.
                            </c:otherwise>
                        </c:choose>
                    </p>
                    <c:if test="${not empty perfil.ubicacion or not empty perfil.email}">
                        <p class="small opacity-75 mt-3">
                            <c:if test="${not empty perfil.ubicacion}">
                                <span><i class="bi bi-geo-alt"></i> <c:out value="${perfil.ubicacion}" /></span>
                            </c:if>
                            <c:if test="${not empty perfil.ubicacion and not empty perfil.email}"> · </c:if>
                            <c:if test="${not empty perfil.email}">
                                <span><i class="bi bi-envelope"></i> <c:out value="${perfil.email}" /></span>
                            </c:if>
                        </p>
                    </c:if>
                </div>
                <div class="about-points">
                    <div class="about-point">
                        <i class="bi bi-bullseye"></i>
                        <h3>Objetivo</h3>
                        <p>Crecer como desarrollador full stack.</p>
                    </div>
                    <div class="about-point">
                        <i class="bi bi-compass"></i>
                        <h3>Enfoque</h3>
                        <p>Calidad, orden y mejora continua.</p>
                    </div>
                    <div class="about-point">
                        <i class="bi bi-lightbulb"></i>
                        <h3>Intereses</h3>
                        <p>Web, datos y automatización.</p>
                    </div>
                    <div class="about-point">
                        <i class="bi bi-shield-check"></i>
                        <h3>Valores</h3>
                        <p>Responsabilidad y colaboración.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <%-- Sección Habilidades --%>
    <section class="section" id="habilidades">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">02 / Capacidades</div>
                    <h2>Herramientas<br>para avanzar.</h2>
                </div>
                <p>La base técnica que estoy fortaleciendo mediante proyectos, prácticas y evidencias de cada semana.</p>
            </div>
            <div class="skill-grid">
                <c:choose>
                    <c:when test="${empty habilidades}">
                        <div class="skill"><i class="bi bi-code-slash"></i><span>Jakarta EE 11 &amp; JSP/Servlets</span></div>
                        <div class="skill"><i class="bi bi-code-slash"></i><span>HTML5, CSS3 &amp; JavaScript</span></div>
                        <div class="skill"><i class="bi bi-code-slash"></i><span>MySQL / TiDB Cloud</span></div>
                        <div class="skill"><i class="bi bi-code-slash"></i><span>Git, GitHub &amp; Docker</span></div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach items="${habilidades}" var="hab">
                            <div class="skill">
                                <i class="bi bi-code-slash"></i>
                                <span><c:out value="${hab.nombre}" /></span>
                                <c:if test="${not empty hab.nivel}">
                                    <small class="opacity-75"> · <c:out value="${hab.nivel}" /></small>
                                </c:if>
                            </div>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </section>

    <%-- Sección Ruta de aprendizaje --%>
    <section class="section" id="ruta">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">03 / Ruta 2026</div>
                    <h2>Una semana a<br>la vez.</h2>
                </div>
                <p>Línea de tiempo de las semanas 1 a 16 del ciclo académico.</p>
            </div>
            <div class="timeline">
                <c:forEach items="${semanas}" var="sem">
                    <a class="timeline-item" href="${pageContext.request.contextPath}/portafolio?semana=${sem.numeroSemana}#evidencias">
                        <span>Semana <fmt:formatNumber value="${sem.numeroSemana}" minIntegerDigits="2" groupingUsed="false"/></span>
                        <b><c:out value="${not empty sem.titulo ? sem.titulo : (sem.numeroSemana == 1 ? 'Fundamentos' : 'Por definir')}" /></b>
                    </a>
                </c:forEach>
            </div>
        </div>
    </section>

    <%-- Sección Evidencias por semana (1–16) y subida --%>
    <section class="section" id="evidencias">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">04 / Semanas 1–16</div>
                    <h2>Evidencias por<br>semana.</h2>
                </div>
                <p>Selecciona una semana para consultar y registrar sus evidencias (imágenes, PDFs o enlaces).</p>
            </div>

            <div class="filter-row mb-4">
                <c:forEach items="${semanas}" var="sem">
                    <c:set var="esActiva" value="${sem.numeroSemana eq semanaSeleccionada}" />
                    <a class="filter ${esActiva ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/portafolio?semana=${sem.numeroSemana}#evidencias">
                        <c:out value="${not empty sem.codigoSemana ? sem.codigoSemana : sem.numeroSemana}" />
                    </a>
                </c:forEach>
            </div>

            <c:if test="${not empty sessionScope.flashSuccess}">
                <div class="form-success mb-3">
                    <i class="bi bi-check-circle"></i>
                    <c:out value="${sessionScope.flashSuccess}" />
                </div>
                <c:remove var="flashSuccess" scope="session" />
            </c:if>

            <c:if test="${not empty sessionScope.flashError}">
                <div class="form-error mb-3">
                    <i class="bi bi-exclamation-circle"></i>
                    <c:out value="${sessionScope.flashError}" />
                </div>
                <c:remove var="flashError" scope="session" />
            </c:if>

            <form class="contact-form mb-4"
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

                <button class="button-primary" type="submit">
                    Subir evidencia a Semana <c:out value="${semanaSeleccionada}" />
                    <i class="bi bi-cloud-upload"></i>
                </button>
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
                                            <div class="my-3">
                                                <img src="<c:out value='${ev.urlEvidencia}' />"
                                                     alt="<c:out value='${ev.nombreArchivo}' />"
                                                     class="img-fluid rounded"
                                                     style="max-height: 240px; width: 100%; object-fit: cover;">
                                            </div>
                                            <a class="evidence-link"
                                               href="<c:out value='${ev.urlEvidencia}' />"
                                               target="_blank"
                                               rel="noopener noreferrer">
                                                Ver imagen completa <i class="bi bi-arrow-up-right"></i>
                                            </a>
                                        </c:when>

                                        <c:when test="${ev.tipoArchivo eq 'PDF' and not empty ev.urlEvidencia}">
                                            <div class="my-3">
                                                <iframe src="<c:out value='${ev.urlEvidencia}' />"
                                                        title="<c:out value='${ev.nombreArchivo}' />"
                                                        style="width: 100%; height: 220px; border: 1px solid rgba(255,255,255,0.12); border-radius: 8px;"></iframe>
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
                                                <p class="text-break small opacity-75 mt-2">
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

    <%-- Sección Proyectos --%>
    <section class="section" id="proyectos">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">05 / Proyectos</div>
                    <h2>De la idea<br>a la pantalla.</h2>
                </div>
                <p>Proyectos que convierten conceptos en experiencias funcionales y medibles.</p>
            </div>
            <div class="project-grid">
                <c:choose>
                    <c:when test="${empty proyectos}">
                        <article class="project">
                            <img src="https://images.unsplash.com/photo-1558655146-d09347e92766?auto=format&fit=crop&w=700&q=80"
                                 alt="Diseño de interfaz digital">
                            <div class="project-content">
                                <span class="status pending">En construcción</span>
                                <h3>Portafolio de Fernando Arias</h3>
                                <p>Un espacio digital para organizar, presentar y reflexionar sobre el recorrido académico.</p>
                                <div class="chips">
                                    <span class="chip">Jakarta EE 11</span>
                                    <span class="chip">JSP</span>
                                    <span class="chip">TiDB Cloud</span>
                                </div>
                                <a class="evidence-link" href="#inicio">Ver proyecto <i class="bi bi-arrow-up-right"></i></a>
                            </div>
                        </article>
                    </c:when>
                    <c:otherwise>
                        <c:forEach items="${proyectos}" var="proy">
                            <article class="project">
                                <c:if test="${not empty proy.imagenDestacada}">
                                    <img src="<c:out value='${proy.imagenDestacada}' />"
                                         alt="<c:out value='${proy.titulo}' />">
                                </c:if>
                                <div class="project-content">
                                    <h3><c:out value="${proy.titulo}" /></h3>
                                    <p><c:out value="${not empty proy.descripcionCorta ? proy.descripcionCorta : proy.descripcionDetallada}" /></p>
                                    <c:if test="${not empty proy.habilidades}">
                                        <div class="chips">
                                            <c:forEach items="${proy.habilidades}" var="ph">
                                                <span class="chip"><c:out value="${ph.nombre}" /></span>
                                            </c:forEach>
                                        </div>
                                    </c:if>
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
                            </article>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </section>

    <%-- Sección Contacto --%>
    <section class="section" id="contacto">
        <div class="container contact-grid">
            <div class="contact-details">
                <div class="section-label">06 / Contacto</div>
                <h2>Hagamos algo<br>valioso.</h2>
                <p>¿Tienes una idea, una recomendación o quieres conocer más sobre el proceso? Este canal está abierto.</p>
                <div class="contact-item">
                    <i class="bi bi-person"></i>
                    <span>Contacto mediante GitHub</span>
                </div>
                <div class="contact-item">
                    <i class="bi bi-github"></i>
                    <a href="https://github.com/ByTiga" target="_blank" rel="noopener noreferrer">github.com/ByTiga</a>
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
                    <textarea name="mensaje" placeholder="Cuéntame un poco más..." required></textarea>
                </label>
                <button class="button-primary" type="submit">Enviar mensaje <i class="bi bi-arrow-up-right"></i></button>
            </form>
        </div>
    </section>
</main>

<%-- Footer --%>
<footer>
    <div class="container footer-inner">
        <span>© 2026 Fernando Arias · Portafolio profesional</span>
        <div class="footer-links">
            <a href="#inicio">Volver arriba</a>
            <a href="https://github.com/ByTiga" target="_blank" rel="noopener noreferrer">GitHub</a>
        </div>
    </div>
</footer>

<%-- Botón subir --%>
<button type="button" class="back-top" id="back-top" aria-label="Volver arriba"><i class="bi bi-arrow-up"></i></button>

<%-- Scripts --%>
<script src="https://unpkg.com/aos@2.3.4/dist/aos.js"></script>
<script src="${pageContext.request.contextPath}/js/app.js"></script>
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
        const root = document.documentElement;
        const savedTheme = localStorage.getItem("theme");
        if (savedTheme === "light") {
            root.setAttribute("data-theme", "light");
        }
        if (themeBtn) {
            themeBtn.addEventListener("click", function () {
                const isLight = root.getAttribute("data-theme") === "light";
                if (isLight) {
                    root.removeAttribute("data-theme");
                    localStorage.setItem("theme", "dark");
                } else {
                    root.setAttribute("data-theme", "light");
                    localStorage.setItem("theme", "light");
                }
            });
        }
    })();
</script>
</body>
</html>