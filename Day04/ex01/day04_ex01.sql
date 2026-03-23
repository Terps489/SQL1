SELECT name FROM v_personal_female
UNION
SELECT name FROM v_personal_male
ORDER BY 1 ASC;