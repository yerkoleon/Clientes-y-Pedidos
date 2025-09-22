INSERT INTO clientes(id, nombre, direccion, telefono)
VALUES ("1","Alex Diaz", "Las orquideas 118", "945963495"),
	   ("2", "Karen Gomez", "Los helechos 119", "945954595"),
       ("3", "Elias Rodriguez", "Los copihues 111", "986546688"),
       ("4", "humberto Suazo", "La estrella 543", "945565646"),
       ("5", "Matias Gonzalez", "La estrella 900", "945645745");

INSERT INTO pedidos(id, cliente_id, fecha, total)
VALUES ("11", "1", "2025-09-17", "18000"),
       ("22", "2", "2025-09-17", "1000"),
       ("33", "4", "2025-09-17", "20000"),
       ("44", "5", "2025-09-17", "8000"),
       ("55", "3", "2025-09-17", "9900"),
       ("66", "5", "2025-09-17", "9900"),
	   ("77", "1", "2025-09-17", "5000"),
       ("88", "2", "2025-09-17", "8000"),
       ("99", "3", "2025-09-17", "11000"),
       ("111", "4", "2025-09-17", "5000");

SELECT c.id AS cliente_id,
       c.nombre,
       c.direccion,
       c.telefono,
       p.id AS pedido_id,
       p.fecha,
       p.total
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id;

SELECT p.id AS pedido_id,
       p.fecha,
       p.total
FROM pedidos p
WHERE p.cliente_id = 3;

SELECT c.id AS cliente_id,
       c.nombre,
       SUM(p.total) AS total_pedidos
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.id, c.nombre;

DELETE FROM pedidos
WHERE cliente_id = 3;

DELETE FROM clientes
WHERE id = 3;

SELECT *
FROM clientes;

SELECT *
FROM pedidos;

SELECT c.id AS cliente_id,
       c.nombre,
       COUNT(p.id) AS cantidad_pedidos
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.id, c.nombre
ORDER BY cantidad_pedidos DESC
LIMIT 3;