SELECT id as object_id, name as object_name FROM person
UNION ALL
SELECT id, pizza_name FROM menu
ORDER BY 1 ASC, 2 ASC;