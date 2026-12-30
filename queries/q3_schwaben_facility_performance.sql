SELECT
    fa.facility_type,
    es.source_name,
    COUNT(*) AS fact_records,
    SUM(f.consumption_kwh) AS total_consumption_kwh,
    AVG(f.consumption_kwh) AS avg_daily_consumption_kwh,
    SUM(f.cost) AS total_cost_eur
FROM fact_energy_consumption AS f
JOIN dim_facility AS fa
    ON f.facility_key = fa.facility_key
JOIN dim_location AS l
    ON fa.location_key = l.location_key
JOIN dim_energy_source AS es
    ON fa.energy_source_key = es.energy_source_key
JOIN dim_time AS t
    ON f.time_key = t.time_key
WHERE l.admin_region = 'Schwaben'
  AND t.year = 2025
GROUP BY fa.facility_type, es.source_name
ORDER BY total_consumption_kwh DESC;
