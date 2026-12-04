-- Platform:   StrataScratch
-- Problem:    Total Cost Of Orders (ID 10183)
-- Link:       <TODO: paste the exercise URL>
-- Difficulty: Easy
-- Techniques: INNER JOIN, GROUP BY, SUM
-- Dialect:    PostgreSQL
--
-- Task (in my words): total amount spent by each customer who has placed
-- at least one order. Output customer id, first name and total, sorted by
-- first name.
--
-- Notes:
--   * INNER JOIN already drops customers without orders, which is what
--     the "at least one order" condition asks for.
--   * I group by c.id AND c.first_name: two customers can share a first
--     name, and grouping by name alone would merge them.

SELECT
  c.id,
  c.first_name,
  SUM(o.total_order_cost) AS total_order_cost
FROM customers AS c
INNER JOIN orders AS o
  ON c.id = o.cust_id
GROUP BY c.id, c.first_name
ORDER BY c.first_name;
