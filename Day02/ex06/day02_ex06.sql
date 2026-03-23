SELECT m.pizza_name, p.name AS pizzeria_name FROM 
(
    SELECT menu_id FROM person_order
    JOIN person ON person_id = person.id
    WHERE person.name IN ('Denis', 'Anna')
)
JOIN menu m ON menu_id = m.id
JOIN pizzeria p ON p.id = m.pizzeria_id
ORDER BY 1,2;
