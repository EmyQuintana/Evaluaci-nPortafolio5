-- MANIPULACIÓN DE DATOS DDL: ALTER, DROP, TRUNCATE.

-- ALTER TABLE: Modificación de la estructura

-- Problema: Es necesario añadir la fecha de nacimiento del estudiante por requerimiento legal.
-- Solución: Añadir una nueva columna 'fecha_nacimiento' a la tabla 'estudiantes'.
ALTER TABLE estudiantes
ADD COLUMN fecha_nacimiento DATE NULL AFTER seccion;

-- Problema: Se necesita rastrear el tipo de sección en la que se encuentra el estudiante.
-- Solución: Modificar la longitud del campo 'seccion' para permitir más detalle.
ALTER TABLE estudiantes
MODIFY seccion VARCHAR(100) NOT NULL;

-- TRUNCATE TABLE: Eliminación de Datos

-- Problema: La tabla de tareas completadas necesita reiniciarse al inicio de un nuevo año académico.
-- Solución: Eliminar todos los registros de la tabla de progreso de tareas.
TRUNCATE TABLE progreso_tareas_modulo;

-- DROP TABLE: Eliminación de Objetos

-- Problema: La tabla 'modulos' ya no es necesaria si la información de los módulos se maneja desde una fuente externa.

DROP TABLE IF EXISTS modulos;