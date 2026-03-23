INSERT INTO person_discounts SELECT
 row_number() OVER(),
 person_id,
 menu.pizzeria_id,
 CASE
 WHEN COUNT(*) = 1 THEN 10.5
 WHEN COUNT(*) = 2 THEN 22
 ELSE 30
 END
 FROM person_order
 JOIN menu ON menu_id = menu.id 
 GROUP BY person_id, menu.pizzeria_id
 ORDER BY person_id;


-- DROP table person_discounts;