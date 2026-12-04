-- Platform:   StrataScratch
-- Problem:    Calculate Samantha's and Lisa's total sales revenue (ID 10127)
-- Link:       <TODO: paste the exercise URL>
-- Difficulty: Easy
-- Techniques: SUM, filtering with IN
-- Dialect:    PostgreSQL
--
-- Task (in my words): one number: the combined sales revenue of the
-- salespeople Samantha and Lisa.
--
-- Notes:
--   * IN ('Samantha', 'Lisa') is a shorter, safer form of
--     salesperson = 'Samantha' OR salesperson = 'Lisa'.
--   * No GROUP BY: I want a single total, not one per person.

SELECT SUM(sales_revenue) AS total_sales_revenue
FROM sales_performance
WHERE salesperson IN ('Samantha', 'Lisa');
