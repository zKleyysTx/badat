USE reservas;
SELECT * FROM reservas.pistas;
SELECT * FROM reservas.pistas_abiertas;
SELECT * FROM reservas.pistas_cerradas;
SELECT * FROM reservas.polideportivos;
SELECT * FROM reservas.reservas;
SELECT * FROM reservas.usuario_reserva;
SELECT * FROM reservas.usuario_usuario;
SELECT * FROM reservas.usuarios;

SELECT * FROM pistas
WHERE precio > (SELECT AVG(precio) FROM pistas);

-- 2 Listar los usuarios que viven en la misma ciudad que el usuario
-- con id 1
SELECT * FROM usuarios
WHERE ciudad = (SELECT ciudad FROM usuarios WHERE id = 1);

-- 3 Mostrar los polideportivos situados en la misma ciudad
-- donde se encuentra el polideportivo 'San José'
SELECT * FROM polideportivos
WHERE ciudad = (SELECT ciudad FROM polideportivos WHERE nombre = 'San José');

-- 3 Obtener el código, tipo y precio de la pista más cara
SELECT codigo, tipo, precio
FROM pistas
WHERE precio = (SELECT MAX(precio) FROM pistas);

-- 4 Mostrar los datos del usuario que realizó la primera reserva
-- registrada (la de id más bajo)
SELECT * FROM usuarios
WHERE id = (SELECT id_usuario FROM usuario_reserva ORDER BY id_reserva LIMIT 1);