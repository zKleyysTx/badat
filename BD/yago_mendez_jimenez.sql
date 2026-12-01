# PARTE A - DISEÑO FÍSICO DE BASES DE DATOS
DROP DATABASE IF EXISTS sistema_biblioteca;
CREATE DATABASE sistema_biblioteca CHARSET utf8mb4;
USE sistema_biblioteca;

-- 1. Tabla socios
CREATE TABLE socios (
	id_socio INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    dni CHAR(9) UNIQUE NOT NULL,
    fecha_alta DATE NOT NULL,
    tipo_socio ENUM('Infantil', 'Adulto', 'Senior') NOT NULL
);

-- 2. Tabla libros
CREATE TABLE libros (
	id_libro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(50) NOT NULL,
    autor VARCHAR(50) NOT NULL,
    isbn CHAR(13) UNIQUE,
    fecha_publicacion VARCHAR(4),
    estado ENUM('Disponible', 'Prestado', 'Extraviado') NOT NULL
);

-- 3. Tabla préstamos
CREATE TABLE prestamos (
	id_prestamo INT AUTO_INCREMENT PRIMARY KEY,
    id_socio INT,
    id_libro INT,
    fecha_prestamo DATE NOT NULL,
    fecha_devolucion DATE NOT NULL,
    FOREIGN KEY (id_socio) REFERENCES socios(id_socio),
    FOREIGN KEY (id_libro) REFERENCES libros(id_libro),
    UNIQUE (id_socio, id_libro)
);


# PARTE B - GESTIÓN DE USUARIOS Y ROLES
-- 1. Crear un usuario llamado biblioteca_app que solo pueda conectarse desde localhost y cuya
-- contraseña sea LibPass$2026
DROP USER IF EXISTS 'biblioteca_app'@'localhost';
CREATE USER 'biblioteca_app'@'localhost' IDENTIFIED BY 'LibPass$2026';

-- 2. Crea un rol llamado rol_consulta con permisos de consulta (SELECT) sobre todas las
-- tablas de la base de datos sistema_biblioteca
DROP ROLE IF EXISTS rol_consulta;
CREATE ROLE rol_consulta;
GRANT SELECT ON sistema_biblioteca.* TO rol_consulta;

-- 3. Crear un rol llamado rol_gestion con permisos de inserción y actualización (INSERT,
-- UPDATE) sobre todas las tablas de la base de datos sistema_biblioteca
DROP ROLE IF EXISTS rol_gestion;
CREATE ROLE rol_gestion;
GRANT INSERT, UPDATE ON sistema_biblioteca.* TO rol_gestion;

-- 4. Asignar ambos roles al usuario biblioteca_app y dejar activo por defecto únicamente
-- el rol de consulta
GRANT rol_consulta, rol_gestion TO 'biblioteca_app'@'localhost';
SET DEFAULT ROLE rol_consulta TO 'biblioteca_app'@'localhost';

-- 5. Elimina la cuenta del usuario biblioteca_app y todos los roles creados anteriormente
DROP USER 'biblioteca_app'@'localhost';
DROP ROLE rol_consulta, rol_gestion;
