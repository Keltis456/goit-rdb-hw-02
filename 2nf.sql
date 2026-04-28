DROP DATABASE IF EXISTS goit_rdb_hw_02_2nf;
CREATE DATABASE goit_rdb_hw_02_2nf
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE goit_rdb_hw_02_2nf;

CREATE TABLE orders_2nf (
  order_number INT UNSIGNED PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL,
  customer_address VARCHAR(255) NOT NULL,
  order_date DATE NOT NULL
);

CREATE TABLE products_2nf (
  product_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  CONSTRAINT uq_products_2nf_name UNIQUE (product_name)
);

CREATE TABLE order_items_2nf (
  order_number INT UNSIGNED NOT NULL,
  product_id INT UNSIGNED NOT NULL,
  quantity INT UNSIGNED NOT NULL,
  PRIMARY KEY (order_number, product_id),
  CONSTRAINT fk_order_items_2nf_order
    FOREIGN KEY (order_number) REFERENCES orders_2nf (order_number)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CONSTRAINT fk_order_items_2nf_product
    FOREIGN KEY (product_id) REFERENCES products_2nf (product_id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT chk_order_items_2nf_quantity CHECK (quantity > 0)
);
