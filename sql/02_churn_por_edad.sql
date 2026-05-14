-- Consulta: Churn por rango etario
-- Objetivo: Validar si la edad influye en la tasa de abandono.

SELECT 
    CASE
        WHEN age < 25 THEN '18-24'
        WHEN age < 35 THEN '25-34'
        WHEN age < 45 THEN '35-44'
        WHEN age < 55 THEN '45-54'
        WHEN age < 65 THEN '55-64'
        ELSE '65+'
    END AS rango_edad,
    COUNT(*) AS clientes,
    SUM(churn) AS churners,
    ROUND(AVG(churn) * 100, 2) AS tasa_churn
FROM ecommerce_customer_churn_large
GROUP BY rango_edad
ORDER BY rango_edad;