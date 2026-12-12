-- Datos iniciales sin usuarios ni contraseñas de demostración.
-- INSERT IGNORE permite ejecutar este archivo sin sobrescribir el perfil editado.

INSERT IGNORE INTO perfil (id, nombre, titulo, biografia)
VALUES (
    1,
    'Fernando Arias',
    'Desarrollo web y software',
    'Portafolio profesional de Fernando Arias (ByTiga), con proyectos, habilidades y evidencias de desarrollo web.'
);

INSERT IGNORE INTO entregas_semanales (numero_semana, codigo_semana, titulo, estado) VALUES
(1, 'S01', 'Semana 01', 'PENDIENTE'),
(2, 'S02', 'Semana 02', 'PENDIENTE'),
(3, 'S03', 'Semana 03', 'PENDIENTE'),
(4, 'S04', 'Semana 04', 'PENDIENTE'),
(5, 'S05', 'Semana 05', 'PENDIENTE'),
(6, 'S06', 'Semana 06', 'PENDIENTE'),
(7, 'S07', 'Semana 07', 'PENDIENTE'),
(8, 'S08', 'Semana 08', 'PENDIENTE'),
(9, 'S09', 'Semana 09', 'PENDIENTE'),
(10, 'S10', 'Semana 10', 'PENDIENTE'),
(11, 'S11', 'Semana 11', 'PENDIENTE'),
(12, 'S12', 'Semana 12', 'PENDIENTE'),
(13, 'S13', 'Semana 13', 'PENDIENTE'),
(14, 'S14', 'Semana 14', 'PENDIENTE'),
(15, 'S15', 'Semana 15', 'PENDIENTE'),
(16, 'S16', 'Semana 16', 'PENDIENTE');
