SELECT action_date, person.name as person_name FROM
(SELECT order_date AS action_date, person_id FROM person_order
INTERSECT
SELECT visit_date AS action_date, person_id  FROM person_visits)
JOIN person ON person_id = person.id
ORDER BY 1 ASC, 2 DESC;