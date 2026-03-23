--1/2
BEGIN;
--1
UPDATE pizzeria 
SET rating = 3.3
WHERE id = 1;
--2
UPDATE pizzeria 
SET rating = 3.4
WHERE id = 2;
--1
UPDATE pizzeria 
SET rating = 3.4
WHERE id = 2;
--2
UPDATE pizzeria 
SET rating = 3.3
WHERE id = 1;
--1/2
COMMIT;