DROP DATABASE IF EXISTS escuela;
CREATE DATABASE escuela CHARSET utf8mb4;
USE escuela;
SELECT @@character_set_database, @@collation_database;
SHOW CREATE DATABASE escuela;

CREATE TABLE alumnos (
	ID_Alumno INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Apellidos VARCHAR(100) NOT NULL,
    Curso VARCHAR(15) NOT NULL
);

INSERT INTO alumnos (Nombre, Apellidos, Curso)
VALUES ("Ana", "Pérez López", "1º ESO"), ("Juan", "Torres Ruiz", "1º ESO"), ("Lucía", "Martínez Gil", "2º ESO");
SELECT * FROM alumnos;

CREATE TABLE profesores (
	ID_Profesor INT UNSIGNED PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Apellidos VARCHAR(100) NOT NULL,
    Especialidad VARCHAR(50) NOT NULL
);

INSERT INTO profesores
VALUES (10, "María", "Gómez Castro", "Matemáticas"), (11, "José", "Romero Díaz", "Historia");
SELECT * FROM profesores;

CREATE TABLE profesor_alumno (
	ID_Profesor INT UNSIGNED NOT NULL,
    ID_Alumno INT UNSIGNED NOT NULL,
    Asignatura VARCHAR(50) NOT NULL,
    PRIMARY KEY (ID_Profesor, ID_Alumno),
    FOREIGN KEY (ID_Profesor) REFERENCES profesores(ID_Profesor),
    FOREIGN KEY (ID_Alumno) REFERENCES alumnos(ID_Alumno)
);

INSERT INTO profesor_alumno (ID_Profesor, ID_Alumno, Asignatura)
VALUES (10, 1, "Matemáticas"), (10, 2, "Matemáticas"), (11, 1, "Historia"), (11, 3, "Historia");
SELECT * FROM profesor_alumno;

CREATE TABLE profesor_alumno_2 (
	ID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	ID_Profesor INT UNSIGNED,
    ID_Alumno INT UNSIGNED,
    Asignatura VARCHAR(50) NOT NULL,
    UNIQUE (ID_Profesor, ID_Alumno),
    FOREIGN KEY (ID_Profesor) REFERENCES profesores(ID_Profesor),
    FOREIGN KEY (ID_Alumno) REFERENCES alumnos(ID_Alumno)
);

INSERT INTO profesor_alumno_2 (ID_Profesor, ID_Alumno, Asignatura)
VALUES (10, 1, "Matemáticas"), (10, 2, "Matemáticas"), (11, 1, "Historia"), (11, 3, "Historia");
SELECT * FROM profesor_alumno_2;
