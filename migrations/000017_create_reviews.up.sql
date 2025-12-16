CREATE TABLE IF NOT EXISTS goods.product_reviews (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id UUID NOT NULL,
    store_id UUID NOT NULL,
    user_id UUID NOT NULL,
    rating INT NOT NULL CHECK (rating >= 1 AND rating <= 5),
    title TEXT,
    comment TEXT,
    status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('published', 'pending', 'hidden')),
    is_affects_to_avg_rating BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT now(),
    updated_at TIMESTAMPTZ DEFAULT now(),

    CONSTRAINT fk_review_product
        FOREIGN KEY (product_id)
        REFERENCES goods.products (id)
        ON DELETE CASCADE
);


CREATE TABLE IF NOT EXISTS goods.review_media (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    review_id UUID NOT NULL,
    url TEXT NOT NULL,
    sort_order INT DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT now(),

    CONSTRAINT fk_review_media
        FOREIGN KEY (review_id)
        REFERENCES goods.product_reviews (id)
        ON DELETE CASCADE
);
