package com.bytiga.portafolio.model;

import java.time.LocalDateTime;

public record MensajeContacto(
        int id,
        String nombre,
        String email,
        String asunto,
        String mensaje,
        boolean leido,
        LocalDateTime creadoEn
) {
}