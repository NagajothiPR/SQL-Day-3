-- Count of tickets per technician
SELECT t.technician_id, t.name, COUNT(ticket_id) AS total_tickets
FROM technicians t
JOIN tickets tk ON t.technician_id = tk.technician_id
GROUP BY t.technician_id, t.name;

-- Avg resolution time
SELECT AVG(DATEDIFF(tk.resolved_date, tk.created_date)) AS avg_resolution_days
FROM tickets tk
WHERE tk.resolved_date IS NOT NULL;

-- Techs handling more than 10 tickets
SELECT t.technician_id, t.name, COUNT(tk.ticket_id) AS ticket_count
FROM technicians t
JOIN tickets tk ON t.technician_id = tk.technician_id
GROUP BY t.technician_id, t.name
HAVING COUNT(tk.ticket_id) > 10;

-- INNER JOIN tickets ↔ technicians
SELECT tk.ticket_id, t.name AS technician_name, tk.issue_type
FROM tickets tk
JOIN technicians t ON tk.technician_id = t.technician_id;

-- LEFT JOIN: clients ↔ tickets
SELECT c.name AS client_name, tk.issue_type
FROM clients c
LEFT JOIN tickets tk ON c.client_id = tk.client_id;

-- SELF JOIN tickets with same issue types
SELECT t1.ticket_id AS ticket1, t2.ticket_id AS ticket2, t1.issue_type
FROM tickets t1
JOIN tickets t2 ON t1.issue_type = t2.issue_type AND t1.ticket_id <> t2.ticket_id;
