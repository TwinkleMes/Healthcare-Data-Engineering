CREATE DATABASE IF NOT EXISTS healthcare_dw;
USE healthcare_dw;

-- ETL Run-Control Table
CREATE TABLE IF NOT EXISTS etl_run_control (
    run_id INT AUTO_INCREMENT PRIMARY KEY,
    pipeline_name VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    load_type ENUM('FULL', 'INCREMENTAL') NOT NULL,
    status ENUM('RUNNING', 'SUCCESS', 'FAILED') NOT NULL,
    records_extracted INT DEFAULT 0,
    records_transformed INT DEFAULT 0,
    records_loaded INT DEFAULT 0,
    records_rejected INT DEFAULT 0,
    watermark_column VARCHAR(64) NULL,
    last_watermark_value DATETIME NULL,
    started_at DATETIME NOT NULL,
    ended_at DATETIME NULL,
    error_message TEXT NULL
);

-- Master / Dimension Tables
CREATE TABLE IF NOT EXISTS department_master (
    department_id VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100),
    department_type VARCHAR(50),
    active_flag TINYINT
);

CREATE TABLE IF NOT EXISTS patient_master (
    patient_id VARCHAR(20) PRIMARY KEY,
    name_token VARCHAR(100),
    dob DATE,
    gender_code VARCHAR(10),
    phone_token VARCHAR(50),
    city VARCHAR(100),
    registration_date DATE,
    updated_at DATETIME
);

-- Transactional Tables
CREATE TABLE IF NOT EXISTS appointments (
    appointment_id VARCHAR(20) PRIMARY KEY,
    patient_id VARCHAR(20),
    department_id VARCHAR(10),
    doctor_id VARCHAR(20),
    appointment_datetime DATETIME,
    status VARCHAR(30),
    source_system VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS visits (
    visit_id VARCHAR(20) PRIMARY KEY,
    appointment_id VARCHAR(20),
    patient_id VARCHAR(20),
    department_id VARCHAR(10),
    checkin_time DATETIME,
    consultation_start DATETIME,
    consultation_end DATETIME,
    visit_status VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS admissions_discharge (
    admission_id VARCHAR(20) PRIMARY KEY,
    patient_id VARCHAR(20),
    visit_id VARCHAR(20),
    ward_id VARCHAR(10),
    admitted_at DATETIME,
    discharged_at DATETIME,
    discharge_status VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS lab_orders (
    lab_order_id VARCHAR(20) PRIMARY KEY,
    visit_id VARCHAR(20),
    test_code VARCHAR(30),
    ordered_at DATETIME,
    sample_collected_at DATETIME,
    result_ready_at DATETIME,
    lab_status VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS prescriptions (
    prescription_id VARCHAR(20) PRIMARY KEY,
    visit_id VARCHAR(20),
    medicine_code VARCHAR(30),
    prescribed_quantity INT,
    prescribed_at DATETIME,
    prescription_status VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS pharmacy_dispensing (
    dispense_id VARCHAR(20) PRIMARY KEY,
    prescription_id VARCHAR(20),
    medicine_code VARCHAR(30),
    dispensed_quantity INT,
    dispensed_at DATETIME,
    dispense_status VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS bills (
    bill_id VARCHAR(20) PRIMARY KEY,
    visit_id VARCHAR(20),
    bill_date DATE,
    consultation_charge DECIMAL(12,2),
    lab_charge DECIMAL(12,2),
    pharmacy_charge DECIMAL(12,2),
    discount DECIMAL(12,2),
    net_amount DECIMAL(12,2),
    bill_status VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS payments (
    payment_id VARCHAR(20) PRIMARY KEY,
    bill_id VARCHAR(20),
    payment_datetime DATETIME,
    amount DECIMAL(12,2),
    payment_mode VARCHAR(30),
    payment_status VARCHAR(30),
    transaction_reference VARCHAR(50)
);
