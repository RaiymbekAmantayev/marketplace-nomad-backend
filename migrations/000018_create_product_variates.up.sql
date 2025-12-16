ALTER TABLE goods.product_colors
ADD CONSTRAINT uq_product_colors_color_id UNIQUE (color_id);

CREATE TABLE IF NOT EXISTS goods.product_varieties (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id UUID NOT NULL,
    size_id UUID,      -- FK на product_sizes.id
    color_id UUID,     -- FK на product_colors.color_id
    price NUMERIC NOT NULL,
    stock INT DEFAULT 0,
    is_made_to_order BOOLEAN DEFAULT FALSE,
    lead_time_max_days INT,
    material TEXT,

    CONSTRAINT fk_variety_product
        FOREIGN KEY (product_id)
        REFERENCES goods.products (id)
        ON DELETE CASCADE,

    CONSTRAINT fk_variety_size
        FOREIGN KEY (size_id)
        REFERENCES goods.product_sizes (id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_variety_color
        FOREIGN KEY (color_id)
        REFERENCES goods.product_colors (color_id)
        ON DELETE RESTRICT
);
