package com.bytiga.portafolio.model;

import java.time.LocalDateTime;

public record EntregaSemana(
        int id,
        int numeroSemana,
        String codigoSemana,
        String titulo,
        String estado,
        String urlEvidencia,
        String enlaceExterno,
        String nombreArchivo,
        LocalDateTime actualizadoEn
) {
}