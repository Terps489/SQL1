SELECT name,rating FROM pizzeria pi
LEFT JOIN person_visits pe
    ON pi.id = pe.pizzeria_id
WHERE pe.pizzeria_id IS NULL;