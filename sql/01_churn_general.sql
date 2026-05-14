-- Consulta: Churn general
-- Objetivo: Obtener clientes totales, clientes perdidos y tasa global de churn.

SELECT 
    COUNT(*) AS total_clientes,
    SUM(churn) AS clientes_perdidos,
    ROUND(AVG(churn) * 100, 2) AS tasa_churn
FROM ecommerce_customer_churn_large;