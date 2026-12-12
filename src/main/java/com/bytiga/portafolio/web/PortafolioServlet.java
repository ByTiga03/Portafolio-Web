package com.bytiga.portafolio.web;

import com.bytiga.portafolio.config.Database;
import com.bytiga.portafolio.model.EntregaSemana;
import com.bytiga.portafolio.model.EvidenciaSemana;
import com.bytiga.portafolio.model.Habilidad;
import com.bytiga.portafolio.model.Perfil;
import com.bytiga.portafolio.model.Proyecto;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet(name = "PortafolioServlet", urlPatterns = {"/portafolio"})
public class PortafolioServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        int semanaSeleccionada = parseSemana(req.getParameter("semana"));

        try (Connection conn = Database.getConnection()) {
            Perfil perfil = obtenerPerfil(conn);
            List<EntregaSemana> semanas = obtenerSemanas(conn);
            List<EvidenciaSemana> evidencias = obtenerEvidenciasPorSemana(conn, semanaSeleccionada);
            List<Habilidad> habilidades = obtenerHabilidades(conn);
            List<Proyecto> proyectos = obtenerProyectosConHabilidades(conn);

            req.setAttribute("perfil", perfil);
            req.setAttribute("semanas", semanas);
            req.setAttribute("semanaSeleccionada", semanaSeleccionada);
            req.setAttribute("evidencias", evidencias);
            req.setAttribute("habilidades", habilidades);
            req.setAttribute("proyectos", proyectos);
        } catch (SQLException ex) {
            req.setAttribute("errorDb", "Error al consultar la base de datos: " + ex.getMessage());
        }

        req.getRequestDispatcher("/WEB-INF/jsp/portafolio.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String nombre = safeTrim(req.getParameter("nombre"));
        String email = safeTrim(req.getParameter("email"));
        String asunto = safeTrim(req.getParameter("asunto"));
        String mensaje = safeTrim(req.getParameter("mensaje"));
        int semanaActual = parseSemana(req.getParameter("semana"));

        if (nombre.isEmpty() || email.isEmpty() || mensaje.isEmpty()) {
            req.getSession().setAttribute("flashError", "Completa tu nombre, correo y mensaje.");
            resp.sendRedirect(req.getContextPath() + "/portafolio?semana=" + semanaActual + "#contacto");
            return;
        }

        String sql = "INSERT INTO mensajes_contacto (nombre, email, asunto, mensaje, leido) VALUES (?, ?, ?, ?, 0)";
        try (Connection conn = Database.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, nombre);
            ps.setString(2, email);
            ps.setString(3, asunto.isEmpty() ? "Contacto desde portafolio" : asunto);
            ps.setString(4, mensaje);
            ps.executeUpdate();
            req.getSession().setAttribute("flashSuccess", "Mensaje enviado correctamente.");
        } catch (SQLException ex) {
            req.getSession().setAttribute("flashError", "No se pudo guardar el mensaje: " + ex.getMessage());
        }

        resp.sendRedirect(req.getContextPath() + "/portafolio?semana=" + semanaActual + "#contacto");
    }

    private Perfil obtenerPerfil(Connection conn) throws SQLException {
        String sql = "SELECT id, nombre, titulo, biografia, email, telefono, ubicacion, url_cv, creado_en, actualizado_en "
                + "FROM perfil ORDER BY id ASC LIMIT 1";
        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return new Perfil(
                        rs.getInt("id"),
                        rs.getString("nombre"),
                        rs.getString("titulo"),
                        rs.getString("biografia"),
                        rs.getString("email"),
                        rs.getString("telefono"),
                        rs.getString("ubicacion"),
                        rs.getString("url_cv"),
                        toLocalDateTime(rs.getTimestamp("creado_en")),
                        toLocalDateTime(rs.getTimestamp("actualizado_en"))
                );
            }
        }
        return new Perfil(0, "Portafolio Academico", "Diseno y Programacion Web",
                "", "", "", "", "", null, null);
    }

    private List<EntregaSemana> obtenerSemanas(Connection conn) throws SQLException {
        List<EntregaSemana> lista = new ArrayList<>();
        String sql = "SELECT id, numero_semana, codigo_semana, titulo, estado, url_evidencia, enlace_externo, nombre_archivo, actualizado_en "
                + "FROM entregas_semanales ORDER BY numero_semana ASC";
        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(new EntregaSemana(
                        rs.getInt("id"),
                        rs.getInt("numero_semana"),
                        rs.getString("codigo_semana"),
                        rs.getString("titulo"),
                        rs.getString("estado"),
                        rs.getString("url_evidencia"),
                        rs.getString("enlace_externo"),
                        rs.getString("nombre_archivo"),
                        toLocalDateTime(rs.getTimestamp("actualizado_en"))
                ));
            }
        }
        return lista;
    }

    private List<EvidenciaSemana> obtenerEvidenciasPorSemana(Connection conn, int numeroSemana) throws SQLException {
        List<EvidenciaSemana> lista = new ArrayList<>();
        String sql = "SELECT id, numero_semana, nombre_archivo, url_evidencia, tipo_archivo, creado_en "
                + "FROM evidencias_semana WHERE numero_semana = ? ORDER BY id ASC";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, numeroSemana);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(new EvidenciaSemana(
                            rs.getInt("id"),
                            rs.getInt("numero_semana"),
                            rs.getString("nombre_archivo"),
                            rs.getString("url_evidencia"),
                            rs.getString("tipo_archivo"),
                            toLocalDateTime(rs.getTimestamp("creado_en"))
                    ));
                }
            }
        }
        return lista;
    }

    private List<Habilidad> obtenerHabilidades(Connection conn) throws SQLException {
        List<Habilidad> lista = new ArrayList<>();
        String sql = "SELECT id, nombre, categoria, nivel, icono_url, creado_en "
                + "FROM habilidades ORDER BY categoria ASC, id ASC";
        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(new Habilidad(
                        rs.getInt("id"),
                        rs.getString("nombre"),
                        rs.getString("categoria"),
                        rs.getString("nivel"),
                        rs.getString("icono_url"),
                        toLocalDateTime(rs.getTimestamp("creado_en"))
                ));
            }
        }
        return lista;
    }

    private List<Proyecto> obtenerProyectosConHabilidades(Connection conn) throws SQLException {
        Map<Integer, ProyectoRow> mapaProyectos = new LinkedHashMap<>();

        String sqlProyectos = "SELECT id, titulo, slug, descripcion_corta, descripcion_detallada, "
                + "imagen_destacada, url_demo, url_github, destacado, orden, creado_en "
                + "FROM proyectos ORDER BY orden ASC, id DESC";
        try (PreparedStatement ps = conn.prepareStatement(sqlProyectos);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                int id = rs.getInt("id");
                mapaProyectos.put(id, new ProyectoRow(
                        id,
                        rs.getString("titulo"),
                        rs.getString("slug"),
                        rs.getString("descripcion_corta"),
                        rs.getString("descripcion_detallada"),
                        rs.getString("imagen_destacada"),
                        rs.getString("url_demo"),
                        rs.getString("url_github"),
                        rs.getBoolean("destacado"),
                        rs.getInt("orden"),
                        toLocalDateTime(rs.getTimestamp("creado_en"))
                ));
            }
        }

        if (!mapaProyectos.isEmpty()) {
            String sqlSkills = "SELECT ph.proyecto_id, h.id, h.nombre, h.categoria, h.nivel, h.icono_url, h.creado_en "
                    + "FROM proyecto_habilidad ph "
                    + "INNER JOIN habilidades h ON h.id = ph.habilidad_id "
                    + "ORDER BY h.id ASC";
            try (PreparedStatement ps = conn.prepareStatement(sqlSkills);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    int proyectoId = rs.getInt("proyecto_id");
                    ProyectoRow row = mapaProyectos.get(proyectoId);
                    if (row != null) {
                        row.habilidades.add(new Habilidad(
                                rs.getInt("id"),
                                rs.getString("nombre"),
                                rs.getString("categoria"),
                                rs.getString("nivel"),
                                rs.getString("icono_url"),
                                toLocalDateTime(rs.getTimestamp("creado_en"))
                        ));
                    }
                }
            }
        }

        List<Proyecto> resultado = new ArrayList<>();
        for (ProyectoRow row : mapaProyectos.values()) {
            resultado.add(row.toModel());
        }
        return resultado;
    }

    private static final class ProyectoRow {
        final int id;
        final String titulo;
        final String slug;
        final String descripcionCorta;
        final String descripcionDetallada;
        final String imagenDestacada;
        final String urlDemo;
        final String urlGithub;
        final boolean destacado;
        final int orden;
        final LocalDateTime creadoEn;
        final List<Habilidad> habilidades = new ArrayList<>();

        ProyectoRow(int id, String titulo, String slug, String descripcionCorta, String descripcionDetallada,
                    String imagenDestacada, String urlDemo, String urlGithub, boolean destacado,
                    int orden, LocalDateTime creadoEn) {
            this.id = id;
            this.titulo = titulo;
            this.slug = slug;
            this.descripcionCorta = descripcionCorta;
            this.descripcionDetallada = descripcionDetallada;
            this.imagenDestacada = imagenDestacada;
            this.urlDemo = urlDemo;
            this.urlGithub = urlGithub;
            this.destacado = destacado;
            this.orden = orden;
            this.creadoEn = creadoEn;
        }

        Proyecto toModel() {
            return new Proyecto(
                    id, titulo, slug, descripcionCorta, descripcionDetallada,
                    imagenDestacada, urlDemo, urlGithub, destacado, orden, creadoEn, habilidades
            );
        }
    }

    private int parseSemana(String raw) {
        if (raw == null || raw.isBlank()) {
            return 1;
        }
        try {
            int val = Integer.parseInt(raw.trim());
            if (val < 1) {
                return 1;
            }
            if (val > 16) {
                return 16;
            }
            return val;
        } catch (NumberFormatException ex) {
            return 1;
        }
    }

    private String safeTrim(String val) {
        return (val != null) ? val.trim() : "";
    }

    private LocalDateTime toLocalDateTime(Timestamp ts) {
        return (ts != null) ? ts.toLocalDateTime() : null;
    }
}