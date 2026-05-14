-- Consulta: Churn por cantidad de tickets de soporte
-- Objetivo: Analizar si más tickets de soporte se asocian con mayor abandono.

SELECT 
    support_tickets,
    COUNT(*) AS clientes,
    ROUND(AVG(churn) * 100, 2) AS tasa_churn
FROM ecommerce_customer_churn_large
GROUP BY support_tickets
ORDER BY support_tickets;