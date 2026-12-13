package com.bytiga.portafolio.web;

import com.bytiga.portafolio.config.Database;
import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Map;

@WebServlet(urlPatterns = {"/evidencias"})
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,      // 1 MB
        maxFileSize = 1024 * 1024 * 20,      // 20 MB por archivo
        maxRequestSize = 1024 * 1024 * 25    // 25 MB total
)
public class EvidenciaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        int semana = parseSemana(req.getParameter("semana"));
        String tipoArchivo = safeTrim(req.getParameter("tipoArchivo")).toUpperCase();
        String nombreArchivo = safeTrim(req.getParameter("nombreArchivo"));
        String urlLink = safeTrim(req.getParameter("urlLink"));

        if (nombreArchivo.isEmpty()) {
            req.getSession().setAttribute("flashError", "Ingresa un nombre o título para la evidencia.");
            resp.sendRedirect(req.getContextPath() + "/portafolio?semana=" + semana + "#evidencias");
            return;
        }

        String urlEvidencia = "";

        try {
            if ("LINK".equals(tipoArchivo)) {
                if (urlLink.isEmpty() || (!urlLink.startsWith("http://") && !urlLink.startsWith("https://"))) {
                    req.getSession().setAttribute("flashError", "Ingresa un enlace válido que comience con http:// o https://.");
                    resp.sendRedirect(req.getContextPath() + "/portafolio?semana=" + semana + "#evidencias");
                    return;
                }
                urlEvidencia = urlLink;
            } else if ("IMAGEN".equals(tipoArchivo) || "PDF".equals(tipoArchivo)) {
                Part filePart = req.getPart("archivo");
                if (filePart == null || filePart.getSize() == 0) {
                    req.getSession().setAttribute("flashError", "Selecciona un archivo de imagen o PDF para subir.");
                    resp.sendRedirect(req.getContextPath() + "/portafolio?semana=" + semana + "#evidencias");
                    return;
                }
                urlEvidencia = subirACloudinary(filePart, semana);
            } else {
                req.getSession().setAttribute("flashError", "Tipo de evidencia no válido.");
                resp.sendRedirect(req.getContextPath() + "/portafolio?semana=" + semana + "#evidencias");
                return;
            }

            String sql = "INSERT INTO evidencias_semana (numero_semana, nombre_archivo, url_evidencia, tipo_archivo) VALUES (?, ?, ?, ?)";
            try (Connection conn = Database.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, semana);
                ps.setString(2, nombreArchivo);
                ps.setString(3, urlEvidencia);
                ps.setString(4, tipoArchivo);
                ps.executeUpdate();
            }

            req.getSession().setAttribute("flashSuccess", "Evidencia guardada correctamente en la semana " + semana + ".");
        } catch (SQLException ex) {
            req.getSession().setAttribute("flashError", "Error al guardar en base de datos: " + ex.getMessage());
        } catch (Exception ex) {
            req.getSession().setAttribute("flashError", "Error al subir a Cloudinary: " + ex.getMessage());
        }

        resp.sendRedirect(req.getContextPath() + "/portafolio?semana=" + semana + "#evidencias");
    }

    private String subirACloudinary(Part filePart, int semana) throws IOException {
        String cloudName = System.getenv("CLOUDINARY_CLOUD_NAME");
        String apiKey = System.getenv("CLOUDINARY_API_KEY");
        String apiSecret = System.getenv("CLOUDINARY_API_SECRET");

        if (cloudName == null || cloudName.isBlank()
                || apiKey == null || apiKey.isBlank()
                || apiSecret == null || apiSecret.isBlank()) {
            throw new IllegalStateException("Faltan variables de entorno de Cloudinary en el servidor.");
        }

        Cloudinary cloudinary = new Cloudinary(ObjectUtils.asMap(
                "cloud_name", cloudName.trim(),
                "api_key", apiKey.trim(),
                "api_secret", apiSecret.trim(),
                "secure", true
        ));

        byte[] bytes;
        try (InputStream is = filePart.getInputStream()) {
            bytes = is.readAllBytes();
        }

        String submittedName = safeTrim(filePart.getSubmittedFileName());
        String baseName = submittedName.contains(".")
                ? submittedName.substring(0, submittedName.lastIndexOf('.'))
                : "evidencia";
        String cleanPublicId = baseName.replaceAll("[^a-zA-Z0-9_-]", "_") + "_" + System.currentTimeMillis();

        @SuppressWarnings("unchecked")
        Map<String, Object> uploadResult = cloudinary.uploader().upload(
                bytes,
                ObjectUtils.asMap(
                        "folder", "portafolio/semana_" + semana,
                        "public_id", cleanPublicId,
                        "resource_type", "auto"
                )
        );

        Object secureUrl = uploadResult.get("secure_url");
        if (secureUrl == null) {
            throw new IOException("Cloudinary no devolvió secure_url.");
        }
        return secureUrl.toString();
    }

    private int parseSemana(String raw) {
        if (raw == null || raw.isBlank()) {
            return 1;
        }
        try {
            int val = Integer.parseInt(raw.trim());
            return Math.max(1, Math.min(16, val));
        } catch (NumberFormatException ex) {
            return 1;
        }
    }

    private String safeTrim(String val) {
        return (val != null) ? val.trim() : "";
    }
}