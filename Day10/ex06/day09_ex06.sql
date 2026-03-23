CREATE OR REPLACE FUNCTION fnc_person_visits_and_eats_on_date
(pperson VARCHAR DEFAULT 'Dmitriy',
pprice NUMERIC DEFAULT 500,
pdate DATE DEFAULT '2022-01-08')
    RETURNS TABLE (pizzeria_name varchar) 
    LANGUAGE PLPGSQL
    AS
    $$
    BEGIN
        RETURN QUERY
        SELECT DISTINCT pz.name
        FROM person p
        JOIN person_visits pv ON p.id = pv.person_id
        JOIN pizzeria pz ON pz.id = pv.pizzeria_id
        JOIN menu m ON m.pizzeria_id = pz.id
        WHERE p.name = pperson 
            AND pv.visit_date = pdate
            AND m.price < pprice;
    END;
    $$;

select *
from fnc_person_visits_and_eats_on_date(pprice := 800);

select *
from fnc_person_visits_and_eats_on_date(pperson := 'Anna',pprice := 1300,pdate := '2022-01-01');
