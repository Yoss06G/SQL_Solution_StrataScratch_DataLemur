-- Platform:   StrataScratch
-- Problem:    Find all posts which were reacted to with a heart (ID 10087)
-- Link:       <TODO: paste the exercise URL>
-- Difficulty: Easy
-- Techniques: INNER JOIN, DISTINCT
-- Dialect:    PostgreSQL
--
-- Task (in my words): return every column of facebook_posts for the posts
-- that received at least one 'heart' reaction.
--
-- Notes:
--   * A post can get many heart reactions, so the join repeats the post
--     once per reaction. DISTINCT collapses those repeats.
--   * Alternative without DISTINCT: filter with
--     WHERE post_id IN (SELECT post_id FROM facebook_reactions
--                       WHERE reaction = 'heart').

SELECT DISTINCT
  fp.post_date,
  fp.post_id,
  fp.post_keywords,
  fp.post_text,
  fp.poster
FROM facebook_reactions AS fb
INNER JOIN facebook_posts AS fp
  ON fb.post_id = fp.post_id
WHERE fb.reaction = 'heart';
