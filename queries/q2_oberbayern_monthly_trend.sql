SELECT
    t.month,
    t.month_name,
    SUM(f.consumption_kwh) AS total_consumption_kwh,
    AVG(f.consumption_kwh) AS avg_daily_consumption_kwh,
    SUM(f.cost) AS total_cost_eur
FROM fact_energy_consumption AS f
JOIN dim_facility AS fa
    ON f.facility_key = fa.facility_key
JOIN dim_location AS l
    ON fa.location_key = l.location_key
JOIN dim_time AS t
    ON f.time_key = t.time_key
WHERE l.admin_region = 'Oberbayern'
  AND t.year = 2025
GROUP BY t.month, t.month_name
ORDER BY t.month;
