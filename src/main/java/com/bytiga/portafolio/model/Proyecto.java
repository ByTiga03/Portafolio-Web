package com.bytiga.portafolio.model;

import java.time.LocalDateTime;
import java.util.List;

public record Proyecto(
        int id,
        String titulo,
        String slug,
        String descripcionCorta,
        String descripcionDetallada,
        String imagenDestacada,
        String urlDemo,
        String urlGithub,
        boolean destacado,
        int orden,
        LocalDateTime creadoEn,
        List<Habilidad> habilidades
) {
}