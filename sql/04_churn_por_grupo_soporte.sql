-- Consulta: Churn por grupos de tickets de soporte
-- Objetivo: Agrupar tickets para detectar patrones generales de riesgo.

SELECT 
    CASE
        WHEN support_tickets <= 5 THEN '0-5'
        WHEN support_tickets <= 15 THEN '6-15'
        WHEN support_tickets <= 25 THEN '16-25'
        WHEN support_tickets <= 35 THEN '26-35'
        ELSE '36+'
    END AS grupo_soporte,
    COUNT(*) AS clientes,
    ROUND(AVG(churn) * 100, 2) AS tasa_churn
FROM ecommerce_customer_churn_large
GROUP BY grupo_soporte
ORDER BY 
    CASE grupo_soporte
        WHEN '0-5' THEN 1
        WHEN '6-15' THEN 2
        WHEN '16-25' THEN 3
        WHEN '26-35' THEN 4
        WHEN '36+' THEN 5
    END;