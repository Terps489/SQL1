SELECT pe.name AS person_name,
        m.pizza_name AS pizza_name,
        pi.name AS pizzeria_name 
FROM person_order p
JOIN menu m ON p.menu_id = m.id
JOIN person pe ON person_id = pe.id
JOIN pizzeria pi ON pizzeria_id = pi.id
ORDER BY 1,2,3