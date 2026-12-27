
CREATE DATABASE HospitalBedControlDB;
GO

USE HospitalBedControlDB;
GO

-- 1. Create Wards Table
CREATE TABLE wards
(
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(100),
    capacity INT
);
GO

-- 2. Create Admissions Table
CREATE TABLE admissions
(
    admission_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    ward_id INT,
    admission_date DATETIME2 DEFAULT SYSDATETIME(),

    FOREIGN KEY (ward_id)
    REFERENCES wards(ward_id)
);
GO

-- 3. Create Admission Audit Table
CREATE TABLE admission_audit
(
    audit_id INT IDENTITY(1,1) PRIMARY KEY,
    admission_id INT,
    patient_name VARCHAR(100),
    ward_id INT,
    operation_type VARCHAR(20),
    changed_by VARCHAR(100),
    changed_at DATETIME2 DEFAULT SYSDATETIME()
);
GO

-- 4. Insert Sample Wards
INSERT INTO wards VALUES
(1, 'General Ward', 3),
(2, 'ICU', 2),
(3, 'Emergency Ward', 4);
GO

-- 5. Capacity Control Trigger
CREATE TRIGGER trg_CheckWardCapacity
ON admissions
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS
    (
        SELECT i.ward_id
        FROM inserted i
        GROUP BY i.ward_id
        HAVING
        (
            SELECT COUNT(*)
            FROM admissions a
            WHERE a.ward_id = i.ward_id
        )
        +
        COUNT(*) > (
            SELECT w.capacity
            FROM wards w
            WHERE w.ward_id = i.ward_id
        )
    )
    BEGIN
        THROW 50003,
        'Admission rejected: Ward capacity has been reached.',
        1;
    END;

    INSERT INTO admissions
    (
        admission_id,
        patient_name,
        ward_id,
        admission_date
    )
    SELECT
        admission_id,
        patient_name,
        ward_id,
        admission_date
    FROM inserted;
END;
GO

-- 6. AFTER INSERT, UPDATE, DELETE Audit Trigger
CREATE TRIGGER trg_AdmissionAudit
ON admissions
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- INSERT Audit
    INSERT INTO admission_audit
    (
        admission_id,
        patient_name,
        ward_id,
        operation_type,
        changed_by
    )
    SELECT
        i.admission_id,
        i.patient_name,
        i.ward_id,
        'INSERT',
        ORIGINAL_LOGIN()
    FROM inserted i
    LEFT JOIN deleted d
        ON i.admission_id = d.admission_id
    WHERE d.admission_id IS NULL;

    -- UPDATE Audit
    INSERT INTO admission_audit
    (
        admission_id,
        patient_name,
        ward_id,
        operation_type,
        changed_by
    )
    SELECT
        i.admission_id,
        i.patient_name,
        i.ward_id,
        'UPDATE',
        ORIGINAL_LOGIN()
    FROM inserted i
    INNER JOIN deleted d
        ON i.admission_id = d.admission_id;

    -- DELETE Audit
    INSERT INTO admission_audit
    (
        admission_id,
        patient_name,
        ward_id,
        operation_type,
        changed_by
    )
    SELECT
        d.admission_id,
        d.patient_name,
        d.ward_id,
        'DELETE',
        ORIGINAL_LOGIN()
    FROM deleted d
    LEFT JOIN inserted i
        ON d.admission_id = i.admission_id
    WHERE i.admission_id IS NULL;
END;
GO
