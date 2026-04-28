DROP DATABASE IF EXISTS goit_rdb_hw_02_1nf;
CREATE DATABASE goit_rdb_hw_02_1nf
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE goit_rdb_hw_02_1nf;

CREATE TABLE order_lines_1nf (
  order_number INT UNSIGNED NOT NULL,
  product_name VARCHAR(100) NOT NULL,
  quantity INT UNSIGNED NOT NULL,
  customer_address VARCHAR(255) NOT NULL,
  order_date DATE NOT NULL,
  customer_name VARCHAR(100) NOT NULL,
  PRIMARY KEY (order_number, product_name),
  CONSTRAINT chk_order_lines_1nf_quantity CHECK (quantity > 0)
);
