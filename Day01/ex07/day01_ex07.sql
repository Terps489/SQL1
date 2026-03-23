SELECT order_date, p.name || ' (age:' || p.age || ')' AS person_information
FROM person_order
JOIN person p ON person_id = p.id
ORDER BY 1 ASC, 2 ASC;