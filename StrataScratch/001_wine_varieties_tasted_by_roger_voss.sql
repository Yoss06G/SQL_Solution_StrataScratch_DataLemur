-- Platform:   StrataScratch
-- Problem:    Wine varieties tasted by 'Roger Voss' (ID 10024)
-- Link:       <TODO: paste the exercise URL>
-- Difficulty: Easy
-- Techniques: DISTINCT, filtering with IS NOT NULL
-- Dialect:    PostgreSQL
--
-- Task (in my words): list the unique wine varieties tasted by Roger Voss,
-- only counting wines that have a value in region_1.
--
-- Notes:
--   * NULL is never equal to anything, so "has a value" is IS NOT NULL,
--     not "<> ''" or "!= NULL".
--   * DISTINCT is needed because the same variety appears in many reviews.

SELECT DISTINCT variety
FROM winemag_p2
WHERE taster_name = 'Roger Voss'
  AND region_1 IS NOT NULL;
