-- Esquema para TiDB Cloud/MySQL. Selecciona la base de datos antes de ejecutar.

CREATE TABLE IF NOT EXISTS perfil (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(150) NOT NULL,
    titulo VARCHAR(200) NOT NULL,
    biografia TEXT NOT NULL,
    email VARCHAR(254) NOT NULL DEFAULT '',
    telefono VARCHAR(40) NOT NULL DEFAULT '',
    ubicacion VARCHAR(160) NOT NULL DEFAULT '',
    url_cv VARCHAR(2048) NOT NULL DEFAULT '',
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actualizado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS entregas_semanales (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    numero_semana TINYINT UNSIGNED NOT NULL,
    codigo_semana VARCHAR(16) NOT NULL,
    titulo VARCHAR(200) NOT NULL,
    estado VARCHAR(32) NOT NULL DEFAULT 'PENDIENTE',
    url_evidencia VARCHAR(2048) NOT NULL DEFAULT '',
    enlace_externo VARCHAR(2048) NOT NULL DEFAULT '',
    nombre_archivo VARCHAR(255) NOT NULL DEFAULT '',
    actualizado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uk_entregas_numero_semana (numero_semana)
);

CREATE TABLE IF NOT EXISTS evidencias_semana (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    numero_semana TINYINT UNSIGNED NOT NULL,
    nombre_archivo VARCHAR(255) NOT NULL,
    url_evidencia VARCHAR(2048) NOT NULL DEFAULT '',
    tipo_archivo VARCHAR(100) NOT NULL DEFAULT '',
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY idx_evidencias_numero_semana (numero_semana)
);

CREATE TABLE IF NOT EXISTS habilidades (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(120) NOT NULL,
    categoria VARCHAR(120) NOT NULL DEFAULT '',
    nivel VARCHAR(80) NOT NULL DEFAULT '',
    icono_url VARCHAR(2048) NOT NULL DEFAULT '',
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS proyectos (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    titulo VARCHAR(200) NOT NULL,
    slug VARCHAR(220) NOT NULL,
    descripcion_corta VARCHAR(500) NOT NULL DEFAULT '',
    descripcion_detallada TEXT NOT NULL,
    imagen_destacada VARCHAR(2048) NOT NULL DEFAULT '',
    url_demo VARCHAR(2048) NOT NULL DEFAULT '',
    url_github VARCHAR(2048) NOT NULL DEFAULT '',
    destacado BOOLEAN NOT NULL DEFAULT FALSE,
    orden INT NOT NULL DEFAULT 0,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uk_proyectos_slug (slug)
);

CREATE TABLE IF NOT EXISTS proyecto_habilidad (
    proyecto_id BIGINT UNSIGNED NOT NULL,
    habilidad_id BIGINT UNSIGNED NOT NULL,
    PRIMARY KEY (proyecto_id, habilidad_id),
    CONSTRAINT fk_proyecto_habilidad_proyecto
        FOREIGN KEY (proyecto_id) REFERENCES proyectos (id) ON DELETE CASCADE,
    CONSTRAINT fk_proyecto_habilidad_habilidad
        FOREIGN KEY (habilidad_id) REFERENCES habilidades (id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS mensajes_contacto (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(150) NOT NULL,
    email VARCHAR(254) NOT NULL,
    asunto VARCHAR(255) NOT NULL DEFAULT '',
    mensaje TEXT NOT NULL,
    leido BOOLEAN NOT NULL DEFAULT FALSE,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
);
