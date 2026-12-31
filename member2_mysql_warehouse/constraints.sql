
USE healthcare_db;

-- Appointment relationships
ALTER TABLE appointments
ADD CONSTRAINT fk_appointment_patient
FOREIGN KEY (patient_id)
REFERENCES patient_master(patient_id);

ALTER TABLE appointments
ADD CONSTRAINT fk_appointment_department
FOREIGN KEY (department_id)
REFERENCES department_master(department_id);

-- Visit relationships
ALTER TABLE visits
ADD CONSTRAINT fk_visit_appointment
FOREIGN KEY (appointment_id)
REFERENCES appointments(appointment_id);

ALTER TABLE visits
ADD CONSTRAINT fk_visit_patient
FOREIGN KEY (patient_id)
REFERENCES patient_master(patient_id);

ALTER TABLE visits
ADD CONSTRAINT fk_visit_department
FOREIGN KEY (department_id)
REFERENCES department_master(department_id);

-- Lab orders
ALTER TABLE lab_orders
ADD CONSTRAINT fk_lab_visit
FOREIGN KEY (visit_id)
REFERENCES visits(visit_id);

-- Prescriptions
ALTER TABLE prescriptions
ADD CONSTRAINT fk_prescription_visit
FOREIGN KEY (visit_id)
REFERENCES visits(visit_id);

-- Pharmacy dispensing
ALTER TABLE pharmacy_dispensing
ADD CONSTRAINT fk_dispensing_prescription
FOREIGN KEY (prescription_id)
REFERENCES prescriptions(prescription_id);

-- Bills
ALTER TABLE bills
ADD CONSTRAINT fk_bill_visit
FOREIGN KEY (visit_id)
REFERENCES visits(visit_id);

-- Payments
ALTER TABLE payments
ADD CONSTRAINT fk_payment_bill
FOREIGN KEY (bill_id)
REFERENCES bills(bill_id);

-- Admissions and discharge
ALTER TABLE admissions_discharge
ADD CONSTRAINT fk_admission_patient
FOREIGN KEY (patient_id)
REFERENCES patient_master(patient_id);

ALTER TABLE admissions_discharge
ADD CONSTRAINT fk_admission_visit
FOREIGN KEY (visit_id)
REFERENCES visits(visit_id);
