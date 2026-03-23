SELECT m.pizza_name, m.price, pizzeria.name AS pizzeria_name, visit_date FROM(
    SELECT p.name,pizzeria_id,visit_date FROM person_visits
    JOIN person p ON p.id = person_id
    WHERE name = 'Kate'
) pv LEFT JOIN menu m ON m.pizzeria_id = pv.pizzeria_id
JOIN pizzeria ON pizzeria.id = pv.pizzeria_id
WHERE price BETWEEN 800 AND 1000
ORDER BY pizza_name, price, pizzeria_name;