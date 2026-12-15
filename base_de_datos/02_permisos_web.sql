-- Ejecutar DESPUÉS de 01_prueba5.sql
USE gimnasio;
CREATE USER IF NOT EXISTS 'app_web'@'%' IDENTIFIED BY 'AppWeb#2026';
GRANT SELECT, INSERT, UPDATE, DELETE, EXECUTE ON gimnasio.* TO 'app_web'@'%';
-- La página llama procedimientos y funciones: necesita EXECUTE
GRANT EXECUTE ON gimnasio.* TO 'app_web'@'localhost';
-- Los datos de prueba se cargan antes de los triggers: se ajustan los cupos
UPDATE horario_clase h
JOIN clase_grupal c ON c.ID_Clase = h.Clase_Grupal_ID_Clase
SET h.Cupos_Disponibles = c.Capacidad_Maxima -
    (SELECT COUNT(*) FROM inscripcion_clase i WHERE i.Horario_Clase_ID_Horario = h.ID_Horario)
WHERE h.ID_Horario > 0;
