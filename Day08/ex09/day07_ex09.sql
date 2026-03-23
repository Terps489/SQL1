SELECT *, 
    formula > average comparison 
FROM(
SELECT address,
    ROUND(MAX(age) - CAST(MIN(age) AS NUMERIC)/MAX(age),2) formula,
    ROUND(AVG(age),2) average
FROM person
GROUP BY address
)
ORDER BY 1;