-- 1. Filter Tahun Hanya 2021
WITH only_2021_data AS (
  SELECT 
    user_id,
    post_date
  FROM posts
  WHERE EXTRACT(YEAR FROM post_date) = 2021
),

-- 2. Ambil Min() dan Max() post_date masing - masing user
min_max_post AS (
  SELECT
    user_id,
    MIN(post_date) OVER (PARTITION BY user_id) AS minimum_date_posting,
    MAX(post_date) OVER (PARTITION BY user_id) AS maximum_date_posting
  FROM only_2021_data
),

-- 3. Buat Selisih hari dari minimum & maximum posting
create_days_between_max_min_post AS (
  SELECT
    user_id,
    EXTRACT(DAY FROM maximum_date_posting - minimum_date_posting) AS days_between
  FROM min_max_post
)

SELECT DISTINCT
  user_id,
  days_between
FROM create_days_between_max_min_post
WHERE days_between != 0