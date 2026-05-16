CREATE TABLE hw8_transactions (
    id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    amount NUMERIC(10, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO hw8_transactions (user_id, amount) VALUES
    (1, 100.50),
    (2, 250.00),
    (3, 75.25),
    (4, 1200.00),
    (5, 42.10);
