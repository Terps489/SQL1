SELECT DISTINCT 
(
    SELECT name FROM person WHERE person.id = person_order.person_id
) 
FROM person_order
ORDER BY 1;