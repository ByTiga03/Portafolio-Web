package com.bytiga.portafolio.model;

import java.time.LocalDateTime;

public record Perfil(
        int id,
        String nombre,
        String titulo,
        String biografia,
        String email,
        String telefono,
        String ubicacion,
        String urlCv,
        LocalDateTime creadoEn,
        LocalDateTime actualizadoEn
) {
}