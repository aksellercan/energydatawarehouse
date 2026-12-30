CREATE TABLE dim_facility (
    facility_key INTEGER PRIMARY KEY,
    facility_name VARCHAR(256),
    facility_type VARCHAR(64),
    location_key INTEGER,
    energy_source_key INTEGER,
    FOREIGN KEY (location_key) REFERENCES dim_location(location_key),
    FOREIGN KEY (energy_source_key) REFERENCES dim_energy_source(energy_source_key)
);
