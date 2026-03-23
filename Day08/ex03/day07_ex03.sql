SELECT name, COUNT(*) total_count FROM
(
    SELECT pizzeria.name
    FROM person_order
    JOIN menu ON person_order.menu_id = menu.id
    JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
    UNION ALL
    SELECT pizzeria.name
    FROM person_visits
    JOIN pizzeria ON person_visits.pizzeria_id = pizzeria.id
)
GROUP BY name
ORDER BY 2 DESC, 1 ASC;
