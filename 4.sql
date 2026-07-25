WITH DriverActivity AS (
    SELECT 
        d.driver_id,
        d.name AS driver_name,
        COUNT(r.ride_id) AS total_rides,
        (
            (EXTRACT(YEAR FROM MAX(r.request_time)) - EXTRACT(YEAR FROM MIN(r.request_time))) * 12 + 
            (EXTRACT(MONTH FROM MAX(r.request_time)) - EXTRACT(MONTH FROM MIN(r.request_time))) + 1
        ) AS active_months
    FROM rides_final r
    JOIN drivers_final d ON r.driver_id = d.driver_id
    JOIN payments_final p ON r.ride_id = p.ride_id
    WHERE p.amount > 0
    GROUP BY d.driver_id, d.name
)
SELECT 
    driver_name,
    total_rides,
    active_months,
    CAST(total_rides * 1.0 / active_months AS DECIMAL(10,2)) AS avg_monthly_rides
FROM DriverActivity
ORDER BY avg_monthly_rides DESC
LIMIT 5;