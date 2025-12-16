
CREATE TABLE IF NOT EXISTS registry.cities (
    id UUID PRIMARY KEY,
    country_id UUID NOT NULL,
    name TEXT NOT NULL,

    CONSTRAINT fk_cities_country
        FOREIGN KEY (country_id)
        REFERENCES registry.country (id)
        ON DELETE RESTRICT
);
