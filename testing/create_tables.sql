-- CarePoint warehouse, MySQL 8.0.16+
-- WARNING: re-running this script drops and recreates the 11 tables (and their data).
CREATE DATABASE IF NOT EXISTS carepoint_db CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE carepoint_db;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS payments, bills, pharmacy_dispensing, prescriptions, lab_orders,
  admissions_discharge, visits, appointments, patient_xref, patient_master, department_master;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE department_master (
  department_id    VARCHAR(10)  NOT NULL,
  department_name  VARCHAR(100) NOT NULL,
  department_type  VARCHAR(30)  NOT NULL,
  active_flag      TINYINT      NOT NULL,
  dq_flags         VARCHAR(255) NULL,
  PRIMARY KEY (department_id),
  CONSTRAINT chk_dept_active CHECK (active_flag IN (0,1))
) ENGINE=InnoDB;

CREATE TABLE patient_master (
  patient_id         VARCHAR(10)  NOT NULL,
  name_token         VARCHAR(30)  NOT NULL,
  dob                DATE         NOT NULL,
  gender_code        CHAR(1)      NOT NULL,
  phone_token        VARCHAR(30)  NOT NULL,
  city               VARCHAR(50)  NOT NULL,
  registration_date  DATE         NOT NULL,
  updated_at         DATETIME     NOT NULL,
  dq_flags           VARCHAR(255) NULL,
  PRIMARY KEY (patient_id),
  KEY idx_patient_updated (updated_at),
  KEY idx_patient_match (dob, name_token)
) ENGINE=InnoDB;

CREATE TABLE patient_xref (
  canonical_patient_key  INT UNSIGNED NOT NULL,
  source_patient_id      VARCHAR(10)  NOT NULL,
  match_rule             VARCHAR(50)  NOT NULL,
  PRIMARY KEY (source_patient_id),
  KEY idx_xref_key (canonical_patient_key),
  CONSTRAINT fk_xref_patient FOREIGN KEY (source_patient_id) REFERENCES patient_master (patient_id)
) ENGINE=InnoDB;

CREATE TABLE appointments (
  appointment_id        VARCHAR(10)  NOT NULL,
  patient_id            VARCHAR(10)  NOT NULL,
  department_id         VARCHAR(10)  NOT NULL,
  doctor_id             VARCHAR(10)  NOT NULL,
  appointment_datetime  DATETIME     NOT NULL,
  status                VARCHAR(20)  NOT NULL,
  source_system         VARCHAR(20)  NOT NULL,
  dq_flags              VARCHAR(255) NULL,
  PRIMARY KEY (appointment_id),
  KEY idx_appt_date_dept_status (appointment_datetime, department_id, status),
  KEY idx_appt_dept (department_id),
  KEY idx_appt_patient (patient_id),
  KEY idx_appt_doctor (doctor_id),
  CONSTRAINT fk_appt_patient FOREIGN KEY (patient_id) REFERENCES patient_master (patient_id),
  CONSTRAINT fk_appt_dept FOREIGN KEY (department_id) REFERENCES department_master (department_id)
) ENGINE=InnoDB;

CREATE TABLE visits (
  visit_id            VARCHAR(10)  NOT NULL,
  appointment_id      VARCHAR(10)  NULL,
  patient_id          VARCHAR(10)  NOT NULL,
  department_id       VARCHAR(10)  NOT NULL,
  checkin_time        DATETIME     NOT NULL,
  consultation_start  DATETIME     NULL,
  consultation_end    DATETIME     NULL,
  visit_status        VARCHAR(20)  NOT NULL,
  dq_flags            VARCHAR(255) NULL,
  PRIMARY KEY (visit_id),
  KEY idx_visit_appt (appointment_id),
  KEY idx_visit_patient (patient_id, checkin_time),
  KEY idx_visit_dept_checkin (department_id, checkin_time),
  CONSTRAINT fk_visit_appt FOREIGN KEY (appointment_id) REFERENCES appointments (appointment_id),
  CONSTRAINT fk_visit_patient FOREIGN KEY (patient_id) REFERENCES patient_master (patient_id),
  CONSTRAINT fk_visit_dept FOREIGN KEY (department_id) REFERENCES department_master (department_id),
  CONSTRAINT chk_visit_order CHECK (consultation_end >= consultation_start)
) ENGINE=InnoDB;

CREATE TABLE lab_orders (
  lab_order_id         VARCHAR(10)  NOT NULL,
  visit_id             VARCHAR(10)  NOT NULL,
  test_code            VARCHAR(20)  NOT NULL,
  ordered_at           DATETIME     NOT NULL,
  sample_collected_at  DATETIME     NULL,
  result_ready_at      DATETIME     NULL,
  lab_status           VARCHAR(20)  NOT NULL,
  dq_flags             VARCHAR(255) NULL,
  PRIMARY KEY (lab_order_id),
  KEY idx_lab_visit (visit_id),
  KEY idx_lab_test (test_code, ordered_at),
  KEY idx_lab_status (lab_status, ordered_at),
  CONSTRAINT fk_lab_visit FOREIGN KEY (visit_id) REFERENCES visits (visit_id),
  CONSTRAINT chk_lab_order CHECK (result_ready_at >= ordered_at)
) ENGINE=InnoDB;

