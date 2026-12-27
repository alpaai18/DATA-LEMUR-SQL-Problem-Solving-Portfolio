-- 1. Ambil company_id + title yang duplikat
WITH company_with_job_posting_duplicate AS (
  SELECT
    company_id,
    title,
    description
  FROM job_listings
  GROUP BY 
    company_id,
    title,
    description
  HAVING COUNT(description) > 1
)

-- 2. Hitung total company_id yang memiliki job postingan duplikat
SELECT COUNT(company_id) AS duplicate_companies
FROM company_with_job_posting_duplicate