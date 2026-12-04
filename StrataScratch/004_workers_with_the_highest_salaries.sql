-- Platform:   StrataScratch
-- Problem:    Workers With The Highest Salaries (ID 10353)
-- Link:       <TODO: paste the exercise URL>
-- Difficulty: Easy
-- Techniques: scalar subquery, INNER JOIN
-- Dialect:    PostgreSQL
--
-- Task (in my words): among workers that have a record in the title table,
-- find the highest salary and return the job title(s) of everyone who earns
-- it, sorted alphabetically.
--
-- Notes:
--   * The subquery joins worker with title too, so the maximum is computed
--     ONLY over workers with a documented title. Taking MAX over all
--     workers would be wrong if the top earner has no title record.
--   * "= (SELECT MAX ...)" keeps every worker tied for the maximum.
--   * Alternative: RANK() OVER (ORDER BY salary DESC) = 1 on the joined set.

SELECT t.worker_title
FROM title AS t
INNER JOIN worker AS w
  ON w.worker_id = t.worker_ref_id
WHERE w.salary = (
  SELECT MAX(w2.salary)
  FROM worker AS w2
  INNER JOIN title AS t2
    ON w2.worker_id = t2.worker_ref_id
)
ORDER BY t.worker_title ASC;
