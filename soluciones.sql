-- RetailChain | UNION y UNION ALL
-- Autora: Daiana Gisele Aguirregomezcorta Polo
-- Fecha: 29/11/2026
-- Ejecutar después de schema.sql en la misma base de práctica.

-- Consulta 1: catálogo unificado
-- El stock queda fuera porque puede variar entre sucursales para el mismo producto.
SELECT id_producto, nombre_producto, categoria
FROM inventario_sucursal_norte
UNION
SELECT id_producto, nombre_producto, categoria
FROM inventario_sucursal_sur
ORDER BY id_producto;

-- Consulta 2: auditoría de stock
-- Cada fila representa el stock registrado para un producto en una sucursal.
SELECT id_producto, nombre_producto, categoria, stock
FROM inventario_sucursal_norte
UNION ALL
SELECT id_producto, nombre_producto, categoria, stock
FROM inventario_sucursal_sur
ORDER BY id_producto, stock DESC;

-- Consulta 3: comparación de conteos y total físico de unidades
SELECT COUNT(*) AS filas_union
FROM (
    SELECT id_producto, nombre_producto, categoria
    FROM inventario_sucursal_norte
    UNION
    SELECT id_producto, nombre_producto, categoria
    FROM inventario_sucursal_sur
) AS resultado_union;

SELECT
    COUNT(*) AS filas_union_all,
    SUM(stock) AS unidades_stock_total
FROM (
    SELECT id_producto, nombre_producto, categoria, stock
    FROM inventario_sucursal_norte
    UNION ALL
    SELECT id_producto, nombre_producto, categoria, stock
    FROM inventario_sucursal_sur
) AS resultado_union_all;
