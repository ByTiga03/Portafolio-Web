package com.bytiga.portafolio.model;

import java.time.LocalDateTime;

public record Habilidad(
        int id,
        String nombre,
        String categoria,
        String nivel,
        String iconoUrl,
        LocalDateTime creadoEn
) {
}