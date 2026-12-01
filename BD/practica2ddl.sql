# GESTIÓN DE USUARIOS
-- 1. Crea una base de datos llamada wordpress para la aplicación web WordPress.
DROP DATABASE IF EXISTS wordpress;
CREATE DATABASE IF NOT EXISTS wordpress CHARSET utf8mb4;
USE wordpress;
SHOW CREATE DATABASE wordpress;

-- 2. Crea un usuario llamado wp_local_user que tenga todos los privilegios sobre la
-- base de datos wordpress. Tenga en cuenta que el usuario wp_local_user sólo podrá conectarse
-- desde la máquina local.
DROP USER IF EXISTS 'wp_local_user'@'localhost';
CREATE USER 'wp_local_user'@'localhost' IDENTIFIED BY 'pass1';
GRANT ALL PRIVILEGES ON wordpress.* TO 'wp_local_user'@'localhost';

-- 3. Crea un usuario llamado wp_remote_user que tenga todos los privilegios
-- sobre la base de datos wordpress y que pueda conectarse desde cualquier máquina.
DROP USER IF EXISTS 'wp_remote_user'@'%';
CREATE USER 'wp_remote_user'@'%' IDENTIFIED BY 'pass2';
GRANT ALL PRIVILEGES ON wordpress.* TO 'wp_remote_user'@'%';

-- 4. Crea un usuario llamado wp_read_user que sólo tenga permisos de lectura
-- sobre la base de datos wordpress y que pueda conectarse desde cualquier máquina.
DROP USER IF EXISTS 'wp_read_user'@'%';
CREATE USER 'wp_read_user'@'%' IDENTIFIED BY 'pass3';
GRANT SELECT ON wordpress.* TO 'wp_read_user'@'%';

-- 5. Vuelva a crear un usuario llamado wp_read_user que tenga todos los privilegios
-- sobre la base de datos wordpress y que sí pueda conectarse desde cualquier máquina.
-- Utilice una contraseña diferente a la que utilizó para el usuario anterior.
DROP USER IF EXISTS 'wp_read_user'@'%';
CREATE USER 'wp_read_user'@'%' IDENTIFIED BY 'pass4';
GRANT ALL PRIVILEGES ON wordpress.* TO 'wp_read_user'@'%';

-- 6. Quítele los privilegios de CREATE, DROP, INSERT, DELETE y UPDATE al usuario
-- wp_read_user que puede conectarse desde cualquier máquina sobre a base de datos wordpress.
REVOKE CREATE, DROP, INSERT, DELETE, UPDATE ON wordpress.* FROM 'wp_read_user'@'%';

-- 7. Muestre un listado de todos lo usuarios que ha creado en MySQL.
SELECT user, host FROM mysql.user;

-- 8. Muestre los permisos que tiene el usuario wp_read_user que puede conectarse desde
-- cualquier máquina.
SHOW GRANTS FOR 'wp_read_user'@'%';

-- 9. Elimine el usuario wp_read_user que puede conectarse desde cualquier máquina.
DROP USER 'wp_read_user'@'%';

# GESTIÓN DE ROLES
-- 1. Crea 3 roles. El primero de ellos tendrá todos los privilegios.
-- El segundo, el privilegio SELECT y el tercero los privilegios INSERT, UPDATE y DELETE.
-- Todos estos privilegios afectarán a todas las bases de datos del servidor.
DROP ROLE IF EXISTS 'rol_admin', 'rol_lectura', 'rol_mod';
CREATE ROLE 'rol_admin', 'rol_lectura', 'rol_mod';
GRANT ALL PRIVILEGES ON *.* TO 'rol_admin';
GRANT SELECT ON *.* TO 'rol_lectura';
GRANT INSERT, UPDATE, DELETE ON *.* TO 'rol_mod';

-- 2. Crea un usuario llamado administrador, al que se le asignará el primer rol.
DROP USER IF EXISTS 'administrador'@'%';
CREATE USER 'administrador'@'%' IDENTIFIED BY 'pass5';
GRANT 'rol_admin' TO 'administrador'@'%';

-- 3. Crea dos cuentas de usuario, lector1 y lector2, a las que se les asignará el segundo rol.
DROP USER IF EXISTS 'lector1'@'%';
CREATE USER 'lector1'@'%' IDENTIFIED BY 'pass6';
DROP USER IF EXISTS 'lector2'@'%';
CREATE USER 'lector2'@'%' IDENTIFIED BY 'pass7';
GRANT 'rol_lectura' TO 'lector1'@'%', 'lector2'@'%';

-- 4. Crea dos cuentas de usuario, modificador1 y modificador2, a las que se les asignará
-- el tercer rol.
DROP USER IF EXISTS 'modificador1'@'%';
CREATE USER 'modificador1'@'%' IDENTIFIED BY 'pass8';
DROP USER IF EXISTS 'modificador2'@'%';
CREATE USER 'modificador2'@'%' IDENTIFIED BY 'pass9';
GRANT 'rol_mod' TO 'modificador1'@'%', 'modificador2'@'%';

-- 5. Establece para cada cuenta de usuario los roles predeterminados para que puedan acceder
-- al servidor.
SET DEFAULT ROLE 'rol_admin' TO 'administrador'@'%';
SET DEFAULT ROLE 'rol_lectura' TO 'lector1'@'%', 'lector2'@'%';
SET DEFAULT ROLE 'rol_mod' TO 'modificador1'@'%', 'modificador2'@'%';

-- 6. Inicia sesión con el usuario lector1, ejecuta una sentencia select y una sentencia
-- update. ¿Qué sucede?

-- 7. Revoca el privilegio DELETE del tercer rol. Inicia sesión con el usuario
-- modificador2 y ejecuta una sentencia delete. ¿Qué sucede?
REVOKE DELETE ON *.* FROM 'rol_mod';

-- 8. Elimina todos los roles que has creado. Inicia sesión con el usuario administrador
-- y ejecuta una sentencia select. ¿Qué sucede?
DROP ROLE 'rol_admin', 'rol_lectura', 'rol_mod';
