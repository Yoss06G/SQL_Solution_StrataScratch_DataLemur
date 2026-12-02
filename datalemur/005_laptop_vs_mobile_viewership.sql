-- Platform:   DataLemur
-- Problem:    Laptop vs. Mobile Viewership
-- Link:       <TODO: paste the exercise URL>
-- Difficulty: Easy
-- Techniques: conditional aggregation (COUNT ... FILTER)
-- Dialect:    PostgreSQL
--
-- Task (in my words): total views from laptops, and total views from
-- mobile devices (tablet + phone), in a single row.
--
-- Notes:
--   * FILTER (WHERE ...) is PostgreSQL's concise form of
--     SUM(CASE WHEN ... THEN 1 ELSE 0 END).
--   * One pass over the table, no UNION or self-join needed.
--   * The output column is laptop_views (the statement has a typo).

SELECT
  COUNT(*) FILTER (WHERE device_type = 'laptop')             AS laptop_views,
  COUNT(*) FILTER (WHERE device_type IN ('tablet', 'phone')) AS mobile_views
FROM viewership;
