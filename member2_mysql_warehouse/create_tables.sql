
CREATE DATABASE IF NOT EXISTS healthcare_db;
USE healthcare_db;

-- 1. Patient Master
CREATE TABLE IF NOT EXISTS patient_master (
    patient_id VARCHAR(20) PRIMARY KEY,
    name_token VARCHAR(100),
    dob DATE,
    gender_code VARCHAR(20),
    phone_token VARCHAR(30),
    city VARCHAR(50),
    registration_date DATE,
    updated_at DATETIME
) ENGINE=InnoDB;

-- 2. Department Master
CREATE TABLE IF NOT EXISTS department_master (
    department_id VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100),
    department_type VARCHAR(50),
    active_flag TINYINT
) ENGINE=InnoDB;

-- 3. Appointments
CREATE TABLE IF NOT EXISTS appointments (
    appointment_id VARCHAR(20) PRIMARY KEY,
    patient_id VARCHAR(20),
    department_id VARCHAR(10),
    doctor_id VARCHAR(20),
    appointment_datetime DATETIME,
    status VARCHAR(30),
    source_system VARCHAR(30)
) ENGINE=InnoDB;

-- 4. Visits
CREATE TABLE IF NOT EXISTS visits (
    visit_id VARCHAR(20) PRIMARY KEY,
    appointment_id VARCHAR(20),
    patient_id VARCHAR(20),
    department_id VARCHAR(10),
    checkin_time DATETIME,
    consultation_start DATETIME,
    consultation_end DATETIME,
    visit_status VARCHAR(30)
) ENGINE=InnoDB;

-- 5. Lab Orders
CREATE TABLE IF NOT EXISTS lab_orders (
    lab_order_id VARCHAR(20) PRIMARY KEY,
    visit_id VARCHAR(20),
    test_code VARCHAR(30),
    ordered_at DATETIME,
    sample_collected_at DATETIME,
    result_ready_at DATETIME,
    lab_status VARCHAR(30)
) ENGINE=InnoDB;

-- 6. Prescriptions
CREATE TABLE IF NOT EXISTS prescriptions (
    prescription_id VARCHAR(20) PRIMARY KEY,
    visit_id VARCHAR(20),
    medicine_code VARCHAR(30),
    prescribed_quantity INT,
    prescribed_at DATETIME,
    prescription_status VARCHAR(30)
) ENGINE=InnoDB;

-- 7. Pharmacy Dispensing
CREATE TABLE IF NOT EXISTS pharmacy_dispensing (
    dispense_id VARCHAR(20) PRIMARY KEY,
    prescription_id VARCHAR(20),
    medicine_code VARCHAR(30),
    dispensed_quantity INT,
    dispensed_at DATETIME,
    dispense_status VARCHAR(30)
) ENGINE=InnoDB;

-- 8. Bills
CREATE TABLE IF NOT EXISTS bills (
    bill_id VARCHAR(20) PRIMARY KEY,
    visit_id VARCHAR(20),
    bill_date DATE,
    consultation_charge DECIMAL(10,2),
    lab_charge DECIMAL(10,2),
    pharmacy_charge DECIMAL(10,2),
    discount DECIMAL(10,2),
    net_amount DECIMAL(10,2),
    bill_status VARCHAR(30)
) ENGINE=InnoDB;

-- 9. Payments
CREATE TABLE IF NOT EXISTS payments (
    payment_id VARCHAR(20) PRIMARY KEY,
    bill_id VARCHAR(20),
    payment_datetime DATETIME,
    amount DECIMAL(10,2),
    payment_mode VARCHAR(30),
    payment_status VARCHAR(30),
    transaction_reference VARCHAR(50)
) ENGINE=InnoDB;

-- 10. Admissions and Discharge
CREATE TABLE IF NOT EXISTS admissions_discharge (
    admission_id VARCHAR(20) PRIMARY KEY,
    patient_id VARCHAR(20),
    visit_id VARCHAR(20),
    ward_id VARCHAR(20),
    admitted_at DATETIME,
    discharged_at DATETIME,
    discharge_status VARCHAR(30)
) ENGINE=InnoDB;
