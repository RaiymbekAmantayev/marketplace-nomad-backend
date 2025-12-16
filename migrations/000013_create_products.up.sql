CREATE TABLE IF NOT EXISTS goods.products (
    id UUID PRIMARY KEY,
    store_id UUID NOT NULL,
    title TEXT NOT NULL,
    category_id UUID,
    status TEXT NOT NULL DEFAULT 'draft',
    price_min NUMERIC,
    price_max NUMERIC,
    min_subtitle_description TEXT,
    reviews_count INT,
    origin_country_id UUID,
    created_at TIMESTAMP DEFAULT now(),
    updated_at TIMESTAMP DEFAULT now(),

    CONSTRAINT fk_category_products
        FOREIGN KEY (category_id)
        REFERENCES goods.categories (id)
        ON DELETE RESTRICT
);
