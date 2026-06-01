-- ============================================
-- SCRIPT SQL - CENTRO DE SALUD
-- Ejecutar en MySQL antes de correr el proyecto
-- ============================================

CREATE DATABASE IF NOT EXISTS centro_salud
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE centro_salud;

CREATE TABLE IF NOT EXISTS empleado (
    cc BIGINT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150),
    municipio_residencia VARCHAR(100),
    tipo VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS medico (
    cc BIGINT PRIMARY KEY,
    numero_licencia VARCHAR(50),
    especialidad VARCHAR(100),
    tipo_medico VARCHAR(50),
    FOREIGN KEY (cc) REFERENCES empleado(cc)
);

CREATE TABLE IF NOT EXISTS paciente (
    cc BIGINT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150),
    municipio_residencia VARCHAR(100),
    f_nacimiento DATE,
    cc_medico BIGINT,
    FOREIGN KEY (cc_medico) REFERENCES medico(cc)
);

-- Datos de ejemplo
INSERT INTO empleado (cc, nombre, direccion, municipio_residencia, tipo) VALUES
(11111111, 'Dr. Carlos Ramirez', 'Cra 5 #12-34', 'Bogota', 'MEDICO'),
(22222222, 'Dra. Laura Gomez', 'Calle 10 #45-67', 'Medellin', 'MEDICO');

INSERT INTO medico (cc, numero_licencia, especialidad, tipo_medico) VALUES
(11111111, 'MED-2020-001', 'Cardiologia', 'ESPECIALISTA'),
(22222222, 'MED-2019-002', 'Medicina General', 'GENERAL');

INSERT INTO paciente (cc, nombre, direccion, municipio_residencia, f_nacimiento, cc_medico) VALUES
(33333333, 'Juan Perez Lopez', 'Av 1 #23-45', 'Bogota', '1990-05-15', 11111111),
(44444444, 'Maria Torres Ruiz', 'Cra 8 #9-10', 'Bogota', '1985-11-20', 22222222);
