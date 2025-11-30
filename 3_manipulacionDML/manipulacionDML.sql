-- Manipulación DML: Consultas de Inserción, Actualización y Eliminación.

-- 1. Insertar Módulos (Tabla de referencia)
INSERT INTO modulos (nombre_modulo, orden_modulo) VALUES
('Modulo 1', 1), 
('Modulo 2', 2), 
('Modulo 3', 3), 
('Modulo 4', 4), 
('Modulo 5', 5), 
('Modulo 6', 6), 
('Modulo 7', 7), 
('Modulo 8', 8), 
('Modulo 9', 9);


-- 2. Insertar Estudiantes
INSERT INTO estudiantes (nombre_completo, seccion) VALUES
('Jorge Cardenas','Seccion A'), 
('Linwi Vargas','Seccion A'),      
('Emily Quintana','Seccion B');     


-- 3. Insertar Progreso General de Certificación

-- Jorge Cardenas: (90.0% Asistencia, 85.0 Examen)
INSERT INTO certificacion_general (id_estudiante, asistencia_porcentaje, puntaje_examen, estado_certificacion) VALUES
((SELECT id_estudiante FROM estudiantes WHERE nombre_completo = 'Jorge Cardenas'), 90.00, 85.0, 'Pendiente');

-- Linwi Vargas: (80.0% Asistencia, 65.0 Examen)
INSERT INTO certificacion_general (id_estudiante, asistencia_porcentaje, puntaje_examen, estado_certificacion) VALUES
((SELECT id_estudiante FROM estudiantes WHERE nombre_completo = 'Linwi Vargas'), 80.00, 65.0, 'Pendiente');

-- Emily Quintana: (75.0% Asistencia, 70.0 Examen)
INSERT INTO certificacion_general (id_estudiante, asistencia_porcentaje, puntaje_examen, estado_certificacion) VALUES
((SELECT id_estudiante FROM estudiantes WHERE nombre_completo = 'Emily Quintana'), 75.00, 70.0, 'Pendiente');


-- 4. Insertar Progreso de Tareas por Módulo (progreso_tareas_modulo)

-- Escenario Jorge Cardenas: CUMPLIMIENTO TOTAL de TAREAS
INSERT INTO progreso_tareas_modulo (id_estudiante, id_modulo, tareas_completadas)
SELECT 
    estudiantes.id_estudiante, modulos.id_modulo, TRUE
FROM estudiantes 
CROSS JOIN modulos 
WHERE estudiantes.nombre_completo = 'Jorge Cardenas';

-- Escenario Linwi Vargas: INCOMPLETO (Falta un módulo - Modulo 4).
INSERT INTO progreso_tareas_modulo (id_estudiante, id_modulo, tareas_completadas)
SELECT 
    estudiantes.id_estudiante, modulos.id_modulo, TRUE
FROM estudiantes
CROSS JOIN modulos 
WHERE estudiantes.nombre_completo = 'Linwi Vargas' 
  AND modulos.nombre_modulo != 'Modulo 4';

-- Escenario Emily Quintana: CUMPLIMIENTO TOTAL de TAREAS 
INSERT INTO progreso_tareas_modulo (id_estudiante, id_modulo, tareas_completadas)
SELECT 
    estudiantes.id_estudiante, modulos.id_modulo, TRUE
FROM estudiantes
CROSS JOIN modulos 
WHERE estudiantes.nombre_completo = 'Emily Quintana';

--  Actualización de Datos

-- Problema: El porcentaje de asistencia de Emily Quintana fue registrado erróneamente (75.00).
-- Solución: Actualizar el porcentaje de asistencia general (a 85.00).
UPDATE certificacion_general
SET asistencia_porcentaje = 85.00
WHERE id_estudiante = (SELECT id_estudiante FROM estudiantes WHERE nombre_completo = 'Emily Quintana');

-- Problema: Linwi Vargas finalmente completó las tareas del Módulo 4 (solucionado con INSERT).
-- Solución: Insertar el registro de finalización de tareas faltante para el Módulo 4.
INSERT INTO progreso_tareas_modulo (id_estudiante, id_modulo, tareas_completadas)
VALUES (
    (SELECT id_estudiante FROM estudiantes WHERE nombre_completo = 'Linwi Vargas'), 
    (SELECT id_modulo FROM modulos WHERE nombre_modulo = 'Modulo 4'), 
    TRUE
);

-- DELETE: Eliminación de Datos

-- Problema: Emily Quintana ha sido eliminada del programa.
-- Solución: Eliminar el registro del estudiante.
DELETE FROM estudiantes
WHERE nombre_completo = 'Emily Quintana';