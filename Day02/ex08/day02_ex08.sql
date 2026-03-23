SELECT name FROM(
    SELECT * FROM person
    WHERE address IN ('Moscow', 'Samara') AND gender = 'male'
) p JOIN person_order ON p.id = person_id
JOIN menu ON menu_id = menu.id
WHERE menu.pizza_name LIKE ANY(ARRAY['pep%','mush%'])
ORDER BY 1 DESC;