-- 1. Buat Kolom Baru menggunakan subquery
SELECT DISTINCT
  (SELECT COUNT(device_type) FROM viewership WHERE device_type = 'laptop') as laptop_views,
  (SELECT COUNT(device_type) FROM viewership WHERE device_type != 'laptop') as mobile_views
FROM viewership