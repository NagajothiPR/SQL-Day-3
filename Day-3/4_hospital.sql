CREATE DATABASE hospital_db;
USE hospital_db;

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    birth_date DATE
);

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    specialty VARCHAR(100)
);

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY,
    appointment_id INT,
    treatment_cost DECIMAL(10,2),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
SELECT doctor_id, COUNT(DISTINCT patient_id) AS total_patients
FROM appointments
GROUP BY doctor_id;
SELECT a.doctor_id, AVG(t.treatment_cost) AS avg_cost
FROM appointments a
JOIN treatments t ON a.appointment_id = t.appointment_id
GROUP BY a.doctor_id;
SELECT doctor_id, COUNT(DISTINCT patient_id) AS patient_count
FROM appointments
GROUP BY doctor_id
HAVING COUNT(DISTINCT patient_id) > 10;
SELECT a.appointment_id, a.appointment_date, d.name AS doctor_name, d.specialty
FROM appointments a
INNER JOIN doctors d ON a.doctor_id = d.doctor_id;
SELECT d.doctor_id, d.name, a.appointment_id
FROM appointments a
RIGHT JOIN doctors d ON a.doctor_id = d.doctor_id;
SELECT 
    p1.patient_id AS patient1_id,
    p1.name AS patient1_name,
    p2.patient_id AS patient2_id,
    p2.name AS patient2_name,
    p1.birth_date
FROM patients p1
JOIN patients p2 
    ON p1.birth_date = p2.birth_date 
    AND p1.patient_id < p2.patient_id;
