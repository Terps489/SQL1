--1
BEGIN;
--2
BEGIN;
--1/2
SELECT * FROM pizzeria WHERE name  = 'Pizza Hut';
--1
UPDATE pizzeria                                  
SET rating = 4.0
WHERE pizzeria.name = 'Pizza Hut'
;
--2
UPDATE pizzeria 
SET rating = 3.6
WHERE pizzeria.name = 'Pizza Hut';
--1/2
COMMIT;
--1/2
SELECT * FROM pizzeria WHERE name  = 'Pizza Hut';