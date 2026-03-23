SELECT
    one.name AS person_name1,
    two.name AS person_name2,
    one.address AS common_address
FROM person AS one
JOIN person AS two ON two.address = one.address
WHERE one.id > two.id
ORDER BY 1 ASC, 2 ASC, 3 ASC;