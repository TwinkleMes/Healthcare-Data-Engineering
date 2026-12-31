
USE healthcare_db;

-- =====================================
-- 1. PATIENT MASTER (5 RECORDS)
-- =====================================

INSERT INTO patient_master
(patient_id, name_token, dob, gender_code, phone_token, city, registration_date, updated_at)
VALUES
('P001','PATIENT_A','1988-04-12','F','PH001','Chennai','2023-01-10','2024-01-05 10:00:00'),
('P002','PATIENT_B','1975-09-23','M','PH002','Coimbatore','2023-02-14','2024-01-06 11:30:00'),
('P003','PATIENT_C','1996-12-02','F','PH003','Madurai','2023-03-20','2024-01-07 09:15:00'),
('P004','PATIENT_D','1969-06-18','M','PH004','Chennai','2023-04-02','2024-01-08 14:20:00'),
('P005','PATIENT_E','2001-11-30','F','PH005','Salem','2023-05-11','2024-01-09 08:45:00');


-- =====================================
-- 2. DEPARTMENT MASTER (4 RECORDS)
-- =====================================

INSERT INTO department_master
(department_id, department_name, department_type, active_flag)
VALUES
('D001','General Medicine','Clinical',1),
('D002','Cardiology','Clinical',1),
('D003','Orthopaedics','Clinical',1),
('D004','Diagnostics','Support',1);


-- =====================================
-- 3. APPOINTMENTS (5 RECORDS)
-- =====================================

INSERT INTO appointments
(appointment_id, patient_id, department_id, doctor_id, appointment_datetime, status, source_system)
VALUES
('A001','P001','D001','DOC01','2024-02-01 09:00:00','Completed','HIS'),
('A002','P002','D002','DOC02','2024-02-01 10:30:00','Completed','HIS'),
('A003','P003','D004','DOC03','2024-02-02 11:00:00','Completed','PORTAL'),
('A004','P004','D003','DOC04','2024-02-03 14:00:00','Completed','HIS'),
('A005','P005','D001','DOC01','2024-02-04 08:30:00','Completed','PORTAL');


-- =====================================
-- 4. VISITS (5 RECORDS)
-- =====================================

INSERT INTO visits
(visit_id, appointment_id, patient_id, department_id, checkin_time, consultation_start, consultation_end, visit_status)
VALUES
('V001','A001','P001','D001','2024-02-01 08:50:00','2024-02-01 09:05:00','2024-02-01 09:25:00','Completed'),
('V002','A002','P002','D002','2024-02-01 10:20:00','2024-02-01 10:35:00','2024-02-01 11:00:00','Completed'),
('V003','A003','P003','D004','2024-02-02 10:50:00','2024-02-02 11:05:00','2024-02-02 11:20:00','Completed'),
('V004','A004','P004','D003','2024-02-03 13:50:00','2024-02-03 14:05:00','2024-02-03 14:40:00','Completed'),
('V005','A005','P005','D001','2024-02-04 08:20:00','2024-02-04 08:35:00','2024-02-04 08:55:00','Completed');


-- =====================================
-- 5. LAB ORDERS (4 RECORDS)
-- =====================================

INSERT INTO lab_orders
(lab_order_id, visit_id, test_code, ordered_at, sample_collected_at, result_ready_at, lab_status)
VALUES
('L001','V001','CBC','2024-02-01 09:20:00','2024-02-01 09:35:00','2024-02-01 11:00:00','Completed'),
('L002','V002','LIPID','2024-02-01 10:55:00','2024-02-01 11:10:00','2024-02-01 13:00:00','Completed'),
('L003','V003','FBS','2024-02-02 11:15:00','2024-02-02 11:25:00','2024-02-02 12:30:00','Completed'),
('L004','V004','XRAY','2024-02-03 14:30:00','2024-02-03 14:45:00','2024-02-03 15:30:00','Completed');


-- =====================================
-- 6. PRESCRIPTIONS (4 RECORDS)
-- =====================================

