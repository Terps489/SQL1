CREATE UNIQUE INDEX idx_person_discounts_unique ON person_discounts (
    person_id, pizzeria_id);

EXPLAIN ANALYZE
SELECT * FROM person_discounts
WHERE person_id IN (1,2,3) and pizzeria_id IN (1,2,3);

SET random_page_cost = 0.1;
SET random_page_cost = 4;