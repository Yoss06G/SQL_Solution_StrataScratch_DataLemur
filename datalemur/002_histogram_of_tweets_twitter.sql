-- Platform:   DataLemur
-- Problem:    Histogram of Tweets (Twitter)
-- Link:       <TODO: paste the exercise URL>
-- Difficulty: Easy
-- Techniques: CTE, GROUP BY on an aggregate (two-level aggregation)
-- Dialect:    PostgreSQL
--
-- Task (in my words): count tweets per user in 2022, then group users by
-- that count and return how many users fall in each bucket.
--
-- Notes:
--   * tweet_date is a timestamp. BETWEEN '2022-01-01' AND '2022-12-31'
--     stops at 2022-12-31 00:00:00 and would miss tweets later that day.
--     A half-open range (>= start, < next year) is safer.
--   * Two aggregations: first per user, then per bucket.

WITH tweets_per_user AS (
  SELECT
    user_id,
    COUNT(tweet_id) AS tweet_bucket
  FROM tweets
  WHERE tweet_date >= '2022-01-01'
    AND tweet_date <  '2023-01-01'
  GROUP BY user_id
)
SELECT
  tweet_bucket,
  COUNT(user_id) AS users_num
FROM tweets_per_user
GROUP BY tweet_bucket
ORDER BY tweet_bucket;
