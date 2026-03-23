CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop INTEGER DEFAULT 10) 
RETURNS TABLE (number BIGINT)
AS $$
    WITH RECURSIVE fibonacci(n, a, b) AS (
    SELECT 1, 0, 1
    UNION ALL
    SELECT n + 1, b, a + b
    FROM fibonacci
    WHERE b < pstop
)
SELECT a FROM fibonacci;
$$ LANGUAGE SQL;

select * from fnc_fibonacci(100);

select * from fnc_fibonacci();