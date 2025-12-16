CREATE TABLE IF NOT EXISTS goods.product_description (
    product_id UUID PRIMARY KEY,
    description TEXT,

    CONSTRAINT fk_products_product_description
        FOREIGN KEY (product_id)
        REFERENCES goods.products (id)
        ON DELETE RESTRICT
);
