-- Count of tickets per technician
SELECT t.technician_id, t.name, COUNT(k.ticket_id) AS total_tickets
FROM technicians t
JOIN tickets k ON t.technician_id = k.technician_id
GROUP BY t.technician_id, t.name;

-- Average resolution time
SELECT AVG(resolution_time) AS avg_resolution_time
FROM tickets;

-- Technicians handling more than 10 tickets
SELECT t.technician_id, t.name, COUNT(k.ticket_id) AS total
FROM technicians t
JOIN tickets k ON t.technician_id = k.technician_id
GROUP BY t.technician_id, t.name
HAVING COUNT(k.ticket_id) > 10;

-- INNER JOIN tickets ↔ technicians
SELECT k.ticket_id, k.issue, t.name AS technician
FROM tickets k
JOIN technicians t ON k.technician_id = t.technician_id;

-- LEFT JOIN: clients ↔ tickets
SELECT c.client_id, c.name, k.ticket_id
FROM clients c
LEFT JOIN tickets k ON c.client_id = k.client_id;

-- SELF JOIN: tickets with same issue types
SELECT k1.ticket_id AS ticket1, k2.ticket_id AS ticket2, k1.issue
FROM tickets k1
JOIN tickets k2 ON k1.issue = k2.issue AND k1.ticket_id < k2.ticket_id;
