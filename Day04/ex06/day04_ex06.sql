CREATE MATERIALIZED VIEW mv_dmitriy_visits_and_eats AS
SELECT piz.name AS pizzeria_name FROM menu
JOIN pizzeria AS piz ON piz.id = pizzeria_id
WHERE pizzeria_id IN
(SELECT pizzeria_id FROM person_visits
JOIN person AS p ON person_id = p.id
WHERE p.name = 'Dmitriy' AND visit_date = '2022-01-08')
AND price < 800;