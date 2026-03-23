SELECT name AS object_name FROM (
    SELECT name, 1 as sort FROM person
    UNION ALL
    SELECT pizza_name, 2 FROM menu
)
ORDER BY sort ASC, object_name ASC;