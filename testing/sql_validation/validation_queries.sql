USE carepoint_db;

-- 1. Row counts: every row must say PASS
SELECT table_name, expected, actual, IF(expected = actual, 'PASS', 'FAIL') AS result FROM (
SELECT 'department_master' AS table_name, 10 AS expected, (SELECT COUNT(*) FROM department_master) AS actual
  UNION ALL SELECT 'patient_master' AS table_name, 5000 AS expected, (SELECT COUNT(*) FROM patient_master) AS actual
  UNION ALL SELECT 'patient_xref' AS table_name, 5000 AS expected, (SELECT COUNT(*) FROM patient_xref) AS actual
  UNION ALL SELECT 'appointments' AS table_name, 7965 AS expected, (SELECT COUNT(*) FROM appointments) AS actual
  UNION ALL SELECT 'visits' AS table_name, 5953 AS expected, (SELECT COUNT(*) FROM visits) AS actual
  UNION ALL SELECT 'lab_orders' AS table_name, 3464 AS expected, (SELECT COUNT(*) FROM lab_orders) AS actual
  UNION ALL SELECT 'prescriptions' AS table_name, 3953 AS expected, (SELECT COUNT(*) FROM prescriptions) AS actual
  UNION ALL SELECT 'pharmacy_dispensing' AS table_name, 3733 AS expected, (SELECT COUNT(*) FROM pharmacy_dispensing) AS actual
  UNION ALL SELECT 'bills' AS table_name, 4962 AS expected, (SELECT COUNT(*) FROM bills) AS actual
  UNION ALL SELECT 'payments' AS table_name, 4743 AS expected, (SELECT COUNT(*) FROM payments) AS actual
  UNION ALL SELECT 'admissions_discharge' AS table_name, 892 AS expected, (SELECT COUNT(*) FROM admissions_discharge) AS actual
) c;

-- 2. Relationships and rules: every bad_rows must be 0
SELECT 'patient without xref' AS check_name, COUNT(*) AS bad_rows FROM patient_master p LEFT JOIN patient_xref x ON x.source_patient_id=p.patient_id WHERE x.source_patient_id IS NULL
UNION ALL SELECT 'orphan appointments.patient_id' AS check_name, COUNT(*) AS bad_rows FROM appointments c LEFT JOIN patient_master p ON p.patient_id=c.patient_id WHERE c.patient_id IS NOT NULL AND p.patient_id IS NULL
UNION ALL SELECT 'orphan appointments.department_id' AS check_name, COUNT(*) AS bad_rows FROM appointments c LEFT JOIN department_master p ON p.department_id=c.department_id WHERE c.department_id IS NOT NULL AND p.department_id IS NULL
UNION ALL SELECT 'orphan visits.appointment_id' AS check_name, COUNT(*) AS bad_rows FROM visits c LEFT JOIN appointments p ON p.appointment_id=c.appointment_id WHERE c.appointment_id IS NOT NULL AND p.appointment_id IS NULL
UNION ALL SELECT 'orphan visits.patient_id' AS check_name, COUNT(*) AS bad_rows FROM visits c LEFT JOIN patient_master p ON p.patient_id=c.patient_id WHERE c.patient_id IS NOT NULL AND p.patient_id IS NULL
UNION ALL SELECT 'orphan lab_orders.visit_id' AS check_name, COUNT(*) AS bad_rows FROM lab_orders c LEFT JOIN visits p ON p.visit_id=c.visit_id WHERE c.visit_id IS NOT NULL AND p.visit_id IS NULL
UNION ALL SELECT 'orphan prescriptions.visit_id' AS check_name, COUNT(*) AS bad_rows FROM prescriptions c LEFT JOIN visits p ON p.visit_id=c.visit_id WHERE c.visit_id IS NOT NULL AND p.visit_id IS NULL
UNION ALL SELECT 'orphan pharmacy_dispensing.prescription_id' AS check_name, COUNT(*) AS bad_rows FROM pharmacy_dispensing c LEFT JOIN prescriptions p ON p.prescription_id=c.prescription_id WHERE c.prescription_id IS NOT NULL AND p.prescription_id IS NULL
UNION ALL SELECT 'orphan bills.visit_id' AS check_name, COUNT(*) AS bad_rows FROM bills c LEFT JOIN visits p ON p.visit_id=c.visit_id WHERE c.visit_id IS NOT NULL AND p.visit_id IS NULL
UNION ALL SELECT 'orphan payments.bill_id' AS check_name, COUNT(*) AS bad_rows FROM payments c LEFT JOIN bills p ON p.bill_id=c.bill_id WHERE c.bill_id IS NOT NULL AND p.bill_id IS NULL
UNION ALL SELECT 'orphan admissions_discharge.visit_id' AS check_name, COUNT(*) AS bad_rows FROM admissions_discharge c LEFT JOIN visits p ON p.visit_id=c.visit_id WHERE c.visit_id IS NOT NULL AND p.visit_id IS NULL
UNION ALL SELECT 'orphan admissions_discharge.patient_id' AS check_name, COUNT(*) AS bad_rows FROM admissions_discharge c LEFT JOIN patient_master p ON p.patient_id=c.patient_id WHERE c.patient_id IS NOT NULL AND p.patient_id IS NULL
UNION ALL SELECT 'visit patient or department differs from appointment' AS check_name, COUNT(*) AS bad_rows FROM visits v JOIN appointments a USING (appointment_id) WHERE v.patient_id<>a.patient_id OR v.department_id<>a.department_id
UNION ALL SELECT 'admission patient differs from visit' AS check_name, COUNT(*) AS bad_rows FROM admissions_discharge d JOIN visits v USING (visit_id) WHERE d.patient_id<>v.patient_id
UNION ALL SELECT 'dispensed medicine differs from prescription' AS check_name, COUNT(*) AS bad_rows FROM pharmacy_dispensing d JOIN prescriptions r USING (prescription_id) WHERE d.medicine_code<>r.medicine_code
UNION ALL SELECT 'bill total mismatch' AS check_name, COUNT(*) AS bad_rows FROM bills WHERE net_amount <> consultation_charge+lab_charge+pharmacy_charge-discount;

-- 3. NULL handling: expect consultation_end = 5, discharged_at = 10
SELECT (SELECT COUNT(*) FROM visits WHERE consultation_end IS NULL) AS null_consultation_end,
       (SELECT COUNT(*) FROM admissions_discharge WHERE discharged_at IS NULL) AS null_discharged_at;

-- 4. Views: bill and prescription views must match their tables
SELECT (SELECT COUNT(*) FROM v_bill_reconciliation) AS bill_rows, (SELECT COUNT(*) FROM v_dispensing_reconciliation) AS rx_rows;
SELECT reconciliation_status, COUNT(*) AS bills FROM v_bill_reconciliation GROUP BY reconciliation_status;
SELECT reconciliation_status, COUNT(*) AS prescriptions FROM v_dispensing_reconciliation GROUP BY reconciliation_status;
SELECT COUNT(*) AS journey_rows, COUNT(DISTINCT visit_id) AS visits, SUM(billed_amount) AS billed, SUM(paid_amount) AS paid FROM v_patient_journey;
