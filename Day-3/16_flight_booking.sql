-- Total bookings per airline
SELECT a.airline_id, a.name, COUNT(b.booking_id) AS total_bookings
FROM airlines a
JOIN flights f ON a.airline_id = f.airline_id
JOIN bookings b ON f.flight_id = b.flight_id
GROUP BY a.airline_id, a.name;

-- Most frequent flyers (COUNT)
SELECT p.passenger_id, p.name, COUNT(b.booking_id) AS total_flights
FROM passengers p
JOIN bookings b ON p.passenger_id = b.passenger_id
GROUP BY p.passenger_id, p.name
ORDER BY total_flights DESC;

-- Flights with avg occupancy > 80%
SELECT f.flight_id, AVG(b.occupancy_percent) AS avg_occupancy
FROM flights f
JOIN bookings b ON f.flight_id = b.flight_id
GROUP BY f.flight_id
HAVING AVG(b.occupancy_percent) > 80;

-- INNER JOIN bookings ↔ flights ↔ passengers
SELECT b.booking_id, f.flight_number, p.name AS passenger_name
FROM bookings b
JOIN flights f ON b.flight_id = f.flight_id
JOIN passengers p ON b.passenger_id = p.passenger_id;

-- RIGHT JOIN: airlines ↔ flights
