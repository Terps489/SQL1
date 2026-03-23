SELECT piz.name AS pizzeria_name FROM (
    SELECT visit_date,pv.pizzeria_id FROM person_visits pv
    JOIN person p ON pv.person_id = p.id
    WHERE p.name = 'Andrey'
    EXCEPT ALL
    SELECT order_date,pv.pizzeria_id FROM person_order po
    JOIN person p ON po.person_id = p.id
    JOIN person_visits pv ON po.person_id = pv.person_id
    WHERE p.name = 'Andrey'
) JOIN pizzeria piz ON piz.id = pizzeria_id 