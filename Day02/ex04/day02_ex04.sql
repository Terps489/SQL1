SELECT  pizza_name AS pizza_name,
        p.name AS pizzeria_name,
        price
FROM menu m
JOIN pizzeria p ON m.pizzeria_id = p.id
WHERE pizza_name LIKE ANY(ARRAY['pepperoni%','mushroom%'])
ORDER BY 1,2;