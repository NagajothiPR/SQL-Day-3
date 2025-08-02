-- Count leads per sales rep
SELECT s.sales_rep_id, s.name, COUNT(l.lead_id) AS lead_count
FROM sales_reps s
JOIN leads l ON s.sales_rep_id = l.sales_rep_id
GROUP BY s.sales_rep_id, s.name;

-- Average conversion time (days between lead and client creation)
SELECT AVG(DATEDIFF(c.join_date, l.lead_date)) AS avg_conversion_days
FROM leads l
JOIN clients c ON l.lead_id = c.lead_id;

-- Reps who closed more than 5 deals
SELECT s.sales_rep_id, s.name, COUNT(c.client_id) AS deals_closed
FROM sales_reps s
JOIN clients c ON s.sales_rep_id = c.sales_rep_id
GROUP BY s.sales_rep_id, s.name
HAVING COUNT(c.client_id) > 5;

-- INNER JOIN reps and leads
SELECT s.name AS rep_name, l.lead_id, l.lead_date
FROM sales_reps s
INNER JOIN leads l ON s.sales_rep_id = l.sales_rep_id;

-- RIGHT JOIN: reps and clients
SELECT s.name AS rep_name, c.name AS client_name
FROM sales_reps s
RIGHT JOIN clients c ON s.sales_rep_id = c.sales_rep_id;

-- SELF JOIN to compare reps from the same region
SELECT s1.name AS rep1, s2.name AS rep2, s1.region
FROM sales_reps s1
JOIN sales_reps s2 ON s1.region = s2.region AND s1.sales_rep_id <> s2.sales_rep_id;
