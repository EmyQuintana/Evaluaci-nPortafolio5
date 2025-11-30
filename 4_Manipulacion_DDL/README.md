📄 Documentación del código DDL (Mantenimiento, Modificación)

Este archivocontiene sentencias del Lenguaje de Definición de Datos (DDL) que demuestran la capacidad de modificación, limpieza y eliminación de objetos de la base de datos, cumpliendo con el requisito de mantención de estructuras.

🛠️ 1. Modificación de Estructuras (ALTER TABLE)
Requisito: Adaptación y Evolución
Se utiliza ALTER TABLE para adaptar la estructura de las tablas a nuevos requisitos funcionales o legales sin perder los datos existentes.

ALTER TABLE estudiantes ADD COLUMN fecha_nacimiento DATE NULL AFTER seccion;: Añade la fecha de nacimiento del estudiante por requerimiento legal. 
ALTER TABLE estudiantes MODIFY seccion VARCHAR(100) NOT NULL;: Modifica la longitud del campo seccion para permitir mayor detalle en el registro.

🗑️ 2. Limpieza y Eliminación de Objetos
Limpieza Masiva (TRUNCATE TABLE)
La sentencia TRUNCATE TABLE permite eliminar todos los registros de una tabla de manera eficiente, manteniendo la estructura intacta.

TRUNCATE TABLE progreso_tareas_modulo;: Elimina todos los registros de progreso de tareas. 
Lógica: Se utiliza para reiniciar la tabla de progreso de tareas al comienzo de un nuevo ciclo académico.

🛑 Eliminación de Objetos (DROP TABLE)
La sentencia DROP TABLE elimina por completo una tabla de la base de datos.

DROP TABLE IF EXISTS modulos;: Elimina la tabla modulos. 
Lógica: Se aplica si la tabla de referencia modulos ya no es necesaria y la información se gestiona desde un sistema externo.

📌 Ejemplo de DDL Avanzado:
Se incluye un ejemplo de la sentencia DDL clave de eliminación.

DROP TABLE IF EXISTS modulos;