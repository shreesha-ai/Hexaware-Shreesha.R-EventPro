
USE HospitalBedControlDB;
GO

-- 1. Test Single-Row Admission
INSERT INTO admissions
(admission_id, patient_name, ward_id)
VALUES
(101, 'Rahul', 1);
GO

-- 2. Verify Admission
SELECT * FROM admissions;
GO

-- 3. Test Multi-Row Admission
INSERT INTO admissions
(admission_id, patient_name, ward_id)
VALUES
(102, 'Priya', 1),
(103, 'Kumar', 2);
GO

-- 4. Verify Multi-Row Admission
SELECT * FROM admissions;
GO

-- 5. Test Admission Beyond Capacity
BEGIN TRY

    INSERT INTO admissions
    (admission_id, patient_name, ward_id)
    VALUES
    (104, 'Sneha', 1),
    (105, 'Arun', 1),
    (106, 'Meena', 1);

END TRY
BEGIN CATCH

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
GO

-- 6. Verify Admissions After Rejection
SELECT * FROM admissions;
GO

-- 7. Test Admission Update
UPDATE admissions
SET patient_name = 'Rahul Kumar'
WHERE admission_id = 101;
GO

-- 8. Test Admission Delete
DELETE FROM admissions
WHERE admission_id = 103;
GO

-- 9. Verify Admission Audit
SELECT *
FROM admission_audit
ORDER BY audit_id;
GO

-- 10. Check Ward Occupancy
SELECT
    w.ward_id,
    w.ward_name,
    w.capacity,
    COUNT(a.admission_id) AS occupied_beds,
    w.capacity - COUNT(a.admission_id) AS available_beds
FROM wards w
LEFT JOIN admissions a
    ON w.ward_id = a.ward_id
GROUP BY
    w.ward_id,
    w.ward_name,
    w.capacity;
GO
