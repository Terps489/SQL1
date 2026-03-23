SELECT piz.name FROM
(
    SELECT * FROM person_visits
    JOIN person ON person_id = person.id
    WHERE visit_date = '2022-01-08' and person.name = 'Dmitriy'
) 
JOIN pizzeria piz ON pizzeria_id = piz.id
JOIN menu m ON m.pizzeria_id = piz.id
WHERE m.price < 800;