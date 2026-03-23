create table TSP
( 
  point1 varchar not null,
  point2 varchar not null,
  cost integer not null
);

INSERT INTO tsp VALUES  ('a', 'b', 10),
                        ('a', 'd', 20),
                        ('a', 'c', 15),
                        ('b', 'a', 10),
                        ('c', 'a', 15),
                        ('d', 'a', 20),
                        ('b', 'd', 25),
                        ('b', 'c', 35),
                        ('d', 'b', 25),
                        ('c', 'b', 35),
                        ('d', 'c', 30),
                        ('c', 'd', 30);

CREATE VIEW full_view AS (
WITH RECURSIVE temp (point1, point2, cost, total_cost, tour) AS (
  SELECT point1, point2, cost, 
  CAST(cost AS INTEGER) AS total_cost,
  CAST(point1 || ',' || point2 AS VARCHAR(50)) AS tour
  FROM tsp WHERE point1 = 'a' 
  UNION
  SELECT t2.point1, t2.point2, t2.cost,
  CAST(temp.total_cost + t2.cost AS INTEGER),
  CAST(temp.tour || ',' || t2.point2 AS VARCHAR(50)) 
  FROM tsp t2 
  JOIN temp ON temp.point2 = t2.point1
  WHERE temp.tour NOT LIKE '%' || t2.point2 || '%' OR t2.point2 = 'a'
)
SELECT total_cost, 
  '{' || tour || '}' AS tour 
FROM temp
WHERE tour LIKE '%a%' 
  AND tour LIKE '%b%' 
  AND tour LIKE '%c%' 
  AND tour LIKE '%d%'
  AND point2 = 'a'
  AND length(tour) = 9
);

SELECT * FROM full_view
WHERE total_cost = (SELECT MIN(total_cost) FROM full_view)
ORDER BY 1,2;