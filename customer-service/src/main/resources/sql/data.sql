DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS portfolio_item;

CREATE TABLE customer (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    balance INT
);

CREATE TABLE portfolio_item (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    ticker VARCHAR(10),
    quantity INT,

    FOREIGN KEY (customer_id) REFERENCES customer(id)
);

INSERT INTO customer(name, balance)
    VALUES
        ('Sam', 10000),
        ('Mike', 10000),
        ('John', 10000);