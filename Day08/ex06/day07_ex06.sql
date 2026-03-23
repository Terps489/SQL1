SELECT
pizzeria.name,
COUNT (*) count_of_orders,
ROUND (AVG(price),2) average_price,
MAX(price) max_price,
MIN(price) min_price
FROM person_order
JOIN menu on menu.id = person_order.menu_id
JOIN pizzeria on pizzeria.id = menu.pizzeria_id
GROUP BY pizzeria.name
ORDER BY 1;