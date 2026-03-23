SELECT name FROM person p
JOIN
(
    SELECT person_id, menu.pizza_name FROM person_order
    JOIN menu ON menu_id = menu.id
) 
ON person_id = p.id
WHERE gender = 'female'
    AND pizza_name LIKE ANY (ARRAY['cheese%','pepp%'])
GROUP BY name
HAVING COUNT(*) > 1
ORDER BY name ASC;