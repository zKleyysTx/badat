USE jardineria;
SELECT * FROM jardineria.oficina;
SELECT * FROM jardineria.empleado;
SELECT * FROM jardineria.gama_producto;
SELECT * FROM jardineria.cliente;
SELECT * FROM jardineria.pedido;
SELECT * FROM jardineria.producto;
SELECT * FROM jardineria.detalle_pedido;
SELECT * FROM jardineria.pago;

-- Ejercicio 1 · 5 filas
-- Muestra el código de pedido, la fecha de pedido, la fecha esperada, la fecha de entrega y el código de
-- cliente de los pedidos cuyo estado es Entregado, cuya fecha de pedido pertenece al año 2008, que
-- tienen fecha de entrega y en los que esa entrega es posterior a la fecha esperada. Ordena por fecha de
-- entrega descendente y, en caso de empate, por código de pedido.
SELECT codigo_pedido, fecha_pedido, fecha_esperada, fecha_entrega, codigo_cliente
FROM pedido
WHERE estado = 'Entregado'
 AND fecha_pedido BETWEEN '2008-01-01' AND '2008-12-31'
 AND fecha_entrega IS NOT NULL
 AND fecha_entrega > fecha_esperada
ORDER BY fecha_entrega DESC, codigo_pedido;

-- Ejercicio 2 · 3 filas
-- Muestra el código de producto, el nombre, la gama, la cantidad en stock, el precio de venta y el
-- precio de proveedor de los productos de las gamas Frutales u Ornamentales. Deben tener precio de
-- proveedor informado, un precio de venta superior a 50, un stock entre 15 y 40 unidades (ambos
-- inclusive) y un precio de venta inferior al doble del precio de proveedor. Ordena por precio de venta
-- descendente y, en caso de empate, por código de producto.
SELECT codigo_producto, nombre, gama, cantidad_en_stock, precio_venta, precio_proveedor
FROM producto
WHERE gama IN ('Frutales', 'Ornamentales')
 AND precio_proveedor IS NOT NULL
 AND precio_venta > 50
 AND cantidad_en_stock BETWEEN '15' AND '40'
 AND precio_venta < precio_proveedor * 2
ORDER BY precio_venta DESC, codigo_producto;

-- Ejercicio 3 · 3 filas
-- Muestra el nombre del cliente, la ciudad, la región y el límite de crédito de los clientes de Spain
-- cuyo límite de crédito está entre 15.000 y 100.000, ambos inclusive. La ciudad debe empezar por F, por
-- M o por B. No deben tener segunda línea de dirección y la región debe estar informada. Ordena por
-- límite de crédito descendente y, en caso de empate, por nombre de cliente.
SELECT nombre_cliente, ciudad, region, limite_credito
FROM cliente
WHERE pais = 'Spain'
 AND limite_credito BETWEEN '15000' AND '100000'
 AND LEFT(ciudad, 1) IN ('F', 'M', 'B')
 AND linea_direccion2 IS NULL
 AND region IS NOT NULL
ORDER BY limite_credito DESC, nombre_cliente;

-- Ejercicio 4 · 16 filas
-- Muestra el código de pedido, la fecha de pedido, la fecha esperada, el estado y el código de cliente
-- de los pedidos rechazados o pendientes que no tienen fecha de entrega, cuya fecha esperada es anterior
-- al 1 de febrero de 2009, que tienen comentarios y cuyo cliente no es el 5 ni el 7. Ordena por fecha
-- esperada y, en caso de empate, por código de pedido.
SELECT codigo_pedido, fecha_pedido, fecha_esperada, estado, codigo_cliente
FROM pedido
WHERE estado IN ('Rechazado', 'Pendiente')
 AND fecha_entrega IS NULL
 AND fecha_esperada < '2009-02-01'
 AND comentarios IS NOT NULL
 AND codigo_cliente NOT IN (5, 7)
ORDER BY fecha_esperada, codigo_pedido;

