SELECT 
    ri.rider_id,
    ri.name AS rider_name,
    COUNT(DISTINCT r.ride_id) AS total_rides
FROM riders_final ri
JOIN rides_final r ON ri.rider_id = r.rider_id
JOIN payments_final p ON r.ride_id = p.ride_id
WHERE p.amount > 0
GROUP BY ri.rider_id, ri.name
HAVING COUNT(DISTINCT r.ride_id) > 10
   AND SUM(CASE WHEN p.method = 'Cash' THEN 1 ELSE 0 END) = 0;
