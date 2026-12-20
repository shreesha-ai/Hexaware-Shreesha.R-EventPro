
USE HospitalRecordsDB;

INSERT INTO patient
(patient_name, patient_address, insurance_id)
VALUES
('Arun', 'Chennai', 'INS001'),
('Priya', 'Coimbatore', 'INS002'),
('Kumar', 'Pollachi', 'INS003'),
('Divya', 'Madurai', 'INS004'),
('Ravi', 'Salem', 'INS005'),
('Meena', 'Trichy', 'INS006');

INSERT INTO department (department_name)
VALUES
('Cardiology'),
('Neurology'),
('Orthopedics');

INSERT INTO doctor (doctor_name, department_id)
VALUES
('Dr. Kumar', 1),
('Dr. Priya', 2),
('Dr. Arun', 3),
('Dr. Meena', 1);

INSERT INTO visit
(patient_id, doctor_id, visit_date, diagnosis, prescription, clinical_notes)
VALUES
(1, 1, '2026-12-01', 'Heart Pain', 'Medicine A', 'Regular checkup'),
(2, 2, '2026-12-05', 'Headache', 'Medicine B', 'Patient stable'),
(3, 3, '2026-11-10', 'Knee Pain', 'Medicine C', 'Physical therapy'),
(4, 4, '2026-12-10', 'Blood Pressure', 'Medicine D', 'Follow-up required'),
(5, 1, '2026-10-15', 'Chest Pain', 'Medicine E', 'ECG recommended');

INSERT INTO hospital_billing (visit_id, bill_amount)
VALUES
(1, 1500),
(2, 1000),
(3, 2000),
(4, 1800),
(5, 2500);

-- View patient records
SELECT * FROM patient;

-- Update patient address
SELECT * FROM patient
WHERE patient_id = 1;

UPDATE patient
SET patient_address = 'Chennai - Anna Nagar'
WHERE patient_id = 1;

SELECT * FROM patient
WHERE patient_id = 1;

-- Delete patient without a visit
SELECT * FROM patient
WHERE patient_id = 6;

DELETE FROM patient
WHERE patient_id = 6;

SELECT * FROM patient
WHERE patient_id = 6;

-- Patients who visited in December 2026
SELECT
    p.patient_id,
    p.patient_name,
    v.visit_date,
    v.diagnosis
FROM patient p
JOIN visit v
ON p.patient_id = v.patient_id
WHERE v.visit_date >= '2026-12-01'
AND v.visit_date < '2027-01-01';

-- Doctors belonging to Cardiology department
SELECT
    d.doctor_id,
    d.doctor_name,
    dep.department_name
FROM doctor d
JOIN department dep
ON d.department_id = dep.department_id
WHERE dep.department_name LIKE 'Cardio%';
