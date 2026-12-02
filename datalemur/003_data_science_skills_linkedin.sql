-- Platform:   DataLemur
-- Problem:    Data Science Skills (LinkedIn)
-- Link:       <TODO: paste the exercise URL>
-- Difficulty: Easy
-- Techniques: GROUP BY, HAVING, COUNT(DISTINCT)
-- Dialect:    PostgreSQL
--
-- Task (in my words): find candidates who have ALL of Python, Tableau and
-- PostgreSQL, sorted by candidate_id.
--
-- Notes:
--   * Filter rows to the required skills (WHERE), group by candidate, and
--     keep only groups that contain all 3 (HAVING).
--   * COUNT(DISTINCT skill) keeps the query correct even if a skill is
--     duplicated. The "= 3" is hard-coded to the 3 required skills.

SELECT candidate_id
FROM candidates
WHERE skill IN ('Python', 'Tableau', 'PostgreSQL')
GROUP BY candidate_id
HAVING COUNT(DISTINCT skill) = 3
ORDER BY candidate_id ASC;
