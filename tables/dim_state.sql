CREATE TABLE dim_state(
    state_key PRIMARY INTEGER,
    state_name VARCHAR(24),
    country_key -- foreign key
);