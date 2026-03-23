insert into currency values (100, 'EUR', 0.85, '2022-01-01 13:29');
insert into currency values (100, 'EUR', 0.79, '2022-01-08 13:29');

SELECT DISTINCT
    COALESCE("user".name, 'not defined') AS name,
    COALESCE("user".lastname, 'not defined') AS lastname,
    currency.name AS currency_name,
    balance.money * COALESCE(
        (SELECT rate_to_usd FROM currency AS c1 
         WHERE c1.id = currency.id 
           AND c1.updated <= balance.updated
         ORDER BY c1.updated DESC 
         LIMIT 1),
        (SELECT rate_to_usd FROM currency AS c2 
         WHERE c2.id = currency.id 
           AND c2.updated > balance.updated
         ORDER BY c2.updated ASC 
         LIMIT 1)
    ) AS currency_in_usd
FROM balance
LEFT JOIN "user" ON balance.user_id = "user".id
INNER JOIN currency ON currency.id = balance.currency_id
ORDER BY 1 DESC, 2 ASC, 3 ASC;
