USE [Trabajo_final];
SELECT 
    c.customer_id,
    CONVERT(date, v.fecha_pedido, 23) AS fecha_pedido,
    v.total_venta
FROM ventas v
INNER JOIN clientes c 
    ON v.customer_id = c.customer_id
WHERE CONVERT(date, v.fecha_pedido, 23) >= (
    SELECT DATEADD(DAY, -30, MAX(CONVERT(date, fecha_pedido, 23)))
    FROM ventas
)
ORDER BY fecha_pedido DESC;
ALTER TABLE ventas ALTER COLUMN total_venta DECIMAL(10,2);