-- Ejercicio 5 · 5 filas
-- Muestra el nombre, el primer apellido, el email, el código de oficina y el puesto de los empleados que
-- no son representantes de ventas, que tienen jefe, cuyo email pertenece al dominio jardineria.es y que
-- trabajan en las oficinas TAL-ES, MAD-ES o BCN-ES. Ordena por código de oficina, primer apellido y
-- nombre.
SELECT nombre, apellido1, email, codigo_oficina, puesto
FROM empleado
WHERE puesto != 'Representante Ventas'
 AND codigo_jefe IS NOT NULL
 AND email LIKE '%@jardineria.es'
 AND codigo_oficina IN ('TAL-ES', 'MAD-ES', 'BCN-ES')
ORDER BY codigo_oficina, apellido1, nombre;

-- Ejercicio 6 · 8 filas
-- Muestra el estado, el año, el número de pedidos, la fecha de pedido más antigua y la más reciente del grupo. 
-- Ten en cuenta solo los pedidos cuya fecha de pedido es del 1 de enero de 2007 en adelante. No uses HAVING. 
-- Agrupa los pedidos por estado y por el año de la fecha de pedido. Ordena por año y, dentro del año, 
-- por estado.
SELECT estado, YEAR(fecha_pedido) AS anio, COUNT(*) AS n_pedidos, MIN(fecha_pedido) AS primera_fecha, MAX(fecha_pedido) AS ultima_fecha
FROM pedido
WHERE fecha_pedido >= '2007-01-01'
GROUP BY estado, YEAR(fecha_pedido)
ORDER BY anio, estado;

-- Ejercicio 7 · 3 filas
-- Considera solo los productos que tienen precio de proveedor. Agrupa por proveedor y muestra el
-- proveedor, el número de productos, el precio medio de venta y el stock total. Conserva los proveedores
-- con al menos 10 productos, precio medio de venta superior a 22 y stock total superior a 1.000 unidades.
-- Ordena por número de productos descendente y, en caso de empate, por proveedor.
SELECT proveedor, COUNT(*) AS n_productos, AVG(precio_venta) AS precio_medio, SUM(cantidad_en_stock) AS stock_total
FROM producto
WHERE precio_proveedor IS NOT NULL
GROUP BY proveedor
HAVING n_productos >= 10
 AND precio_medio > 22
 AND stock_total > 1000
ORDER BY n_productos DESC, proveedor;

-- Ejercicio 8 · 6 filas
-- Agrupa los pagos por forma de pago y por el año de la fecha de pago. Muestra la forma de pago, el año,
-- el número de pagos, la suma de los importes y el importe medio. Ordena por año y, dentro del año, por
-- forma de pago.
SELECT forma_pago, YEAR(fecha_pago) AS anio, COUNT(*) AS n_pagos, SUM(total) AS suma_importes, AVG(total) AS importe_medio
FROM pago
GROUP BY forma_pago, anio
ORDER BY anio, forma_pago;

-- Ejercicio 9 · 3 filas
-- Agrupa los pagos por código de cliente. Muestra el código de cliente, el número de pagos, la suma de
-- los importes, la fecha del primer pago y la fecha del último pago. Conserva los clientes con al menos 2
-- pagos cuya suma de importes sea superior a 10.000. Ordena por la suma de importes descendente y, en
-- caso de empate, por código de cliente.
SELECT codigo_cliente, COUNT(*) AS n_pagos, SUM(total) AS suma_importes, MIN(fecha_pago) AS primer_pago, MAX(fecha_pago) AS ultimo_pago
FROM pago
GROUP BY codigo_cliente
HAVING n_pagos >= 2
 AND suma_importes > 10000
ORDER BY suma_importes DESC, codigo_cliente;

-- Ejercicio 10 · 9 filas
-- Agrupa las líneas de detalle por código de producto. Muestra el código de producto, el número de líneas,
-- la suma de las cantidades y la media de precio_unidad. Conserva los productos que aparecen en 3 líneas
-- o más, con una cantidad total de 50 unidades o más y una media de precio_unidad superior a 15.
-- Ordena por la suma de cantidades descendente y, en caso de empate, por código de producto.
SELECT codigo_producto, COUNT(*) AS n_lineas, SUM(cantidad) AS unidades, AVG(precio_unidad) AS precio_medio
FROM detalle_pedido
GROUP BY codigo_producto
HAVING n_lineas >= 3
 AND unidades >= 50
 AND precio_medio > 15
ORDER BY unidades DESC, codigo_producto;
