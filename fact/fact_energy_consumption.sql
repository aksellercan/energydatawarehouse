CREATE TABLE fact_energy_consumption (
    consumption_key INTEGER PRIMARY KEY,
    facility_key INTEGER NOT NULL,
    time_key INTEGER NOT NULL,
    consumption_kwh DECIMAL(14,2) NOT NULL,
    cost DECIMAL(14,2),
    FOREIGN KEY (facility_key) REFERENCES dim_facility(facility_key),
    FOREIGN KEY (time_key) REFERENCES dim_time(time_key)
);
