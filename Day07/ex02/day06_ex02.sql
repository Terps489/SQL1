SELECT 
    p.name, m.pizza_name,
    m.price,  
    ROUND(price * (1 - dis.discount/100) , 2) AS discount_price,
    pizzeria.name AS pizzeria_name
FROM person_order po
JOIN person p ON po.person_id = p.id
JOIN menu m ON menu_id = m.id
JOIN person_discounts dis ON 
    po.person_id = dis.person_id AND 
    m.pizzeria_id = dis.pizzeria_id
JOIN pizzeria ON m.pizzeria_id = pizzeria.id
ORDER BY 1,2;