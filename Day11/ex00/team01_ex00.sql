SELECT
    part1.name, part1.lastname, 
    part1.type, part1.volume,
    COALESCE(currency.name, 'not defined') currency_name,
    COALESCE(currency.rate_to_usd, 1) last_rate_to_usd,
    COALESCE(currency.rate_to_usd * part1.volume, part1.volume) total_volume_in_usd
FROM
(
    SELECT
        COALESCE("user".name, 'not defined') name,
        COALESCE("user".lastname, 'not defined') lastname,
        balance.type,
        SUM(balance.money) volume,
        balance.currency_id
    FROM balance
    LEFT JOIN "user" ON balance.user_id = "user".id
    GROUP BY 1,2,3,5
) AS part1
LEFT JOIN currency ON part1.currency_id = currency.id
WHERE currency.updated = (
    SELECT MAX(updated) 
    FROM currency c2 
    WHERE c2.id = currency.id
) OR currency.updated IS NULL
ORDER BY 1 DESC, 2 ASC, 3 ASC;

