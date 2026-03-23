SELECT name AS pizzeria_name FROM(
    SELECT piz.name, COUNT(*) FROM person_visits
    JOIN person p on person_id = p.id
    JOIN pizzeria piz on pizzeria_id = piz.id
    WHERE p.gender = 'female'
    GROUP BY p.gender, piz.name
    EXCEPT ALL
    SELECT piz.name, COUNT(*) FROM person_visits
    JOIN person p on person_id = p.id
    JOIN pizzeria piz on pizzeria_id = piz.id
    WHERE p.gender = 'male'
    GROUP BY p.gender, piz.name
) ORDER BY 1 ASC;

SELECT piz.name AS pizzeria_name
FROM person_visits pv
JOIN person p ON pv.person_id = p.id
JOIN pizzeria piz ON pv.pizzeria_id = piz.id
GROUP BY piz.name
HAVING COUNT(*) FILTER (WHERE p.gender = 'female') 
    != COUNT(*) FILTER (WHERE p.gender = 'male')
ORDER BY pizzeria_name;