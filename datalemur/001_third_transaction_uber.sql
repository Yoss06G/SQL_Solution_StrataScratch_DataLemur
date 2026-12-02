-- Platform:   DataLemur
-- Problem:    Third Transaction (Uber)
-- Link:       <TODO: paste the exercise URL>
-- Difficulty: Medium
-- Techniques: window functions (ROW_NUMBER, PARTITION BY), CTE
-- Dialect:    PostgreSQL
--
-- Task (in my words): for every user, return their third transaction
-- (user_id, spend, transaction_date), ordered by transaction date.
--
-- Notes:
--   * ROW_NUMBER() returns the n-th ROW. DENSE_RANK() returns the n-th
--     DISTINCT value, so with tied timestamps "rank 3" can actually be
--     a user's 4th transaction.
--   * Ties in transaction_date make the order arbitrary. spend ASC is an
--     explicit tie-breaker; a unique transaction_id would be better.
--   * A window function cannot be filtered in the WHERE of the same
--     SELECT, so the filter (rn = 3) lives outside the CTE.

WITH ranked AS (
  SELECT
    user_id,
    spend,
    transaction_date,
    ROW_NUMBER() OVER (
      PARTITION BY user_id
      ORDER BY transaction_date ASC, spend ASC
    ) AS rn
  FROM transactions
)
SELECT user_id, spend, transaction_date
FROM ranked
WHERE rn = 3;
