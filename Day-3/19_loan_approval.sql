-- Total loans issued per officer
SELECT o.officer_id, o.name, COUNT(l.loan_id) AS total_loans
FROM officers o
JOIN loans l ON o.officer_id = l.officer_id
GROUP BY o.officer_id, o.name;

-- Clients with repayment > ₹1,00,000
SELECT c.client_id, c.name, SUM(r.amount) AS total_repaid
FROM clients c
JOIN repayments r ON c.client_id = r.client_id
GROUP BY c.client_id, c.name
HAVING SUM(r.amount) > 100000;

-- Officers approving more than 10 loans
SELECT o.officer_id, o.name, COUNT(l.loan_id) AS loans_approved
FROM officers o
JOIN loans l ON o.officer_id = l.officer_id
GROUP BY o.officer_id, o.name
HAVING COUNT(l.loan_id) > 10;

-- INNER JOIN: clients ↔ loans ↔ officers
SELECT c.client_id, c.name AS client_name, l.loan_id, o.name AS officer_name
FROM clients c
JOIN loans l ON c.client_id = l.client_id
JOIN officers o ON l.officer_id = o.officer_id;

-- FULL OUTER JOIN: loans ↔ repayments (may vary by DBMS)
SELECT l.loan_id, r.repayment_id, l.amount AS loan_amount, r.amount AS repaid_amount
FROM loans l
FULL OUTER JOIN repayments r ON l.loan_id = r.loan_id;

-- SELF JOIN: clients from same city
SELECT c1.client_id AS client1, c2.client_
