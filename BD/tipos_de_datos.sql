SELECT @@GLOBAL.sql_mode;
SELECT @@SESSION.sql_mode;

DROP DATABASE IF EXISTS tipos_de_datos;
CREATE DATABASE tipos_de_datos;
USE tipos_de_datos;

CREATE TABLE test (data TINYINT UNSIGNED);

SET sql_mode = '';

INSERT INTO test VALUES(256);
