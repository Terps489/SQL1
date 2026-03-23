--1
BEGIN;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
--2
BEGIN;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
--1
SELECT rating FROM pizzeria WHERE name  = 'Pizza Hut';
--2
UPDATE pizzeria 
SET rating = 3.0
WHERE pizzeria.name = 'Pizza Hut';
COMMIT;
--1
SELECT rating FROM pizzeria WHERE name  = 'Pizza Hut';
COMMIT;
--1/2
SELECT rating FROM pizzeria WHERE name  = 'Pizza Hut';