CREATE TABLE prescriptions (
  prescription_id      VARCHAR(10)  NOT NULL,
  visit_id             VARCHAR(10)  NOT NULL,
  medicine_code        VARCHAR(20)  NOT NULL,
  prescribed_quantity  INT          NOT NULL,
  prescribed_at        DATETIME     NOT NULL,
  prescription_status  VARCHAR(20)  NOT NULL,
  dq_flags             VARCHAR(255) NULL,
  PRIMARY KEY (prescription_id),
  KEY idx_rx_visit (visit_id),
  KEY idx_rx_medicine (medicine_code),
  CONSTRAINT fk_rx_visit FOREIGN KEY (visit_id) REFERENCES visits (visit_id),
  CONSTRAINT chk_rx_qty CHECK (prescribed_quantity > 0)
) ENGINE=InnoDB;

CREATE TABLE pharmacy_dispensing (
  dispense_id         VARCHAR(10)  NOT NULL,
  prescription_id     VARCHAR(10)  NOT NULL,
  medicine_code       VARCHAR(20)  NOT NULL,
  dispensed_quantity  INT          NOT NULL,
  dispensed_at        DATETIME     NOT NULL,
  dispense_status     VARCHAR(20)  NOT NULL,
  dq_flags            VARCHAR(255) NULL,
  PRIMARY KEY (dispense_id),
  KEY idx_disp_rx (prescription_id, dispense_status),
  CONSTRAINT fk_disp_rx FOREIGN KEY (prescription_id) REFERENCES prescriptions (prescription_id),
  CONSTRAINT chk_disp_qty CHECK (dispensed_quantity >= 0)
) ENGINE=InnoDB;

CREATE TABLE bills (
  bill_id              VARCHAR(10)   NOT NULL,
  visit_id             VARCHAR(10)   NOT NULL,
  bill_date            DATE          NOT NULL,
  consultation_charge  DECIMAL(12,2) NOT NULL,
  lab_charge           DECIMAL(12,2) NOT NULL,
  pharmacy_charge      DECIMAL(12,2) NOT NULL,
  discount             DECIMAL(12,2) NOT NULL,
  net_amount           DECIMAL(12,2) NOT NULL,
  bill_status          VARCHAR(20)   NOT NULL,
  dq_flags             VARCHAR(255)  NULL,
  PRIMARY KEY (bill_id),
  KEY idx_bill_visit (visit_id),
  KEY idx_bill_date (bill_date, bill_status),
  CONSTRAINT fk_bill_visit FOREIGN KEY (visit_id) REFERENCES visits (visit_id),
  CONSTRAINT chk_bill_net CHECK (net_amount >= 0)
) ENGINE=InnoDB;

CREATE TABLE payments (
  payment_id             VARCHAR(12)   NOT NULL,
  bill_id                VARCHAR(10)   NOT NULL,
  payment_datetime       DATETIME      NOT NULL,
  amount                 DECIMAL(12,2) NOT NULL,
  payment_mode           VARCHAR(20)   NOT NULL,
  payment_status         VARCHAR(20)   NOT NULL,
  transaction_reference  VARCHAR(30)   NOT NULL,
  dq_flags               VARCHAR(255)  NULL,
  PRIMARY KEY (payment_id),
  UNIQUE KEY uq_payment_txn (transaction_reference),
  KEY idx_pay_bill (bill_id, payment_status),
  KEY idx_pay_date (payment_datetime),
  CONSTRAINT fk_pay_bill FOREIGN KEY (bill_id) REFERENCES bills (bill_id),
  CONSTRAINT chk_pay_amount CHECK (amount > 0)
) ENGINE=InnoDB;

CREATE TABLE admissions_discharge (
  admission_id      VARCHAR(10)  NOT NULL,
  patient_id        VARCHAR(10)  NOT NULL,
  visit_id          VARCHAR(10)  NOT NULL,
  ward_id           VARCHAR(10)  NOT NULL,
  admitted_at       DATETIME     NOT NULL,
  discharged_at     DATETIME     NULL,
  discharge_status  VARCHAR(20)  NOT NULL,
  dq_flags          VARCHAR(255) NULL,
  PRIMARY KEY (admission_id),
  KEY idx_adm_patient (patient_id),
  KEY idx_adm_visit (visit_id),
  KEY idx_adm_dates (admitted_at, discharged_at),
  CONSTRAINT fk_adm_patient FOREIGN KEY (patient_id) REFERENCES patient_master (patient_id),
  CONSTRAINT fk_adm_visit FOREIGN KEY (visit_id) REFERENCES visits (visit_id),
  CONSTRAINT chk_adm_order CHECK (discharged_at >= admitted_at)
) ENGINE=InnoDB;
