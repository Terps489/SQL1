CREATE VIEW v_price_with_discount AS 
SELECT p.name,m.pizza_name,m.price,
(m.price - m.price*0.1)::INT AS discount_price
 FROM person_order
 JOIN person p ON person_id = p.id
 JOIN menu m ON menu_id = m.id
 ORDER BY 1,2;
