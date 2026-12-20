
CREATE DATABASE IF NOT EXISTS HospitalRecordsDB;
USE HospitalRecordsDB;

CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    patient_address VARCHAR(200) NOT NULL
);

CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
        REFERENCES department(department_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE visit (
    visit_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(200) NOT NULL,
    prescription VARCHAR(300),
    clinical_notes TEXT,
    status VARCHAR(20) NOT NULL DEFAULT 'Open',

    CHECK (visit_date <= CURRENT_DATE),
    CHECK (status IN ('Open', 'Closed', 'Cancelled')),

    FOREIGN KEY (patient_id)
        REFERENCES patient(patient_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    FOREIGN KEY (doctor_id)
        REFERENCES doctor(doctor_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10,2) NOT NULL DEFAULT 0,

    CHECK (bill_amount >= 0),

    FOREIGN KEY (visit_id)
        REFERENCES visit(visit_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

SHOW TABLES;
