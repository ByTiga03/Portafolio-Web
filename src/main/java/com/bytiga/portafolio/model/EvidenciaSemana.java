package com.bytiga.portafolio.model;

import java.time.LocalDateTime;

public record EvidenciaSemana(
        int id,
        int numeroSemana,
        String nombreArchivo,
        String urlEvidencia,
        String tipoArchivo,
        LocalDateTime creadoEn
) {
}