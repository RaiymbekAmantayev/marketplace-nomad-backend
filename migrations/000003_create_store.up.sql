CREATE SCHEMA IF NOT EXISTS business;

CREATE TABLE IF NOT EXISTS business.stores (
    id UUID PRIMARY KEY,
    owner_user_id UUID NOT NULL,
    title TEXT NOT NULL,
    slug TEXT NOT NULL UNIQUE,
    description TEXT,
    logo_url TEXT,
    cover_url TEXT,
    status TEXT NOT NULL DEFAULT 'draft',
    country TEXT,
    city TEXT,
    created_at TIMESTAMP DEFAULT now(),
    updated_at TIMESTAMP DEFAULT now()
);
