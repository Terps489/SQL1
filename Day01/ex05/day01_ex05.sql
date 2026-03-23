SELECT 
pe.id AS "person.id",
pe.name AS "person.name",
age, gender, address,
pi.id AS "pizzeria.id",
pi.name AS "pizzeria.name",
rating
FROM person pe
CROSS JOIN pizzeria pi
ORDER BY pe.id, pi.id;