-- =================================================
-- SCRIPT DE CREACIÓN DE BASE DE DATOS SQLITE
-- Proyecto: Sistema RPA - Análisis de Productos
-- Autor: Yomar Suarez
-- Fecha: Octubre 2025
-- =================================================

-- Crear tabla de productos
CREATE TABLE IF NOT EXISTS productos (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    price REAL NOT NULL,
    category TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =================================================
-- CONSULTAS ÚTILES
-- =================================================

-- Ver todos los productos
-- SELECT * FROM productos;

-- Estadísticas por categoría
-- SELECT 
--     category as Categoría,
--     COUNT(*) as Cantidad,
--     ROUND(AVG(price), 2) as 'Precio Promedio',
--     MIN(price) as 'Precio Mínimo',
--     MAX(price) as 'Precio Máximo'
-- FROM productos
-- GROUP BY category
-- ORDER BY COUNT(*) DESC;

-- Top 5 productos más caros
-- SELECT title, price, category 
-- FROM productos 
-- ORDER BY price DESC 
-- LIMIT 5;

-- Productos por categoría específica
-- SELECT title, price 
-- FROM productos 
-- WHERE category = 'electronics'
-- ORDER BY price DESC;

-- Total de productos y estadísticas generales
-- SELECT 
--     COUNT(*) as 'Total Productos',
--     ROUND(AVG(price), 2) as 'Precio Promedio',
--     MIN(price) as 'Precio Mínimo',
--     MAX(price) as 'Precio Máximo'
-- FROM productos;