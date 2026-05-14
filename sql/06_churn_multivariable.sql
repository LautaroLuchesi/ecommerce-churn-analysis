-- Consulta: Churn por soporte y actividad
-- Objetivo: Identificar segmentos de clientes con mayor riesgo combinando
-- tickets de soporte y días desde la última compra.

SELECT 
    CASE
        WHEN support_tickets <= 15 THEN 'Bajo soporte'
        WHEN support_tickets <= 30 THEN 'Medio soporte'
        ELSE 'Alto soporte'
    END AS soporte,

    CASE
        WHEN last_purchase_days_ago <= 300 THEN 'Activo'
        WHEN last_purchase_days_ago <= 500 THEN 'Dormido'
        ELSE 'Inactivo'
    END AS actividad,

    COUNT(*) AS clientes,
    ROUND(AVG(churn) * 100, 2) AS tasa_churn

FROM ecommerce_customer_churn_large
GROUP BY soporte, actividad
ORDER BY 
    CASE soporte
        WHEN 'Bajo soporte' THEN 1
        WHEN 'Medio soporte' THEN 2
        WHEN 'Alto soporte' THEN 3
    END,
    CASE actividad
        WHEN 'Activo' THEN 1
        WHEN 'Dormido' THEN 2
        WHEN 'Inactivo' THEN 3
    END;