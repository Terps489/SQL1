INSERT INTO person_order SELECT
(SELECT MAX(id) FROM person_order) + row_number() over(ORDER BY person.id),
person.id,
(SELECT id FROM menu WHERE pizza_name = 'Greek pizza'),
'2022-02-25'
FROM person;