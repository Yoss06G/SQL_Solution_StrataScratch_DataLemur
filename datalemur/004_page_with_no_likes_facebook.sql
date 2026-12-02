-- Platform:   DataLemur
-- Problem:    Page With No Likes (Facebook)
-- Link:       <TODO: paste the exercise URL>
-- Difficulty: Easy
-- Techniques: LEFT JOIN anti-join (IS NULL)
-- Dialect:    PostgreSQL
--
-- Task (in my words): return the ids of pages that have zero likes,
-- sorted ascending.
--
-- Notes:
--   * LEFT JOIN keeps every page; pages without likes get NULLs on the
--     page_likes side. Filtering on those NULLs gives the pages with none.
--   * I check pl.page_id IS NULL (the join key) instead of liked_date,
--     because a real like row could in theory have a NULL date.
--   * Alternative: WHERE NOT EXISTS (SELECT 1 FROM page_likes ...).

SELECT p.page_id
FROM pages AS p
LEFT JOIN page_likes AS pl
  ON pl.page_id = p.page_id
WHERE pl.page_id IS NULL
ORDER BY p.page_id ASC;
