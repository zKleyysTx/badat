-- APUNTES DDL

-- Muestra todas las bases de datos existentes en el servidor
SHOW DATABASES;

-- Crea una base de datos llamada ejemplo2 con el juego de caracteres UTF8
CREATE DATABASE ejemplo2 CHARACTER SET utf8;

-- Selecciona la base de datos ejemplo2
USE ejemplo2;

-- Muestra los valores de las variables del sistema character_set_database y collation_database
-- Estas variables muestran el código de caracteres y el cotejamiento que usa la base de datos
SELECT @@character_set_database, @@collation_database;

-- Visualiza la sentencia SQL que creó la base de datos ejemplo2
SHOW CREATE DATABASE ejemplo2;

-- Borra la base de datos ejemplo2
DROP DATABASE ejemplo2;

-- Borra la base de datos proveedores si existe
DROP DATABASE IF EXISTS proveedores;

-- Crea la base de datos proveedores con el juego de caracteres UTF8MB4
CREATE DATABASE proveedores CHARSET utf8mb4;

-- Selecciona la base de datos proveedores
USE proveedores;

-- Crea la tabla categoría
CREATE TABLE categoria (
	-- La columna id es una clave primaria entera sin signo con autoincremento
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    -- La columna nombre es un varchar de longitud 100 que no admite valores nulos
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE pieza (
	-- La columna id es una clave primaria entera sin signo con autoincremento
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    -- La columna nombre es un varchar de longitud 100 que no admite valores nulos
    nombre VARCHAR(100) NOT NULL,
    -- La columna color es un varchar de longitud 50 que no admite valores nulos
    color VARCHAR(50) NOT NULL,
    -- La columna precio guarda valores decimales de 7 dígitos en total y 2 decimales
    -- No admite valores nulos y estos valores serán mayores que 8
    precio DECIMAL(7,2) NOT NULL CHECK (precio > 0),
    -- La columna id_categoria almacenará valores enteros sin signo
    -- No admite valores nulos
    id_categoria INT UNSIGNED NOT NULL,
    -- La columna id_categoria es una clave foránea que referencia a la columna id de la tabla categoria,
    -- que es clave primaria
    FOREIGN KEY (id_categoria) REFERENCES categoria(id)
);

-- Se inserta una fila en la tabla categoria
INSERT INTO categoria(nombre) VALUES ("Herramientas");
-- Muestra las filas que hay en la tabla categoria
SELECT * FROM categoria;

INSERT INTO pieza(nombre, color, precio, id_categoria) VALUES ("Alicate", "Negro", 5.45, 1);
SELECT * FROM pieza;

-- Se crea la base de datos de una agencia de viajes
DROP DATABASE IF EXISTS agencia;
CREATE DATABASE agencia CHARSET utf8mb4;
USE agencia;

CREATE TABLE turista (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    telefono VARCHAR(9) NOT NULL
);

INSERT INTO turista(nombre, apellidos, direccion, telefono) 
VALUES ("Mark", "Tilbury Smith", "C. Miami, 5 29750", "739665429"),
("Alex", "Trujillo Cuadrado", "C. Manuela, 3 29380", "543778899");
SELECT * FROM turista;


CREATE TABLE hotel (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    ciudad VARCHAR(25) NOT NULL,
    plazas INT UNSIGNED NOT NULL DEFAULT 0,
    telefono VARCHAR(9) NOT NULL
);

INSERT INTO hotel(nombre, direccion, ciudad, plazas, telefono) 
VALUES ("Benalma", "Av. de la Armada, 5 29630", "Benalmadena", 600, "764095429"),
("Poniente", "C. Viento, 5 29639", "Benalmadena", 700, "765339900");
SELECT * FROM hotel;

CREATE TABLE reserva (
	id_turista INT UNSIGNED NOT NULL,
	id_hotel INT UNSIGNED NOT NULL,
	fecha_entrada DATETIME NOT NULL,
	fecha_salida DATETIME NOT NULL,
	regimen ENUM('MP', 'PC'),
	PRIMARY KEY (id_turista, id_hotel),
	FOREIGN KEY (id_turista) REFERENCES turista(id),
    FOREIGN KEY (id_hotel) REFERENCES hotel(id)
);

INSERT INTO reserva(id_turista, id_hotel, fecha_entrada, fecha_salida, regimen)
VALUES (1, 1, "2026-07-14 12:00", "2026-07-20 11:00", "PC"),
(2, 2, "2026-08-21 10:00", "2026-08-28 11:30", "PC");
SELECT * FROM reserva;

-- Base de datos hotel con "ON DELETE CASCADE"
DROP DATABASE IF EXISTS agencia;
CREATE DATABASE agencia CHARSET utf8mb4;
USE agencia;

CREATE TABLE turista (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    telefono VARCHAR(9) NOT NULL
);

INSERT INTO turista(nombre, apellidos, direccion, telefono)
VALUES ("Mark", "Tilbury Smith", "C. Miami, 5 29750", "739665429"),
("Alex", "Trujillo Cuadrado", "C. Manuela, 3 29380", "543778899");
SELECT * FROM turista;


CREATE TABLE hotel (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    ciudad VARCHAR(25) NOT NULL,
    plazas INT UNSIGNED NOT NULL DEFAULT 0,
    telefono VARCHAR(9) NOT NULL
);

INSERT INTO hotel(nombre, direccion, ciudad, plazas, telefono)
VALUES ("Benalma", "Av. de la Armada, 5 29630", "Benalmadena", 600, "764095429"),
("Poniente", "C. Viento, 5 29639", "Benalmadena", 700, "765339900");
SELECT * FROM hotel;

CREATE TABLE reserva (
	id_turista INT UNSIGNED NOT NULL,
	id_hotel INT UNSIGNED NOT NULL,
	fecha_entrada DATETIME NOT NULL,
	fecha_salida DATETIME NOT NULL,
	regimen ENUM('MP', 'PC'),
	PRIMARY KEY (id_turista, id_hotel),
	FOREIGN KEY (id_turista) REFERENCES turista(id) ON DELETE CASCADE,
    FOREIGN KEY (id_hotel) REFERENCES hotel(id)
);

INSERT INTO reserva(id_turista, id_hotel, fecha_entrada, fecha_salida, regimen)
VALUES (1, 1, "2026-07-14 12:00", "2026-07-20 11:00", "PC"),
(2, 2, "2026-08-21 10:00", "2026-08-28 11:30", "PC");
SELECT * FROM reserva;

DELETE FROM turista WHERE id = 1;

-- Base de datos hotel con "ON DELETE SET NULL"
DROP DATABASE IF EXISTS agencia;
CREATE DATABASE agencia CHARSET utf8mb4;
USE agencia;

CREATE TABLE turista (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    telefono VARCHAR(9) NOT NULL
);

INSERT INTO turista(nombre, apellidos, direccion, telefono)
VALUES ("Mark", "Tilbury Smith", "C. Miami, 5 29750", "739665429"),
("Alex", "Trujillo Cuadrado", "C. Manuela, 3 29380", "543778899");
SELECT * FROM turista;


CREATE TABLE hotel (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    ciudad VARCHAR(25) NOT NULL,
    plazas INT UNSIGNED NOT NULL DEFAULT 0,
    telefono VARCHAR(9) NOT NULL
);

INSERT INTO hotel(nombre, direccion, ciudad, plazas, telefono)
VALUES ("Benalma", "Av. de la Armada, 5 29630", "Benalmadena", 600, "764095429"),
("Poniente", "C. Viento, 5 29639", "Benalmadena", 700, "765339900");
SELECT * FROM hotel;

CREATE TABLE reserva (
	id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_turista INT UNSIGNED,
	id_hotel INT UNSIGNED,
	fecha_entrada DATETIME NOT NULL,
	fecha_salida DATETIME NOT NULL,
	regimen ENUM('MP', 'PC'),
    UNIQUE (id_turista, id_hotel),
	FOREIGN KEY (id_turista) REFERENCES turista(id) ON DELETE SET NULL,
    FOREIGN KEY (id_hotel) REFERENCES hotel(id) ON DELETE SET NULL
);

INSERT INTO reserva(id_turista, id_hotel, fecha_entrada, fecha_salida, regimen)
VALUES (1, 1, "2026-07-14 12:00", "2026-07-20 11:00", "PC"),
(2, 2, "2026-08-21 10:00", "2026-08-28 11:30", "PC");
SELECT * FROM reserva;

-- DELETE FROM turista WHERE id=1;
-- DELETE FROM hotel WHERE id=1;

-- DROP TABLE agencia.reserva;
-- DROP TABLE agencia.turista;

-- La sentencia ALTER TABLE permite modificar la estructura de una tabla
-- Se modifica el tipo de datos de la columna
ALTER TABLE hotel MODIFY nombre VARCHAR(30) NOT NULL;

-- Se cambia el nombre de una columna
ALTER TABLE hotel CHANGE nombre nombre_hotel VARCHAR(30) NOT NULL;
ALTER TABLE hotel CHANGE nombre_hotel nombre VARCHAR(30) NOT NULL;

-- Se fija el valor por defecto de la columna regimen en 'MP'
ALTER TABLE reserva ALTER regimen SET DEFAULT 'MP';

-- Se elimina el valor por defecto de la columna regimen de la tabla reserva
ALTER TABLE reserva ALTER regimen DROP DEFAULT;

-- Se añade una columna nueva a la tabla hotel
ALTER TABLE hotel ADD num_estrellas INT CHECK (num_estrellas > 0 AND num_estrellas <= 5);

-- Se borra la columna num_estrellas de la tabla hotel
ALTER TABLE hotel DROP num_estrellas;

-- Se añade la columna num_estrellas después de la columna nombre
ALTER TABLE hotel ADD num_estrellas INT CHECK (num_estrellas > 0 AND num_estrellas <= 5) AFTER nombre;
DESCRIBE hotel;

INSERT INTO hotel(nombre, direccion, ciudad, plazas, telefono, num_estrellas)
VALUES('Málaga Palace', 'Larios 11', 'Málaga', 250, 267985427, 4);

-- Se muestra las tablas de la base de datos
SHOW TABLES;

-- Muestra la estructura de la tabla hotel
DESCRIBE hotel;

-- Muestra la sentencia CREATE TABLE que creó la tabla hotel
SHOW CREATE TABLE hotel;
