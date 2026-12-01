/************************************************
* GESTION DE USUARIOS EN MYSQL
*************************************************/

# Crear una cuenta de usuario llamada miguel
-- CREATE USER IF NOT EXISTS 'miguel'@'localhost' IDENTIFIED BY '1234';
CREATE USER IF NOT EXISTS 'miguel'@'localhost' IDENTIFIED BY '1234';





# condewhfeaop
SELECT user,host FROM mysql.user;

# Crear usuario y darle todos los permisos
DROP USER IF EXISTS 'miguel'@'localhost';
CREATE USER 'miguel'@'localhost' IDENTIFIED BY '1234';
GRANT ALL PRIVILEGES ON world.* TO 'miguel'@'localhost';
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'miguel'@'localhost';

# Creación
# Borrado
DROP USER IF EXISTS 'antonio'@'localhost';
CREATE USER 'antonio'@'localhost' IDENTIFIED BY '1234';
GRANT SELECT, INSERT, UPDATE, DELETE
ON world.* TO 'antonio'@'localhost';

# Refrescar los privilegios si quieres que se apliquen los cambios inmediatamente
FLUSH PRIVILEGES;

# Crear pepe
DROP USER IF EXISTS 'pepe'@'localhost';
CREATE USER 'pepe'@'localhost' IDENTIFIED BY '1234';
# pepe solo tiene permiso SELECT sobre la tabla city de la base de datos world
# y podrá asignar este permiso a otros usuarios
GRANT SELECT ON world.city TO 'pepe'@'localhost';

# vwefrwegvrte
# etrfetgve
REVOKE SELECT, INSERT, UPDATE, DELETE ON world.* FROM 'antonio'@'localhost';

# frwe
# few
GRANT SELECT ON world.country TO 'antonio'@'localhost';

# fgrewfr
# fegvds
REVOKE SELECT ON world.country FROM 'antonio'@'localhost';

# fejw
SHOW GRANTS FOR 'antonio'@'localhost';

/****************************
* GESTIÓN DE ROLES EN MYSQL *
*****************************/
# 1) Crear tres roles: rol_lecura_escritura, rol_lectura y rol_escritura
DROP ROLE IF EXISTS 'rol_lectura_escritura', 'rol_lectura', 'rol_escritura';
CREATE ROLE 'rol_lectura_escritura', 'rol_lectura', 'rol_escritura';

# 2) Asignar los privilegios de cada rol y sobre qué bases de datos los tendrá
GRANT ALL ON world.* TO 'rol_lectura_escritura';
GRANT SELECT ON world.* TO 'rol_lectura';
GRANT INSERT, UPDATE, DELETE ON world.* TO 'rol_escritura';

# 3) Crear los usuarios
DROP USER IF EXISTS 'admin'@'localhost';
CREATE USER 'admin'@'localhost' IDENTIFIED BY 'password1';

DROP USER IF EXISTS 'usuario_lectura_1'@'localhost';
CREATE USER 'usuario_lectura_1'@'localhost' IDENTIFIED BY 'password2';

DROP USER IF EXISTS 'usuario_lectura_2'@'localhost';
CREATE USER 'usuario_lectura_2'@'localhost' IDENTIFIED BY 'password3';

DROP USER IF EXISTS 'usuario_escritura_1'@'localhost';
CREATE USER 'usuario_escritura_1'@'localhost' IDENTIFIED BY 'password4';

DROP USER IF EXISTS 'usuario_escritura_2'@'localhost';
CREATE USER 'usuario_escritura_2'@'localhost' IDENTIFIED BY 'password5';

# 4) Asignar los roles a los usuarios
GRANT 'rol_lectura_escritura' TO 'admin'@'localhost';
GRANT 'rol_lectura' TO 'usuario_lectura_1'@'localhost', 'usuario_lectura_2'@'localhost';
GRANT 'rol_escritura' TO 'usuario_escritura_1'@'localhost', 'usuario_escritura_2'@'localhost';

# 5) Activar los roles a cada usuario
SET DEFAULT ROLE 'rol_lectura_escritura' TO 'admin'@'localhost';
SET DEFAULT ROLE 'rol_lectura' TO 'usuario_lectura_1'@'localhost', 'usuario_lectura_2'@'localhost';
SET DEFAULT ROLE 'rol_escritura' TO 'usuario_escritura_1'@'localhost', 'usuario_escritura_2'@'localhost';

# Para mostrar los roles de un usuario usar SHOW GRANTS
SHOW GRANTS FOR 'admin'@'localhost';

# Eliminar un rol de un usuario
REVOKE rol_lectura_escritura FROM 'admin'@'localhost';

# Eliminar un rol
DROP ROLE IF EXISTS rol_lectura_escritura;

# Para obtener el listado de roles en MySQL podemos ejecutar la siguiente consulta
SELECT mysql.user.user
FROM mysql.user
WHERE mysql.user.account_locked='Y' AND mysql.user.password_expired='Y' AND mysql.user.authentication_string='';
