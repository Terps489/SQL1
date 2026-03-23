CREATE INDEX idx_person_order_multi ON person_order (
    person_id, menu_id,order_date)


DROP INDEX idx_person_order_multi;
SHOW random_page_cost;
SET random_page_cost = 0.1;

EXPLAIN ANALYZE
SELECT person_id, menu_id,order_date
FROM person_order
WHERE person_id = 8 AND menu_id = 19;

SET random_page_cost = DEFAULT;
