use reservas;

-- Mostrar todas las filas de la tabla usuarios
SELECT * FROM usuarios;

-- Mostrar los nombres de todos los usuarios
SELECT nombre FROM usuarios;

-- Mostrar el listado de usuarios sin repeticiones
SELECT DISTINCT nombre FROM usuarios;

-- Mostrar los polideportivos que hay en Zaragoza
SELECT * FROM polideportivos WHERE ciudad = 'Zaragoza';

-- Mostrar un listado de los usuarios ordenados por apellidos y nombre
-- El orden por defecto es ascendente
SELECT * FROM usuarios ORDER BY apellidos, nombre;

-- Mostrar el listado anterior, pero apellidos se ordena descendente y nombre ascendente
SELECT * FROM usuarios ORDER BY apellidos DESC, nombre;

-- Mostrar los nombres de los usuarios usando un alias para el nombre
SELECT nombre "Nombre de usuario" FROM usuarios;

-- Crear una columna calculada con el alias precio_iva
SELECT id, codigo, tipo, precio, 1.21 * precio "precio_iva" FROM pistas;

-- Muestra todos los usuarios que no sean de Zaragoza
SELECT * FROM usuarios WHERE ciudad != 'Zaragoza';

-- Mostrar aquellos usuarios con un id mayor a 10 y que sean de Zaragoza
SELECT * FROM usuarios WHERE id > 10 AND ciudad = 'Zaragoza';

-- Mostrar aquellos usuarios que sean de Zaragoza o de Huesca
SELECT * FROM usuarios WHERE ciudad = 'Zaragoza' OR ciudad = 'Huesca';

-- Mostrar aquellos usuarios que no sean de Zaragoza
SELECT * FROM usuarios WHERE NOT (ciudad = 'Zaragoza');

-- Nombre de los polideportivos que están en una ciudad cuyo nombre empieza por Z
-- y tiene 8 caracteres
SELECT nombre FROM polideportivos WHERE ciudad LIKE 'Z_______';

-- Nombre de los polideportivos que están en una ciudad cuyo nombre empieza por Z
SELECT nombre FROM polideportivos WHERE ciudad LIKE 'Z%';

-- Nombre de los polideportivos que están en una ciudad cuyo nombre tenga
-- una 'a' en la 2ª posición y una 't' en la 4ª posición
SELECT nombre FROM polideportivos WHERE ciudad LIKE '_a_t%';

-- Nombre y apellidos de los usuarios que indicaron su fecha de nacimiento
SELECT nombre, apellidos FROM usuarios WHERE fecha_nacimiento IS NOT NULL;

-- Nombre y apellidos de los usuarios que no indicaron su fecha de nacimiento
SELECT nombre, apellidos FROM usuarios WHERE fecha_nacimiento IS NULL;

-- Muestra los polideportivos que se encuentran en la ciudad de Zaragoza,
-- Huesca y Teruel
SELECT * FROM polideportivos WHERE (ciudad = 'Zaragoza') OR (ciudad = 'Huesca') OR (ciudad = 'Teruel');

SELECT * FROM polideportivos WHERE ciudad IN ('Zaragoza', 'Huesca', 'Teruel');

-- Muestra los usuarios nacidos en el año 2013
SELECT * FROM usuarios WHERE YEAR(fecha_nacimiento) = '2013';

SELECT * FROM usuarios WHERE fecha_nacimiento >= '2013-01-01' AND fecha_nacimiento <= '2013-12-31';

SELECT * FROM usuarios WHERE fecha_nacimiento BETWEEN '2013-01-01' AND '2013-12-31';

-- Muestra los usuarios no nacidos en el año 2013
SELECT * FROM usuarios WHERE YEAR(fecha_nacimiento) != '2013';

SELECT * FROM usuarios WHERE NOT fecha_nacimiento >= '2013-01-01' AND fecha_nacimiento <= '2013-12-31';

SELECT * FROM usuarios WHERE fecha_nacimiento NOT BETWEEN '2013-01-01' AND '2013-12-31';

-- Muestra en una sola columna los apellidos y los nombres de los usuarios ordenados
-- por apellidos y nombre
SELECT CONCAT(apellidos,', ', nombre) AS "Apellidos y nombre" FROM usuarios ORDER BY apellidos, nombre;

-- Mostramos las 10 primeras filas de la tabla usuarios ordenadas por apellidos y nombre
SELECT * FROM usuarios ORDER BY apellidos, nombre LIMIT 10;

-- Número de polideportivos en Zaragoza
SELECT COUNT(*) AS "Nº Polideportivos" FROM polideportivos WHERE ciudad = 'Zaragoza';

