SELECT 
    COALESCE(p.name, '-') AS person_name,
    pv.visit_date,
    COALESCE(piz.name, '-') AS pizzeria_name
FROM person p
FULL JOIN 
    (SELECT * FROM person_visits WHERE visit_date BETWEEN '20220101' AND '20220103') AS pv
    ON p.id = pv.person_id
FULL JOIN pizzeria piz
    ON pv.pizzeria_id = piz.id
ORDER BY 
    1 ASC, 2 ASC ,3 ASC;