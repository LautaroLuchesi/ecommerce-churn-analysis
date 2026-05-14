-- Consulta: Churn por días desde la última compra
-- Objetivo: Analizar cómo aumenta el abandono según la inactividad del cliente.

SELECT 
    CASE
        WHEN last_purchase_days_ago <= 100 THEN '0-100'
        WHEN last_purchase_days_ago <= 200 THEN '101-200'
        WHEN last_purchase_days_ago <= 300 THEN '201-300'
        WHEN last_purchase_days_ago <= 400 THEN '301-400'
        WHEN last_purchase_days_ago <= 500 THEN '401-500'
        WHEN last_purchase_days_ago <= 600 THEN '501-600'
        WHEN last_purchase_days_ago <= 700 THEN '601-700'
        ELSE '701+'
    END AS grupo_inactividad,
    COUNT(*) AS clientes,
    ROUND(AVG(churn) * 100, 2) AS tasa_churn
FROM ecommerce_customer_churn_large
GROUP BY grupo_inactividad
ORDER BY 
    CASE grupo_inactividad
        WHEN '0-100' THEN 1
        WHEN '101-200' THEN 2
        WHEN '201-300' THEN 3
        WHEN '301-400' THEN 4
        WHEN '401-500' THEN 5
        WHEN '501-600' THEN 6
        WHEN '601-700' THEN 7
        WHEN '701+' THEN 8
    END;