-- Cuánto dinero costaría alquilar todas las pistas del polideportivo
-- cuyo id es 23
SELECT SUM(precio) FROM pistas WHERE id_polideportivo = 23;

-- ¿Cuánto vale la pista más barata?
SELECT * FROM pistas ORDER BY precio LIMIT 1;

SELECT MIN(precio) AS "Pista más barata" FROM pistas;

-- ¿Cuánto vale la pista más cara?
SELECT MAX(precio) AS "Pista más cara" FROM pistas;

-- ¿Cuál es el precio promedio de las pistas?
SELECT AVG(precio) AS "Precio promedio" FROM pistas;

-- Función UPPER()
-- Convierte una cadena de caracteres a mayúsculas
SELECT UPPER("SQL es un lenguaje de consulta estructurado");

-- Función LOWER()
-- Convierte una cadena de caracteres a minúsculas
SELECT LOWER("SQL es un lenguaje de consulta estructurado");

-- Función LENGTH()
-- Devuelve la longitud de una cadena de caracteres
SELECT LENGTH("SQL es un lenguaje de consulta estructurado");

-- Función CONCAT()
-- Concatena (unir) dos cadenas de caracteres
SELECT CONCAT('Buenos ', 'días');

-- Función TRIM()
-- Elimina los espacios iniciales y finales de una cadena de caracteres
SELECT TRIM(' ¡Curso de SQL! ');

-- Función REPLACE()
-- Reemplaza un carácter por otro carácter nuevo en una cadena de caracteres determinada.
-- Sustiyuye el carácter 'A' por el carácter 'C' en el texto
SELECT REPLACE('ABC ABC ABC', 'A', 'C');

-- Función REVERSE()
-- Invierte una cadena de caracteres
SELECT REVERSE('AGNALAM');

-- Función NOW()
-- Devuelve la fecha y la hora actual
SELECT NOW();

-- Función ROUND()
-- Devuelve un valor numérico, redondeado a la longitud o precisión especificadas.
-- Redondea el número a dos decimales
SELECT ROUND(235.415, 2);

-- Muestra los usuarios que hayan nacido en el 2013 ordenados por fecha de nacimiento
-- Opción 1: Usando DATE_ADD
SELECT * FROM usuarios WHERE fecha_nacimiento >= '2013-01-01' AND fecha_nacimiento < DATE_ADD('2013-01-01', INTERVAL 1 YEAR) ORDER BY fecha_nacimiento;
SELECT DATE_ADD('2013-01-01', INTERVAL 6 MONTH);

-- Opción 2: Forma simplificada
SELECT * FROM usuarios WHERE fecha_nacimiento >= '2013-01-01' AND fecha_nacimiento < '2013-01-01' + INTERVAL 1 YEAR ORDER BY fecha_nacimiento;

-- Muestra el resultado de sumar 12 meses o 365 días a la fecha indicada
SELECT DATE_ADD('2013-01-01', INTERVAL 12 MONTH);
SELECT '2013-01-01' + INTERVAL 12 MONTH;
SELECT '2013-01-01' + INTERVAL 365 DAY;

-- Muestra la diferencia en días entre las dos fechas indicadas
SELECT DATEDIFF('2022-02-23', '2022-01-01');

SELECT DATEDIFF('2022-01-01', '2022-02-23');
SELECT '2013-01-01' + INTERVAL 12 MONTH;

-- CONSULTAS DE RESUMEN USANDO GROUP BY
-- ¿Cuántos polideportivos hay en cada ciudad?
SELECT ciudad, COUNT(*) N_polideportivos FROM polideportivos GROUP BY ciudad ORDER BY ciudad;

-- ¿Cuántos usuarios hay en cada ciudad?
SELECT ciudad, COUNT(*) N_usuarios FROM usuarios GROUP BY ciudad ORDER BY ciudad;

-- ¿Cuántos polideportivos hay en cada ciudad,
-- pero solo de las ciudades con más de 10 polideportivos?
-- Usamos la cláusula HAVING
SELECT ciudad, COUNT(*) N_polideportivos FROM polideportivos GROUP BY ciudad HAVING COUNT(*) > 10 ORDER BY ciudad;

-- ¿Cuántas pistas de cada deporte hay?
SELECT tipo, COUNT(*) N_pistas FROM pistas GROUP BY tipo ORDER BY tipo;

-- ¿Cuántas pistas de cada deporte hay,
-- pero solo de los deportes con más de 50 pistas?
SELECT tipo, COUNT(*) N_pistas FROM pistas GROUP BY tipo HAVING COUNT(*) > 50 ORDER BY tipo;

-- Precio promedio de cada tipo de pista
SELECT tipo, ROUND(AVG(precio),2) precio_promedio FROM pistas GROUP BY tipo ORDER BY tipo;