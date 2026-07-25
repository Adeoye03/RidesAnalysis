SELECT
    r.ride_id,
    d.name AS drivers_name,
    ri.name AS riders_name,
    r.pickup_city,
    r.dropoff_city,
    p.method,
   r.distance_km
FROM rides_final r
JOIN drivers_final d ON r.driver_id = d.driver_id
JOIN riders_final ri ON r.rider_id = ri.rider_id
JOIN payments_final p ON r.ride_id = p.ride_id
WHERE p.amount > 0
ORDER BY r.distance_km DESC
LIMIT 10;
