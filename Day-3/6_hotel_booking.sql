SELECT g.guest_id, g.name, SUM(p.amount) AS total_paid
FROM guests g
JOIN bookings b ON g.guest_id = b.guest_id
JOIN payments p ON b.booking_id = p.booking_id
GROUP BY g.guest_id, g.name;
SELECT r.room_id, COUNT(b.booking_id) AS booking_count
FROM rooms r
JOIN bookings b ON r.room_id = b.room_id
GROUP BY r.room_id
HAVING COUNT(b.booking_id) > 5;
SELECT r.room_type, AVG(DATEDIFF(b.checkout_date, b.checkin_date)) AS avg_stay
FROM rooms r
JOIN bookings b ON r.room_id = b.room_id
GROUP BY r.room_type;
SELECT g.name, r.room_number, b.checkin_date, b.checkout_date
FROM guests g
INNER JOIN bookings b ON g.guest_id = b.guest_id
INNER JOIN rooms r ON b.room_id = r.room_id;
SELECT r.room_id, b.booking_id
FROM rooms r
LEFT JOIN bookings b ON r.room_id = b.room_id
UNION
SELECT r.room_id, b.booking_id
FROM rooms r
RIGHT JOIN bookings b ON r.room_id = b.room_id;
SELECT g1.name AS guest_name, r.room_number
FROM bookings b1
JOIN bookings b2 ON b1.guest_id = b2.guest_id AND b1.room_id = b2.room_id AND b1.booking_id != b2.booking_id
JOIN guests g1 ON b1.guest_id = g1.guest_id
JOIN rooms r ON b1.room_id = r.room_id
GROUP BY g1.name, r.room_number;
