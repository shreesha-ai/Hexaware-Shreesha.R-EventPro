
USE HospitalRecordsDB;

-- 1. Add insurance_id column

ALTER TABLE patient
ADD insurance_id VARCHAR(30);

DESCRIBE patient;


-- 2. Rename billing table

RENAME TABLE billing TO hospital_billing;

SHOW TABLES;


-- 3. Drop the status CHECK constraint

ALTER TABLE visit
DROP CHECK visit_chk_2;

SHOW CREATE TABLE visit;
