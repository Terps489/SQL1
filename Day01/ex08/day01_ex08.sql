SELECT order_date, p.name || ' (age:' || p.age || ')' AS person_information
FROM person_order AS pe(skipped,id)
NATURAL JOIN person p
ORDER BY 1 ASC, 2 ASC;