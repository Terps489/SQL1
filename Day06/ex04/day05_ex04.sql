CREATE UNIQUE INDEX idx_menu_unique ON menu (
    pizzeria_id, pizza_name);

SET random_page_cost = 0.1;

EXPLAIN ANALYZE
SELECT DISTINCT pizzeria_id, pizza_name FROM menu
WHERE pizzeria_id = 4;

SET random_page_cost = 4;