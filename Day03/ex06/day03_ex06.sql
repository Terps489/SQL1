WITH CTE AS (
    SELECT one.pizzeria_id AS first, two.pizza_name, two.price, two.pizzeria_id AS Second
    FROM menu one
    JOIN menu two 
        ON one.price = two.price
        AND one.pizza_name = two.pizza_name
        AND one.pizzeria_id > two.pizzeria_id
)

SELECT 
pizza_name,
p1.name AS pizzeria_name_1,
p2.name AS pizzeria_name_2,
price 
FROM CTE
JOIN pizzeria p1 ON p1.id = first 
JOIN pizzeria p2 ON p2.id = second
ORDER BY 1 ASC;