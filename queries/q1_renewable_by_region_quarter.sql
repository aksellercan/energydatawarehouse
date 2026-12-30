SELECT
    l.admin_region,
    t.year,
    t.quarter,
    SUM(f.consumption_kwh) AS total_consumption_kwh,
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
WHERE t.year = 2025
  AND es.energy_category = 'Renewable'
GROUP BY l.admin_region, t.year, t.quarter
ORDER BY l.admin_region, t.quarter;
