SHOW CHARACTER SET;

SHOW COLLATION;

SELECT @@character_set_database, @@collation_database;

CREATE DATABASE ejemplo1;
USE ejemplo1;
CREATE TABLE alumno (
    dni CHAR(9),
    nombre VARCHAR(20),
    apellidos VARCHAR(50),
    fecha_nac DATE,
    domicilio VARCHAR(100),
    telefono VARCHAR(12)
);

INSERT INTO alumno VALUES('12345678R', 'Alexis', 'Rivera Santiago', '2002-02-02', 'Codorniz 4 29639 Santangelo', '222447766');
