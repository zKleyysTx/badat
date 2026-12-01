# DISEÑO FÍSICO DE BASES DE DATOS
DROP DATABASE IF EXISTS plataforma_proyectos;
CREATE DATABASE plataforma_proyectos CHARSET utf8mb4;
USE plataforma_proyectos;

CREATE TABLE desarrolladores (
	id_desarrollador INT AUTO_INCREMENT PRIMARY KEY,
    usuario VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    fecha_registro DATE NOT NULL,
    nivel_experiencia ENUM('Junior', 'Mid', 'Senior') NOT NULL,
    CONSTRAINT uq_desarrolladores_usuario UNIQUE (usuario),
    CONSTRAINT uq_desarrolladores_email UNIQUE (email)
);

CREATE TABLE proyectos (
	id_proyecto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    descripcion TEXT,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME,
    estado ENUM('Planificado', 'En desarrollo', 'Finalizado') NOT NULL
);

CREATE TABLE asignaciones (
	id_asignacion INT AUTO_INCREMENT PRIMARY KEY,
    id_desarrollador INT NOT NULL,
    id_proyecto INT NOT NULL,
    rol VARCHAR(50) NOT NULL,
    fecha_asignacion DATE NOT NULL,
    CONSTRAINT fk_asignaciones_desarrolladores
		FOREIGN KEY (id_desarrollador) REFERENCES desarrolladores(id_desarrollador),
	CONSTRAINT fk_asignaciones_proyectos
		FOREIGN KEY (id_proyecto) REFERENCES proyectos(id_proyecto),
	CONSTRAINT uq_desarrollador_proyecto
		UNIQUE (id_desarrollador, id_proyecto)
);

# GESTIÓN DE USUARIOS Y ROLES
-- 1. Crear un usuario llamado proyectos_app que solo pueda conectarse desde localhost y cuya contraseña
-- sea DevPass$2026
DROP USER IF EXISTS 'proyectos_app'@'localhost';
CREATE USER 'proyectos_app'@'localhost' IDENTIFIED BY 'DevPass$2026';

-- 2. Crear un rol llamado rol_lectura con permisos de consulta (SELECT) sobre todas las
-- tablas de la base de datos plataforma_proyectos
DROP ROLE IF EXISTS rol_lectura;
CREATE ROLE rol_lectura;
GRANT SELECT ON plataforma_proyectos.* TO rol_lectura;

-- 3. Crear un rol llamado rol_edicion con permisos de inserción y actualización
-- (INSERT, UPDATE) sobre todas las tablas
DROP ROLE IF EXISTS rol_edicion;
CREATE ROLE rol_edicion;
GRANT INSERT, UPDATE ON plataforma_proyectos.* TO rol_edicion;

-- 4. Asignar ambos roles al usuario proyectos_app y dejar activo por defecto únicamente el
-- rol de lectura
GRANT rol_lectura, rol_edicion TO 'proyectos_app'@'localhost';
SET DEFAULT ROLE rol_lectura TO 'proyectos_app'@'localhost';

-- 5. Elimina la cuenta del usuario proyectos_app y todos los roles creados anteriormente
DROP USER IF EXISTS 'proyectos_app'@'localhost';
DROP ROLE rol_lectura, rol_edicion;
