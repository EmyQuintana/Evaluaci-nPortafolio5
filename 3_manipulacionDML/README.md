# 📄 Documentación del código DML

Este Archivo implementa el Lenguaje de Manipulación de Datos (DML) para insertar y modificar los datos de prueba en la base de datos de "Certificación General".

---

## 1. Inserción de datos iniciales (INSERT)

Se insertan datos iniciales en las 4 tablas, incluyendo estudiantes específicos y su progreso de cumplimiento:

* **`modulos`**: Se insertan los módulos de 'Modulo 1' a 'Modulo 9'.
* **`estudiantes`**: Se registran **Jorge Cardenas**, **Linwi Vargas** y **Emily Quintana**.
* **`certificacion_general`**: Se registra el progreso general de los estudiantes (Asistencia y Examen).
* **`progreso_tareas_modulo`**: Se registra el cumplimiento de tareas por módulo:
    * **Jorge Cardenas**: Cumplimiento total (100%).
    * **Linwi Vargas**: Cumplimiento incompleto inicial (Falta 'Modulo 4').
    * **Emily Quintana**: Cumplimiento total (100%).

---

## 🔄 2. Actualización de registros (UPDATE y INSERT DML)

Se utilizan sentencias DML para simular correcciones y eventos en el bootcamp:

* **`UPDATE certificacion_general`**: Se corrige el porcentaje de asistencia de Emily Quintana.
* **`INSERT INTO progreso_tareas_modulo`**: Se registra la finalización tardía del 'Modulo 4' por parte de Linwi Vargas (simulando que cumplió el requisito de tareas del módulo).

---

## 🗑️ 3. Eliminación de registros (DELETE)

* **`DELETE FROM estudiantes`**: Se elimina el registro de Emily Quintana. Gracias a la integridad referencial (`ON DELETE CASCADE`), todos sus registros asociados en `certificacion_general` y `progreso_tareas_modulo` son eliminados automáticamente.