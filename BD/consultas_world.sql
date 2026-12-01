use world;
SELECT * FROM country;

# Ejercicio 1. Países europeos con tamaño medio
-- vhgjoei

# Ejercicio 2. Nombres que empiezan por A.
-- Muestra el nombre, el continente y la región de los países de Europa o de África
-- cuyo nombre empieza por A. Ordena por continente, y dentro del continente por nombre
SELECT Name, Continent, Region
FROM country
WHERE Name LIKE 'A%' AND Continent IN ('Europe', 'Africa')
ORDER BY Continent, Name;

# Ejercicio 3. Repúblicas independizadas entre 1950 y 1970
-- Muestra el nombre, el año de independencia, la forma de gobierno y la población
-- de los países cuya forma de gobierno contiene la palabra Republic, independizados
-- entre 1950 y 1970 (ambos inclusive) y con más de 10M de habitantes. Ordena por
-- año de independencia y por nombre
SELECT Name, IndepYear, GovernmentForm, Population
FROM country
WHERE GovernmentForm LIKE '%Republic%' AND IndepYear BETWEEN 1950 AND 1970
	AND Population > 10000000
ORDER BY IndepYear, Name;

# Ejercicio 4. Sin año de independencia
-- Muestra el nombre, el continente, la población y la forma de gobierno de los
-- países que no tienen año de independencia y cuya población es mayor que 0. 
-- Ordena por población descendente y también descendente por nombre.
SELECT Name, Continent, Population, GovernmentForm
FROM country
WHERE IndepYear IS NULL AND Population > 0
ORDER BY Population DESC, Name DESC;

# Ejercicio 5. fdjwo
-- cfsio

# Ejercicio 6. fdjwo
-- cfsio

# Ejercicio 7. Las 10 ciudades más pobladas de China
-- Muestra el nombre, el distrito y la población de las 10 ciudades más
-- pobladas de China (CHN)
SELECT Name, District, Population
FROM city
WHERE CountryCode = 'CHN'
ORDER BY Population DESC
LIMIT 10;

# Ejercicio 8. Idioma oficial al 100%
-- Muestra el código de país, el idioma y el porcentaje de los idiomas
-- oficiales que figuran con un porcentaje de 100. Ordena por código de
-- país y por idioma

# Ejercicio 9. Países extensos y poco poblados
-- Muestra el nombre, el continente, la superficie y la población de
-- de los países de África o de Oceanía con una superficie mayor de
-- 1.000.000 km2 y una población menor de 20M. Ordena por superficie 
-- descendente. La condición del continente debe ir entre paréntesis

# Ejercicio 10.
-- Muestra el nombre, la forma de gobierno y la población de los países de 
-- Europa que son una monarquía o que tienen más de 50M de habitantes. Una
-- monarquía es aquella cuya forma de gobierno contiene Monarchy. Ordena por
-- población descendente y también descendente por nombre
 