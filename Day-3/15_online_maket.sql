-- Revenue generated per seller (SUM)
SELECT s.seller_id, s.name, SUM(p.amount) AS total_revenue
FROM sellers s
JOIN products pr ON s.seller_id = pr.seller_id
JOIN purchases p ON pr.product_id = p.product_id
GROUP BY s.seller_id, s.name;

-- Most purchased products (COUNT)
SELECT pr.product_id, pr.name, COUNT(p.purchase_id) AS total_purchases
FROM products pr
JOIN purchases p ON pr.product_id = p.product_id
GROUP BY pr.product_id, pr.name
ORDER BY total_purchases DESC;

-- Sellers with revenue > ₹1,00,000
SELECT s.seller_id, s.name, SUM(p.amount) AS total_revenue
FROM sellers s
JOIN products pr ON s.seller_id = pr.seller_id
JOIN purchases p ON pr.product_id = p.product_id
GROUP BY s.seller_id, s.name
HAVING SUM(p.amount) > 100000;

-- INNER JOIN purchases ↔ products ↔ sellers
SELECT s.name AS seller_name, pr.name AS product_name, p.amount
FROM purchases p
JOIN products pr ON p.product_id = pr.product_id
JOIN sellers s ON pr.seller_id = s.seller_id;

-- LEFT JOIN: sellers ↔ products
SELECT s.name AS seller_name, pr.name AS product_name
FROM sellers s
LEFT JOIN products pr ON s.seller_id = pr.seller_id;

-- SELF JOIN sellers from the same city
SELECT s1.name AS seller1, s2.name AS seller2, s1.city
FROM sellers s1
JOIN sellers s2 ON s1.city = s2.city AND s1.seller_id <> s2.seller_id;
