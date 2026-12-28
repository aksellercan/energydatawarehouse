CREATE IF NOT EXISTS dim_location(
    location_key INTEGER PRIMARY,
    city VARCHAR(100),
    district VARCHAR(100),
    admin_region VARCHAR(100),
);