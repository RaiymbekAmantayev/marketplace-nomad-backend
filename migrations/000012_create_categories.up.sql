CREATE SCHEMA IF NOT EXISTS goods;

CREATE TABLE IF NOT EXISTS goods.categories (
    id UUID PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT NULL
)