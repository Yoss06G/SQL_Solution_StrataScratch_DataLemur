-- Platform:   StrataScratch
-- Problem:    Completion Rate by Title (ID 10803)
-- Link:       <TODO: paste the exercise URL>
-- Difficulty: Easy
-- Techniques: AVG as a proportion, HAVING, INNER JOIN, ROUND
-- Dialect:    PostgreSQL
--
-- Task (in my words): for each title with at least 100 viewing sessions,
-- the percentage of its sessions that were completed, rounded to 1 decimal.
--
-- Notes:
--   * Averaging a 0/1 column gives the share of 1s, so
--     AVG(completed) * 100.0 is the completion percentage.
--   * The 100-session minimum is a condition on a group, so it goes in
--     HAVING, not WHERE.
--   * Group by t.title_id as well as t.title_name in case two titles
--     share a name.
--   * Caveat: AVG ignores NULLs. If completed could be NULL, those
--     sessions would drop out of the denominator even though the
--     statement says to count them. In that case use
--     AVG(COALESCE(completed, 0)).

SELECT
  t.title_name,
  ROUND(AVG(s.completed) * 100.0, 1) AS completion_rate
FROM stream_sessions AS s
INNER JOIN stream_titles AS t
  ON s.title_id = t.title_id
GROUP BY
  t.title_id,
  t.title_name
HAVING COUNT(s.session_id) >= 100;
