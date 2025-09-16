CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    product_name VARCHAR(255) NOT NULL
);

INSERT INTO customers (name) VALUES ('alexey'), ('ivan'), ('maria');
INSERT INTO orders (customer_id, product_name) VALUES
    (1, 'Laptop'),
    (2, 'Phone'),
    (3, 'Tablet');
