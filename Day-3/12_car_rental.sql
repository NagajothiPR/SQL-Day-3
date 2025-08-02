-- Total rentals per vehicle
SELECT v.vehicle_id, v.model, COUNT(r.rental_id) AS total_rentals
FROM vehicles v
JOIN rentals r ON v.vehicle_id = r.vehicle_id
GROUP BY v.vehicle_id, v.model;

-- Vehicles rented more than 10 times
SELECT v.vehicle_id, v.model, COUNT(r.rental_id) AS rental_count
FROM vehicles v
JOIN rentals r ON v.vehicle_id = r.vehicle_id
GROUP BY v.vehicle_id, v.model
HAVING COUNT(r.rental_id) > 10;

-- Average rental cost per car type
SELECT v.car_type, AVG(p.amount) AS avg_rental_cost
FROM vehicles v
JOIN rentals r ON v.vehicle_id = r.vehicle_id
JOIN payments p ON r.rental_id = p.rental_id
GROUP BY v.car_type;

-- INNER JOIN rentals ↔ vehicles
SELECT r.rental_id, v.model, r.start_date, r.end_date
FROM rentals r
INNER JOIN vehicles v ON r.vehicle_id = v.vehicle_id;

-- LEFT JOIN: vehicles ↔ payments
SELECT v.vehicle_id, v.model, p.amount
FROM vehicles v
LEFT JOIN rentals r ON v.vehicle_id = r.vehicle_id
LEFT JOIN payments p ON r.rental_id = p.rental_id;

-- SELF JOIN: cars of the same model and type
SELECT v1.model AS car1, v2.model AS car2, v1.car_type
FROM vehicles v1
JOIN vehicles v2 ON v1.model = v2.model AND v1.car_type = v2.car_type AND v1.vehicle_id <> v2.vehicle_id;
