SELECT 
    r.pickup_city,
   ROUND (COUNT(*) FILTER (WHERE r.status = 'cancelled') * 100.0 / COUNT(*), 2) AS cancellation_rate
FROM rides r
GROUP BY r.pickup_city
ORDER BY cancellation_rate DESC;
