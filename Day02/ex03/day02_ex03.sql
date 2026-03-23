WITH CTE AS 
(
    SELECT visit_date 
    FROM person_visits 
    WHERE person_id = 1 OR person_id = 2
)
SELECT DISTINCT one.visit_date AS missing_date
FROM person_visits one
LEFT JOIN CTE two ON one.visit_date = two.visit_date
WHERE two.visit_date IS NULL
ORDER BY missing_date;