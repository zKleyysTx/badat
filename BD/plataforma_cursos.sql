-- Crea la base de datos llamada plataforma_cursos aplicando las restricciones necesarias
-- (PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, CHECK)
DROP DATABASE IF EXISTS plataforma_cursos;
CREATE DATABASE plataforma_cursos CHARSET utf8mb4;
USE plataforma_cursos;

-- 1. Tabla cursos
CREATE TABLE cursos (
 id_curso INT AUTO_INCREMENT PRIMARY KEY,
 titulo VARCHAR(50) UNIQUE NOT NULL,
 descripcion TEXT,
 precio DECIMAL(7,2) UNSIGNED NOT NULL CHECK (precio > 0),
 nivel SET('Iniciación', 'Intermedio', 'Avanzado') NOT NULL
);

-- 2. Tabla estudiantes
CREATE TABLE estudiantes (
 id_estudiante INT AUTO_INCREMENT PRIMARY KEY,
 nombre VARCHAR(100) NOT NULL,
 email VARCHAR(100) NOT NULL UNIQUE,
 fecha_nacimiento DATE NOT NULL,
 pais_origen VARCHAR(50) DEFAULT('España')
);

-- 3. Tabla matrículas
CREATE TABLE matriculas (
 id_matricula INT AUTO_INCREMENT PRIMARY KEY,
 id_estudiante INT,
 id_curso INT,
 fecha_matricula DATE NOT NULL,
 estado_pago ENUM('Pendiente', 'Pagado', 'Reembolsado'),
 CONSTRAINT id_estudiante_fk FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiante),
 CONSTRAINT id_curso_fk FOREIGN KEY (id_curso) REFERENCES cursos(id_curso),
 CONSTRAINT uq_estudiante_curso UNIQUE (id_estudiante, id_curso)
);

-- Un estudiante no puede matricularse dos veces en el mismo curso
