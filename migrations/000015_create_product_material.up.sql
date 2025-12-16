CREATE TABLE IF NOT EXISTS goods.product_material (
    product_id UUID PRIMARY KEY,
    code TEXT,
    values TEXT,

    CONSTRAINT fk_products_product_description
        FOREIGN KEY (product_id)
        REFERENCES goods.products (id)
        ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS goods.size_types (
    code TEXT PRIMARY KEY,        -- clothes, shoes, rings, tech
    name TEXT NOT NULL            -- Одежда, Обувь, Кольца
);
CREATE TABLE IF NOT EXISTS goods.size_values (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    size_type_code TEXT NOT NULL,
    value TEXT NOT NULL,           -- S, M, L, XL, 42, 43
    unit TEXT,                     -- RU, EU, US, cm
    sort_order INT,

    CONSTRAINT fk_size_values_type
        FOREIGN KEY (size_type_code)
        REFERENCES goods.size_types (code)
        ON DELETE CASCADE
);
CREATE TABLE IF NOT EXISTS goods.product_sizes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id UUID NOT NULL,
    size_type_code TEXT NOT NULL,
    size_value_id UUID,
    numeric_value NUMERIC,

    CONSTRAINT fk_product_sizes_product
        FOREIGN KEY (product_id)
        REFERENCES goods.products (id)
        ON DELETE CASCADE,

    CONSTRAINT fk_product_sizes_type
        FOREIGN KEY (size_type_code)
        REFERENCES goods.size_types (code)
        ON DELETE RESTRICT,

    CONSTRAINT fk_product_sizes_value
        FOREIGN KEY (size_value_id)
        REFERENCES goods.size_values (id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_size_value
        CHECK (
            (size_value_id IS NOT NULL AND numeric_value IS NULL)
            OR
            (size_value_id IS NULL AND numeric_value IS NOT NULL)
        )
);


CREATE TABLE IF NOT EXISTS goods.colors (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    code TEXT NOT NULL UNIQUE,   -- red, blue, black
    name TEXT NOT NULL           -- Красный, Синий
);


CREATE TABLE IF NOT EXISTS goods.product_colors (
    product_id UUID NOT NULL,
    color_id UUID NOT NULL,

    PRIMARY KEY (product_id, color_id),

    CONSTRAINT fk_product_colors_product
        FOREIGN KEY (product_id)
        REFERENCES goods.products (id)
        ON DELETE CASCADE,

    CONSTRAINT fk_product_colors_color
        FOREIGN KEY (color_id)
        REFERENCES goods.colors (id)
        ON DELETE RESTRICT
);

