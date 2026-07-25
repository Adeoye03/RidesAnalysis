WITH CityDriverRevenue AS (
    SELECT 
        r.pickup_city,
        d.name AS driver_name,
       ROUND (SUM(p.amount)::numeric, 2) AS total_revenue
    FROM rides_final r
    JOIN drivers_final d ON r.driver_id = d.driver_id
    JOIN payments_final p ON r.ride_id = p.ride_id
    WHERE p.amount > 0
      AND r.request_time BETWEEN '2021-06-01' AND '2024-12-31'
    GROUP BY r.pickup_city, d.name
),
Ranked AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY pickup_city ORDER BY total_revenue DESC) AS rank_pos
    FROM CityDriverRevenue
)
SELECT pickup_city, driver_name, total_revenue
FROM Ranked
WHERE rank_pos <= 3
ORDER BY pickup_city, total_revenue DESC;
