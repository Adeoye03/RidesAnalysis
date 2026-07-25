SELECT COUNT(DISTINCT r1.rider_id) AS active_riders_2024
FROM riders_final r1
JOIN rides_final r2 ON r1.rider_id = r2.rider_id
WHERE EXTRACT(YEAR FROM r1.signup_date) = 2021
  AND r2.request_time >= '2024-01-01'
  AND r2.request_time < '2025-01-01';