--1/2
SELECT * FROM pizzeria WHERE name  = 'Pizza Hut';

--1
UPDATE pizzeria                                  
SET rating = 5.0
WHERE pizzeria.name = 'Pizza Hut'
;

--1/2
SELECT * FROM pizzeria WHERE name  = 'Pizza Hut';

--1
COMMIT;

--2
SELECT * FROM pizzeria WHERE name  = 'Pizza Hut';
