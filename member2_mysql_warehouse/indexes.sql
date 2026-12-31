
USE healthcare_db;

-- Patient indexes
CREATE INDEX idx_patient_city
ON patient_master(city);

-- Appointment indexes
CREATE INDEX idx_appointment_patient
ON appointments(patient_id);

CREATE INDEX idx_appointment_department
ON appointments(department_id);

-- Visit indexes
CREATE INDEX idx_visit_patient
ON visits(patient_id);

CREATE INDEX idx_visit_department
ON visits(department_id);

-- Lab order index
CREATE INDEX idx_lab_visit
ON lab_orders(visit_id);

-- Prescription index
CREATE INDEX idx_prescription_visit
ON prescriptions(visit_id);

-- Pharmacy index
CREATE INDEX idx_dispensing_prescription
ON pharmacy_dispensing(prescription_id);

-- Bill index
CREATE INDEX idx_bill_visit
ON bills(visit_id);

-- Payment index
CREATE INDEX idx_payment_bill
ON payments(bill_id);

-- Admission index
CREATE INDEX idx_admission_patient
ON admissions_discharge(patient_id);
