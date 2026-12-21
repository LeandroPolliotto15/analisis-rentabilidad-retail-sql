-- ============================================================================
-- PROYECTO 1: ANÁLISIS DE RENTABILIDAD Y DESCUENTOS EN RETAIL
-- Dataset: Sample Superstore (9.993 operaciones)
-- Motor: SQLite (DBeaver)
-- Autor: Leandro Polliotto
-- ============================================================================

-- ----------------------------------------------------------------------------
-- BLOQUE 1: KPIs Generales del Negocio
-- Objetivo: Obtener la foto macro de volumen, facturación, ganancia y margen.
-- ----------------------------------------------------------------------------
SELECT 
    COUNT(*) AS total_operaciones,
    SUM(Quantity) AS unidades_vendidas,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    ROUND(SUM(Profit), 2) AS ganancia_total,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS margen_global_pct,
    ROUND(AVG(Discount) * 100, 2) AS descuento_promedio_pct
FROM ventas;

-- ----------------------------------------------------------------------------
-- BLOQUE 2A: Rentabilidad por Categoría
-- Objetivo: Identificar qué líneas de producto sostienen la ganancia.
-- ----------------------------------------------------------------------------
SELECT 
    Category,
    COUNT(*) AS operaciones,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    ROUND(SUM(Profit), 2) AS ganancia_total,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS margen_pct,
    ROUND(AVG(Discount) * 100, 2) AS descuento_prom_pct
FROM ventas
GROUP BY Category
ORDER BY ganancia_total DESC;

-- ----------------------------------------------------------------------------
-- BLOQUE 2B: Rentabilidad por Sub-Categoría (de peor a mejor)
-- Objetivo: Detectar productos específicos con margen negativo.
-- ----------------------------------------------------------------------------
SELECT 
    Category,
    "Sub-Category",
    COUNT(*) AS operaciones,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    ROUND(SUM(Profit), 2) AS ganancia_total,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS margen_pct,
    ROUND(AVG(Discount) * 100, 2) AS descuento_prom_pct
FROM ventas
GROUP BY Category, "Sub-Category"
ORDER BY ganancia_total ASC;

-- ----------------------------------------------------------------------------
-- BLOQUE 3: Impacto de los Descuentos en la Rentabilidad
-- Objetivo: Determinar a partir de qué nivel de descuento las ventas dan pérdida.
-- ----------------------------------------------------------------------------
SELECT 
    CASE 
        WHEN Discount = 0 THEN '1. Sin descuento (0%)'
        WHEN Discount > 0 AND Discount <= 0.20 THEN '2. Bajo (1% - 20%)'
        WHEN Discount > 0.20 AND Discount <= 0.40 THEN '3. Medio (21% - 40%)'
        ELSE '4. Alto (> 40%)'
    END AS rango_descuento,
    COUNT(*) AS operaciones,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    ROUND(SUM(Profit), 2) AS ganancia_total,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS margen_pct
FROM ventas
GROUP BY rango_descuento
ORDER BY rango_descuento ASC;

-- ----------------------------------------------------------------------------
-- BLOQUE 4A: Rentabilidad por Región
-- Objetivo: Comparar desempeño comercial y política de descuentos por zona.
-- ----------------------------------------------------------------------------
SELECT 
    Region,
    COUNT(*) AS operaciones,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    ROUND(SUM(Profit), 2) AS ganancia_total,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS margen_pct,
    ROUND(AVG(Discount) * 100, 2) AS descuento_prom_pct
FROM ventas
GROUP BY Region
ORDER BY ganancia_total DESC;

-- ----------------------------------------------------------------------------
-- BLOQUE 4B: Top 10 Estados con Peor Rentabilidad
-- Objetivo: Aislar los focos rojos geográficos que concentran las pérdidas.
-- ----------------------------------------------------------------------------
SELECT 
    State,
    Region,
    COUNT(*) AS operaciones,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    ROUND(SUM(Profit), 2) AS ganancia_total,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS margen_pct,
    ROUND(AVG(Discount) * 100, 2) AS descuento_prom_pct
FROM ventas
GROUP BY State, Region
ORDER BY ganancia_total ASC
LIMIT 10;

-- ----------------------------------------------------------------------------
-- BLOQUE 5A: Rentabilidad por Segmento de Cliente
-- Objetivo: Validar si las pérdidas se originan en un tipo de cliente puntual.
-- ----------------------------------------------------------------------------
SELECT 
    Segment,
    COUNT(*) AS operaciones,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    ROUND(SUM(Profit), 2) AS ganancia_total,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS margen_pct,
    ROUND(AVG(Discount) * 100, 2) AS descuento_prom_pct
FROM ventas
GROUP BY Segment
ORDER BY ganancia_total DESC;

-- ----------------------------------------------------------------------------
-- BLOQUE 5B: Rentabilidad por Método de Envío
-- Objetivo: Descartar si los costos de envío explican el margen negativo.
-- ----------------------------------------------------------------------------
SELECT 
    "Ship Mode",
    COUNT(*) AS operaciones,
    ROUND(SUM(Sales), 2) AS ventas_totales,
    ROUND(SUM(Profit), 2) AS ganancia_total,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS margen_pct,
    ROUND(AVG(Discount) * 100, 2) AS descuento_prom_pct
FROM ventas
GROUP BY "Ship Mode"
ORDER BY ganancia_total DESC;



