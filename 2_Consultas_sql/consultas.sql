-- Active: 1755737509921@@127.0.0.1@3306@proyecto_portafolio5
-- DDL: Estructura de Base de Datos 

-- Base de datos: 
CREATE DATABASE IF NOT EXISTS proyecto_portafolio5;
USE proyecto_portafolio5;


-- 1. Tabla: estudiantes (Lista de estudiantes a certificar)

CREATE TABLE estudiantes (
  id_estudiante INT AUTO_INCREMENT PRIMARY KEY,
  nombre_completo VARCHAR(150) NOT NULL,
  seccion VARCHAR(50) NOT NULL,
  UNIQUE KEY UQ_estudiante_seccion (nombre_completo, seccion)
);

-- 2. Tabla: modulos 

CREATE TABLE modulos (
  id_modulo INT AUTO_INCREMENT PRIMARY KEY,
  nombre_modulo VARCHAR(100) NOT NULL UNIQUE,
  orden_modulo INT NOT NULL
);

-- 3. Tabla: progreso_tareas_modulo (Rastrea la finalización de tareas por módulo)

CREATE TABLE progreso_tareas_modulo (
  id_progreso_tarea INT AUTO_INCREMENT PRIMARY KEY,
  id_estudiante INT NOT NULL,
  id_modulo INT NOT NULL
  );

ALTER TABLE progreso_tareas_modulo
ADD CONSTRAINT FK_progreso_estudiante
FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiante)
ON DELETE CASCADE;

ALTER TABLE progreso_tareas_modulo
ADD CONSTRAINT FK_progreso_modulo
FOREIGN KEY (id_modulo) REFERENCES modulos(id_modulo)
ON DELETE RESTRICT;

ALTER TABLE progreso_tareas_modulo
ADD CONSTRAINT UQ_progreso_tarea
UNIQUE KEY (id_estudiante, id_modulo);

-- 4. Tabla: certificacion_general (Estatus certificación)
CREATE TABLE certificacion_general (
  id_certificacion INT AUTO_INCREMENT PRIMARY KEY,
  id_estudiante INT NOT NULL UNIQUE, 
  asistencia_porcentaje DECIMAL(5, 2) NOT NULL,   -- Requisito: Asistencia General (Debe ser >= 75)
  puntaje_examen DECIMAL(5, 2) NOT NULL,   -- Requisito: Examen Único de Certificación (Debe ser >= 60)
  estado_certificacion ENUM('Aprobado', 'No Aprobado', 'Pendiente') NOT NULL DEFAULT 'Pendiente', -- Estado FINAL de la certificación
  FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiante) ON DELETE CASCADE,
  -- Restricciones CHECK para los requisitos que se pueden validar con un solo valor
  CONSTRAINT CHK_asistencia_general CHECK (asistencia_porcentaje >= 75.00),
  CONSTRAINT CHK_puntaje_examen_final CHECK (puntaje_examen >= 60.00)
  
);

ALTER TABLE progreso_tareas_modulo
ADD COLUMN tareas_completadas BOOLEAN NOT NULL DEFAULT FALSE;