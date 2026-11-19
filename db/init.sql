CREATE TABLE IF NOT EXISTS products (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  price NUMERIC(10,2) NOT NULL
);

INSERT INTO products (name, price)
SELECT * FROM (VALUES
  ('DevOps Handbook', 45.99),
  ('Docker in Practice', 39.99),
  ('Linux Basics', 29.50)
) AS v(name, price)
WHERE NOT EXISTS (SELECT 1 FROM products);
