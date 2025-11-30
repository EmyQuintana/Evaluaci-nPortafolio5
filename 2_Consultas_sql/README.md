# 📄 Documentación del código DDL

Este Archivo implementa el Lenguaje de Definición de Datos (DDL), crucial para construir el esquema de la base de datos de "Certificación General del Bootcamp".

---

## 🛠️ 1. Creación de la estructura base (CREATE TABLE)

El script define las 4 tablas principales para el seguimiento de la certificación, con la finalidad de aplicar las reglas de negocio directamente en el esquema mediante `PRIMARY KEY`, `FOREIGN KEY` y `CHECK constraints`.

### 📋 Tablas Creadas:

1.  **`estudiantes`**: Almacena el registro de los participantes (`id_estudiante`, `nombre_completo`, `seccion`).
2.  **`modulos`**: Tabla de referencia con la lista de módulos del bootcamp (`id_modulo`, `nombre_modulo`).
3.  **`progreso_tareas_modulo`**: Tabla intermedia (M:N) que rastrea la finalización de tareas de cada estudiante en cada módulo.
4.  **`certificacion_general`**: Almacena los requisitos globales del bootcamp (`asistencia_porcentaje`, `puntaje_examen`) y el **estado final de certificación**.

### 🔒 Integridad y Reglas de Negocio

Se establecen `CHECK constraints` en la tabla `certificacion_general` para asegurar los requisitos mínimos:
* `CHK_asistencia_general`: Asistencia $\ge 75.00$
* `CHK_puntaje_examen_final`: Examen $\ge 60.00$
