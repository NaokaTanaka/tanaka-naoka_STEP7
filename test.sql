-- 設問１
SELECT * FROM users;

-- 設問２
SELECT * FROM users WHERE created_at LIKE '2024%';

-- 設問３
SELECT * FROM users WHERE age <= 30 AND gender = 'female';

-- 設問４
SELECT products.product_name, products.price FROM products;

-- 設問５
SELECT users.name, orders.order_date
FROM orders
JOIN users
  ON orders.user_id = users.id;

-- 設問６
SELECT
    order_items.order_id AS order_id,
    products.product_name AS product_name,
    order_items.quantity AS quantity,
    products.price AS price,
    order_items.quantity * products.price AS amount
FROM order_items
INNER JOIN products
  ON order_items.product_id = products.id
ORDER BY order_items.order_id;

-- 設問７
SELECT users.id, users.name,
  COUNT(orders.id) AS order_count
FROM users
LEFT JOIN orders
  ON users.id = orders.user_id
GROUP BY users.id, users.name;

-- 設問８
SELECT
  users.id,
  users.name,
  SUM(products.price * order_items.quantity) AS total_amount
FROM users
JOIN orders
  ON users.id = orders.user_id
JOIN order_items
  ON orders.id = order_items.order_id
JOIN products
  ON order_items.product_id = products.id
GROUP BY users.id, users.name;

-- 設問９
SELECT users.name,
  SUM(products.price * order_items.quantity) AS total_amount
FROM users
JOIN orders
  ON users.id = orders.user_id
JOIN order_items
  ON orders.id = order_items.order_id
JOIN products
  ON order_items.product_id = products.id
GROUP BY users.id, users.name
ORDER BY total_amount DESC
LIMIT 1;

-- 設問１０
SELECT products.product_name,
  SUM(order_items.quantity) AS total_quantity
FROM products
JOIN order_items
  ON products.id = order_items.product_id
GROUP BY products.id, products.product_name;

-- 設問１１
SELECT users.*
FROM users
LEFT JOIN orders
  ON users.id = orders.user_id
WHERE orders.id IS NULL;

-- 設問１２
SELECT order_items.order_id
FROM order_items
GROUP BY order_items.order_id
HAVING COUNT(DISTINCT order_items.product_id) >= 2;

-- 設問１３
SELECT DISTINCT users.name
FROM users
JOIN orders
  ON users.id = orders.user_id
JOIN order_items
  ON orders.id = order_items.order_id
JOIN products
  ON order_items.product_id = products.id
WHERE products.product_name = 'テレビ';

-- 設問１４
SELECT
  orders.order_date,
  users.name,
  products.product_name,
  order_items.quantity,
  products.price * order_items.quantity AS total_price
FROM orders
JOIN users
  ON orders.user_id = users.id
JOIN order_items
  ON orders.id = order_items.order_id
JOIN products
  ON order_items.product_id = products.id;

-- 設問１５
SELECT products.product_name
FROM products
JOIN order_items
  ON products.id = order_items.product_id
GROUP BY products.id, products.product_name
ORDER BY SUM(order_items.quantity) DESC
LIMIT 1;

-- 設問１６
SELECT DATE_FORMAT(orders.order_date, '%Y-%m') AS order_month,
  COUNT(*) AS order_count
FROM orders
GROUP BY DATE_FORMAT(orders.order_date, '%Y-%m');

-- 設問１７
SELECT products.*
FROM products
LEFT JOIN order_items
  ON products.id = order_items.product_id
WHERE order_items.id IS NULL;

-- 設問１８
CREATE INDEX idx_order_items_product_id
ON order_items (product_id);

-- 設問１９
SELECT users.id, users.name,
  AVG(order_totals.order_total) AS avg_order_amount
FROM (
  SELECT orders.id, orders.user_id,
    SUM(products.price * order_items.quantity) AS order_total
  FROM orders
  JOIN order_items
    ON orders.id = order_items.order_id
  JOIN products
    ON order_items.product_id = products.id
  GROUP BY orders.id, orders.user_id
) AS order_totals
JOIN users
  ON order_totals.user_id = users.id
GROUP BY users.id, users.name;

-- 設問２０
SELECT users.id, users.name,
  MAX(orders.order_date) AS latest_order_date
FROM users
LEFT JOIN orders
  ON users.id = orders.user_id
GROUP BY users.id, users.name;

-- 設問２１
INSERT INTO users (id, name, age, gender, created_at)
VALUES (6, '中村愛', 25, '女性', '2025-06-01');

-- 設問２２
INSERT INTO products (id, product_name, price)
VALUES (6, 'エアコン', 60000);

-- 設問２３
INSERT INTO orders (id, user_id, order_date)
VALUES (10, 1, '2025-06-10');

-- 設問２４
INSERT INTO order_items (id, order_id, product_id, quantity)
VALUES (10, 10, 6, 1);

-- 設問２５
UPDATE users
SET age = 24
WHERE name = '田中美咲'
  AND age = 23;

-- 設問２６
UPDATE products
SET price = price * 1.1;

-- 設問２７
UPDATE orders
SET order_date = '2024-05-01'
WHERE order_date < '2024-05-01';

-- 設問２８
DELETE FROM users
WHERE name = '高橋健一';

-- 設問２９
DELETE FROM order_items
WHERE order_items.order_id = 5;

-- 設問３０
DELETE FROM products
WHERE products.id NOT IN (
  SELECT DISTINCT order_items.product_id
  FROM order_items);