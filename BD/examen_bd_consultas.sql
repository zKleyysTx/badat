USE jardineria;
SELECT * FROM jardineria.oficina;
SELECT * FROM jardineria.empleado;
SELECT * FROM jardineria.gama_producto;
SELECT * FROM jardineria.cliente;
SELECT * FROM jardineria.pedido;
SELECT * FROM jardineria.producto;
SELECT * FROM jardineria.detalle_pedido;
SELECT * FROM jardineria.pago;

-- 1
SELECT nombre_cliente, ciudad, limite_credito
FROM cliente
WHERE pais = 'Spain'
 AND limite_credito > 30000
ORDER BY limite_credito DESC, nombre_cliente;

-- 2
SELECT codigo_producto, nombre, precio_venta, cantidad_en_stock
FROM producto
WHERE gama = 'Ornamentales'
 AND precio_venta > 50
ORDER BY precio_venta DESC, codigo_producto;

-- 3
SELECT codigo_pedido, fecha_pedido, fecha_esperada, codigo_cliente
FROM pedido
WHERE estado = 'Pendiente'
 AND fecha_entrega IS NULL
ORDER BY fecha_pedido, codigo_pedido;

-- 4
SELECT nombre, apellido1, email, codigo_oficina
FROM empleado
WHERE puesto = 'Representante Ventas'
 AND email LIKE '%@gardening.com'
ORDER BY codigo_oficina, apellido1;

-- 5
SELECT codigo_pedido, fecha_pedido, fecha_esperada, fecha_entrega, codigo_cliente
FROM pedido
WHERE estado = 'Entregado'
 AND fecha_pedido BETWEEN '2008-01-01' AND '2008-12-31'
 AND fecha_entrega IS NOT NULL
 AND fecha_entrega > fecha_esperada
ORDER BY fecha_entrega DESC, codigo_pedido;

-- 6
SELECT estado, COUNT(*) AS n_pedidos
FROM pedido
GROUP BY estado
ORDER BY n_pedidos DESC, estado;

-- 7
SELECT gama, COUNT(*) AS n_productos, AVG(precio_venta) AS precio_medio_venta, SUM(cantidad_en_stock) AS stock_total
FROM producto
WHERE gama IS NOT NULL
GROUP BY gama
ORDER BY gama;

-- 8
SELECT codigo_oficina, COUNT(*) AS n_representantes
FROM empleado
WHERE puesto = 'Representante Ventas'
GROUP BY codigo_oficina
ORDER BY n_representantes DESC, codigo_oficina;

-- 9
SELECT codigo_cliente, COUNT(*) AS n_pagos, SUM(total) AS suma_importes
FROM pago
GROUP BY codigo_cliente
HAVING n_pagos >= 2
ORDER BY n_pagos DESC, codigo_cliente;

-- 10
SELECT proveedor, COUNT(*) AS n_productos, AVG(precio_venta) AS precio_medio_venta, SUM(cantidad_en_stock) AS stock_total
FROM producto
WHERE precio_proveedor IS NOT NULL
GROUP BY proveedor
HAVING n_productos >= 10
 AND precio_medio_venta > 20
ORDER BY n_productos DESC, proveedor;
