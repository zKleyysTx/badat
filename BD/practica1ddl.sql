DROP DATABASE IF EXISTS instituto;
CREATE DATABASE instituto CHARSET utf8mb4;
USE instituto;
SHOW CREATE DATABASE instituto;

CREATE TABLE profesores (
	dni CHAR(9) PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL,
    direccion VARCHAR(50) NOT NULL,
    telefono VARCHAR(15) NOT NULL
);

CREATE TABLE modulos (
	codigo VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL,
    curso VARCHAR(10) NOT NULL,
    dni_profesor CHAR(9),
    CONSTRAINT dni_profesor_fk
    FOREIGN KEY (dni_profesor) REFERENCES profesores(dni)
);

CREATE TABLE alumnos (
	n_exp VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL,
    fecha_nac DATE NOT NULL,
    n_exp_delegado VARCHAR(10),
    grupo VARCHAR(10) NOT NULL,
    FOREIGN KEY (n_exp_delegado) REFERENCES alumnos(n_exp)
);

CREATE TABLE matriculaciones (
	n_exp_alumno VARCHAR(10),
    codigo_modulo VARCHAR(10),
    PRIMARY KEY (n_exp_alumno, codigo_modulo),
    FOREIGN KEY (n_exp_alumno) REFERENCES alumnos(n_exp)
);

-- Modificación de Estructura y Definición de Tipos (ALTER TABLE)
ALTER TABLE modulos
DROP FOREIGN KEY dni_profesor_fk;

ALTER TABLE modulos
DROP PRIMARY KEY;

ALTER TABLE modulos
MODIFY codigo INT(4) ZEROFILL;

ALTER TABLE modulos
ADD PRIMARY KEY (codigo);

ALTER TABLE modulos
ADD CONSTRAINT dni_profesor_fk
FOREIGN KEY (dni_profesor) REFERENCES profesores(dni);

ALTER TABLE matriculaciones
MODIFY codigo_modulo INT(4) ZEROFILL;

ALTER TABLE matriculaciones
ADD CONSTRAINT codigo_modulo_fk
FOREIGN KEY (codigo_modulo) REFERENCES modulos(codigo);

-- SENTENCIAS ALTER TABLE

-- Creación e Inicialización de la Base de Datos
DROP DATABASE IF EXISTS ejemplos_alter;
CREATE DATABASE ejemplos_alter CHARSET utf8mb4;
USE ejemplos_alter;

-- Creación de la tabla inicial
CREATE TABLE usuario (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre_de_usuario VARCHAR(25),
    rol ENUM('Estudiante', 'Profesor') NOT NULL
);

-- Modificación y Renombrado de Columnas
ALTER TABLE usuario
MODIFY nombre_de_usuario VARCHAR(50) NOT NULL;

ALTER TABLE usuario
CHANGE nombre_de_usuario nombre VARCHAR(50) NOT NULL;

-- Gestión de Valores por Defecto (DEFAULT)
ALTER TABLE usuario
ALTER COLUMN rol SET DEFAULT 'Profesor';

ALTER TABLE usuario
ALTER COLUMN rol DROP DEFAULT;

-- Adición y Posicionamiento de Columnas
ALTER TABLE usuario
ADD COLUMN fecha_nacimiento DATE NOT NULL;

ALTER TABLE usuario
ADD COLUMN apellido1 VARCHAR(50) AFTER nombre;

ALTER TABLE usuario
ADD COLUMN apellido2 VARCHAR(50) AFTER apellido1;

-- Eliminación de Columnas y Consultas de Catálogo DDL 
ALTER TABLE usuario
DROP COLUMN fecha_nacimiento;

DESCRIBE usuario;

SHOW TABLES;

SHOW CREATE TABLE usuario;