INSERT INTO prescriptions
(prescription_id, visit_id, medicine_code, prescribed_quantity, prescribed_at, prescription_status)
VALUES
('RX001','V001','MED001',10,'2024-02-01 09:25:00','Issued'),
('RX002','V002','MED002',14,'2024-02-01 11:00:00','Issued'),
('RX003','V004','MED003',5,'2024-02-03 14:40:00','Issued'),
('RX004','V005','MED001',7,'2024-02-04 08:55:00','Issued');


-- =====================================
-- 7. PHARMACY DISPENSING (3 RECORDS)
-- =====================================

INSERT INTO pharmacy_dispensing
(dispense_id, prescription_id, medicine_code, dispensed_quantity, dispensed_at, dispense_status)
VALUES
('DP001','RX001','MED001',10,'2024-02-01 09:40:00','Dispensed'),
('DP002','RX002','MED002',14,'2024-02-01 11:15:00','Dispensed'),
('DP003','RX003','MED003',5,'2024-02-03 14:55:00','Dispensed');


-- =====================================
-- 8. BILLS (5 RECORDS)
-- =====================================

INSERT INTO bills
(bill_id, visit_id, bill_date, consultation_charge, lab_charge, pharmacy_charge, discount, net_amount, bill_status)
VALUES
('B001','V001','2024-02-01',500.00,350.00,120.00,20.00,950.00,'Paid'),
('B002','V002','2024-02-01',600.00,450.00,180.00,30.00,1200.00,'Paid'),
('B003','V003','2024-02-02',400.00,200.00,0.00,0.00,600.00,'Paid'),
('B004','V004','2024-02-03',550.00,500.00,90.00,40.00,1100.00,'Paid'),
('B005','V005','2024-02-04',450.00,0.00,80.00,10.00,520.00,'Paid');


-- =====================================
-- 9. PAYMENTS (5 RECORDS)
-- =====================================

INSERT INTO payments
(payment_id, bill_id, payment_datetime, amount, payment_mode, payment_status, transaction_reference)
VALUES
('PAY001','B001','2024-02-01 09:50:00',950.00,'UPI','Success','TXN001'),
('PAY002','B002','2024-02-01 11:20:00',1200.00,'Card','Success','TXN002'),
('PAY003','B003','2024-02-02 11:30:00',600.00,'Cash','Success','TXN003'),
('PAY004','B004','2024-02-03 15:00:00',1100.00,'UPI','Success','TXN004'),
('PAY005','B005','2024-02-04 09:10:00',520.00,'Cash','Success','TXN005');


-- =====================================
-- 10. ADMISSIONS AND DISCHARGE (2 RECORDS)
-- =====================================

INSERT INTO admissions_discharge
(admission_id, patient_id, visit_id, ward_id, admitted_at, discharged_at, discharge_status)
VALUES
('AD001','P002','V002','W01','2024-02-01 11:10:00','2024-02-02 10:00:00','Discharged'),
('AD002','P004','V004','W02','2024-02-03 15:00:00','2024-02-05 09:00:00','Discharged');


-- =====================================
-- FINAL DATA VERIFICATION
-- =====================================

SELECT 'patient_master' AS table_name, COUNT(*) AS total FROM patient_master
UNION ALL SELECT 'department_master', COUNT(*) FROM department_master
UNION ALL SELECT 'appointments', COUNT(*) FROM appointments
UNION ALL SELECT 'visits', COUNT(*) FROM visits
UNION ALL SELECT 'lab_orders', COUNT(*) FROM lab_orders
UNION ALL SELECT 'prescriptions', COUNT(*) FROM prescriptions
UNION ALL SELECT 'pharmacy_dispensing', COUNT(*) FROM pharmacy_dispensing
UNION ALL SELECT 'bills', COUNT(*) FROM bills
UNION ALL SELECT 'payments', COUNT(*) FROM payments
UNION ALL SELECT 'admissions_discharge', COUNT(*) FROM admissions_discharge;
