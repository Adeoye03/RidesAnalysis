WITH DriverStats AS (
    SELECT 
        d.driver_id,
        d.name AS driver_name,
        COUNT(r.ride_id) AS total_rides,
        ROUND (AVG(d.rating)::numeric, 1) AS avg_rating,
        ROUND (SUM(CASE WHEN r.status = 'cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 0) AS cancellation_rate
    FROM drivers_final d
    JOIN rides_final r ON d.driver_id = r.driver_id
    JOIN payments_final p ON r.ride_id = p.ride_id
    WHERE p.amount > 0
    GROUP BY d.driver_id, d.name
)
SELECT *
FROM DriverStats
WHERE total_rides >= 30
  AND avg_rating >= 4.5
  AND cancellation_rate < 5
ORDER BY total_rides DESC, avg_rating DESC
LIMIT 10;
