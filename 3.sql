WITH QuarterlyRevenue AS (
    SELECT 
        EXTRACT(YEAR FROM r.request_time) AS Year,
        EXTRACT(QUARTER FROM r.request_time) AS Quarter,
        ROUND(SUM(p.amount)::numeric, 2) AS Total_Revenue
    FROM rides_final r
    JOIN payments_final p ON r.ride_id = p.ride_id
    WHERE p.amount > 0
    GROUP BY 1, 2
),
YoY_Calculation AS (
    SELECT
        Year,
        Quarter,
        Total_Revenue,
        LAG(Total_Revenue, 1) OVER (
            PARTITION BY Quarter
            ORDER BY Year
        ) AS Previous_Year_Revenue
    FROM QuarterlyRevenue
)

SELECT
    Year,
    Quarter,
    Total_Revenue,
    Previous_Year_Revenue,
    ROUND(
        ( ((Total_Revenue - Previous_Year_Revenue) / Previous_Year_Revenue) * 100.0 )::numeric, 
        2
    ) AS YoY_Growth_Percent
FROM YoY_Calculation
WHERE Previous_Year_Revenue IS NOT NULL AND Previous_Year_Revenue != 0
ORDER BY YoY_Growth_Percent DESC;
