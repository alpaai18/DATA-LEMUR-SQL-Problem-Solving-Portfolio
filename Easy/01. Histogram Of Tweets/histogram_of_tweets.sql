-- 1. Filter Hanya Tahun 2022
WITH filter_2022 AS (
  SELECT *
  FROM tweets
  WHERE EXTRACT(YEAR FROM tweet_date) = '2022'
),

-- 2. Hitung Berapa Kali ID_User Membuat Tweet
count_tweet_create AS (
  SELECT 
    user_id,
    COUNT(tweet_id) AS tweet_bucket
  FROM filter_2022
  GROUP BY user_id
)

-- 3. Hitung Berapa Kali Kemunculan ID_User
SELECT
  tweet_bucket,
  COUNT(user_id) AS users_num
FROM count_tweet_create
GROUP BY tweet_bucket
