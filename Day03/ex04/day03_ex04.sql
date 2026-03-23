SELECT piz.name AS pizzeria_name
FROM person_order po
JOIN menu m ON po.menu_id = m.id
JOIN pizzeria piz ON m.pizzeria_id = piz.id
JOIN person p ON po.person_id = p.id
GROUP BY piz.name
HAVING COUNT(DISTINCT p.gender) = 1
ORDER BY 1 ASC;

(SELECT DISTINCT piz.name AS pizzeria_name FROM person_order
JOIN person p on person_id = p.id
JOIN menu m on menu_id = m.id
JOIN pizzeria piz ON m.pizzeria_id = piz.id
WHERE p.gender = 'female'
EXCEPT ALL
SELECT DISTINCT piz.name AS pizzeria_name FROM person_order
JOIN person p on person_id = p.id
JOIN menu m on menu_id = m.id
JOIN pizzeria piz ON m.pizzeria_id = piz.id
WHERE p.gender = 'male')
UNION ALL
(
SELECT DISTINCT piz.name AS pizzeria_name FROM person_order
JOIN person p on person_id = p.id
JOIN menu m on menu_id = m.id
JOIN pizzeria piz ON m.pizzeria_id = piz.id
WHERE p.gender = 'male'
EXCEPT ALL
SELECT DISTINCT piz.name AS pizzeria_name FROM person_order
JOIN person p on person_id = p.id
JOIN menu m on menu_id = m.id
JOIN pizzeria piz ON m.pizzeria_id = piz.id
WHERE p.gender = 'female')
ORDER BY 1 ASC;