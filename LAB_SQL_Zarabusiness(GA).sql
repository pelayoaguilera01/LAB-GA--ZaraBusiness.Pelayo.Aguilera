USE zarabusiness;
-- 1. Clientes y compras
SELECT c.nombre_cliente, co.monto_total
FROM Clientes c
JOIN Compras co ON c.id_cliente = co.id_cliente;
-- 2. Empleados y tienda
SELECT e.nombre_empleado, t.nombre_tienda
FROM Empleados e
JOIN Tiendas t ON e.tienda_id = t.id_tienda;
-- 3. (No posible, no hay relación Compras-Prendas)
-- 4. Total de compras por cliente
SELECT c.nombre_cliente, SUM(co.monto_total) AS total_compras
FROM Clientes c
JOIN Compras co ON c.id_cliente = co.id_cliente
GROUP BY c.nombre_cliente;
-- 5. (No posible, no hay relación Compras-Prendas-Empleados)
-- 6. (No posible, falta relación Compras-Tiendas-Prendas)
-- 7. Clientes con compras > 100
SELECT c.nombre_cliente, SUM(co.monto_total) AS total_compras
FROM Clientes c
JOIN Compras co ON c.id_cliente = co.id_cliente
GROUP BY c.nombre_cliente
HAVING total_compras > 100;
-- 8. (No posible, faltan datos de prendas en Compras)
-- 9. (No posible, faltan datos de prendas en Compras)
-- 10. (No posible, Compras no guarda tienda)
-- 11. Empleados en tiendas de Madrid
SELECT e.nombre_empleado, t.nombre_tienda
FROM Empleados e
JOIN Tiendas t ON e.tienda_id = t.id_tienda
WHERE t.ciudad = 'Madrid';
-- 12. Clientes sin compras
SELECT c.nombre_cliente, c.email_cliente
FROM Clientes c
LEFT JOIN Compras co ON c.id_cliente = co.id_cliente
WHERE co.id_compra IS NULL;
-- 13. Tienda con más empleados
SELECT t.nombre_tienda, COUNT(e.id_empleado) AS num_empleados
FROM Tiendas t
JOIN Empleados e ON t.id_tienda = e.tienda_id
GROUP BY t.nombre_tienda
ORDER BY num_empleados DESC
LIMIT 1;
-- 14. (No posible, falta relación Compras-Empleados)
-- 15. Compras septiembre 2023
SELECT c.nombre_cliente, co.fecha_compra
FROM Clientes c
JOIN Compras co ON c.id_cliente = co.id_cliente
WHERE co.fecha_compra BETWEEN '2023-09-01' AND '2023-09-30';
-- 16. (No posible, falta relación Compras-Tiendas)
-- 17. (No posible, Compras no guarda detalle de prendas)
-- 18. (No posible, falta relación Compras-Empleados)
-- 19. Clientes con más de 3 compras
SELECT c.nombre_cliente, COUNT(co.id_compra) AS num_compras
FROM Clientes c
JOIN Compras co ON c.id_cliente = co.id_cliente
GROUP BY c.nombre_cliente
HAVING num_compras > 3;
-- 20. (No posible, falta detalle de compras por prenda)
-- 21. Clasificación del gasto por cliente
SELECT c.nombre_cliente,
       CASE 
         WHEN SUM(co.monto_total) < 100 THEN 'Bajo'
         WHEN SUM(co.monto_total) BETWEEN 100 AND 200 THEN 'Medio'
         ELSE 'Alto'
       END AS categoria
FROM Clientes c
JOIN Compras co ON c.id_cliente = co.id_cliente
GROUP BY c.nombre_cliente;
-- 22. Subir precio de zapatos 10%
UPDATE Prendas
SET precio = precio * 1.10
WHERE tipo_prenda = 'Zapatos';
-- 23. Agregar columna teléfono a clientes
ALTER TABLE Clientes
ADD COLUMN telefono_cliente VARCHAR(20);
-- 24. Total y promedio de compras por cliente
SELECT c.nombre_cliente,
       COUNT(co.id_compra) AS total_compras,
       AVG(co.monto_total) AS promedio_gasto
FROM Clientes c
JOIN Compras co ON c.id_cliente = co.id_cliente
GROUP BY c.nombre_cliente;
-- 25. Eliminar prendas con precio < 10
DELETE FROM Prendas
WHERE precio < 10;
-- 26. Clientes y total gastado
SELECT c.nombre_cliente, SUM(co.monto_total) AS total_gastado
FROM Clientes c
JOIN Compras co ON c.id_cliente = co.id_cliente
GROUP BY c.nombre_cliente;
-- 27. (No posible, falta relación Empleados-Compras-Tiendas)
-- 28. Cliente con la compra más alta
SELECT c.nombre_cliente, co.monto_total
FROM Clientes c
JOIN Compras co ON c.id_cliente = co.id_cliente
WHERE co.monto_total = (SELECT MAX(monto_total) FROM Compras);
-- 29. Actualizar ciudad empleados en Zara Gran Vía
UPDATE Empleados e
JOIN Tiendas t ON e.tienda_id = t.id_tienda
SET t.ciudad = 'Madrid'
WHERE t.nombre_tienda = 'Zara Gran Vía';
-- 30. Clientes que han hecho compras (EXISTS)
SELECT nombre_cliente
FROM Clientes c
WHERE EXISTS (
    SELECT 1 FROM Compras co
    WHERE co.id_cliente = c.id_cliente
);