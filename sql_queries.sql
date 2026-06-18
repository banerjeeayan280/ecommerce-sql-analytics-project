-- Total Delayed Orders

SELECT COUNT(*) AS delayed_orders
FROM delay_analysis
WHERE delay_flag=1;

-- Delay Percentage

SELECT
ROUND(
COUNT(CASE WHEN delay_flag=1 THEN 1 END)*100.0/COUNT(*),
2
) AS delay_percentage
FROM delay_analysis;

-- Region Wise Analysis

SELECT
region,
COUNT(*) total_orders,
SUM(delay_flag) delayed_orders
FROM delay_analysis
GROUP BY region;

-- Shipping Mode Analysis

SELECT
ship_mode,
COUNT(*) total_orders,
SUM(delay_flag) delayed_orders
FROM delay_analysis
GROUP BY ship_mode;

-- High Risk Orders

SELECT
order_id,
traffic_index,
weather_severity,
dispatch_delay
FROM delay_analysis
WHERE
traffic_index > 7
OR weather_severity > 5
OR dispatch_delay > 2;
