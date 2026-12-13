<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Evidencias por Semana | Portafolio de Fernando Arias</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>

<nav class="site-nav">
    <div class="container nav-inner">
        <a class="brand" href="${pageContext.request.contextPath}/">
            <span class="brand-mark">FA</span>
            <span>Portafolio</span>
        </a>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/#sobre-mi">Sobre mí</a>
            <a href="${pageContext.request.contextPath}/#habilidades">Habilidades</a>
            <a href="#evidencias">Evidencias</a>
            <a href="${pageContext.request.contextPath}/#proyectos">Proyectos</a>
            <a href="${pageContext.request.contextPath}/#contacto">Contacto</a>
        </div>
        <div class="hero-actions">
            <button type="button" class="button-secondary theme-toggle" id="themeToggleBtn">
                <i class="bi bi-moon-stars"></i> <span>Tema</span>
            </button>
            <a class="nav-cta" href="${pageContext.request.contextPath}/">
                Inicio <i class="bi bi-arrow-up-right"></i>
            </a>
        </div>
    </div>
</nav>

<main>
    <section class="section" id="evidencias">
        <div class="container">
            <div class="section-heading">
                <div>
                    <div class="section-label">03 / Semanas 1–16</div>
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
</main>

<footer>
    <div class="container footer-inner">
        <span>© 2026 Fernando Arias · Portafolio Académico</span>
        <div class="footer-links">
            <a href="#evidencias">Subir</a>
            <a href="${pageContext.request.contextPath}/">Inicio</a>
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