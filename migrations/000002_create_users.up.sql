CREATE SCHEMA IF NOT EXISTS usermgmt;

CREATE TABLE IF NOT EXISTS usermgmt.users (
    id UUID PRIMARY KEY,
    email TEXT NOT NULL UNIQUE,
    age INT,
    country_id UUID,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    avatar_url TEXT NOT NULL,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT now(),
    updated_at TIMESTAMP DEFAULT now()
);
