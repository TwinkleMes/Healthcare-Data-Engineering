USE carepoint_db;

-- One row per bill. Only SUCCESS payments count as collected.
CREATE OR REPLACE VIEW v_bill_reconciliation AS
SELECT b.bill_id, b.visit_id, v.department_id, b.bill_date, b.bill_status, b.net_amount,
       COALESCE(p.paid,0) AS paid_amount,
       b.net_amount - COALESCE(p.paid,0) AS balance,
       CASE WHEN b.bill_status = 'CANCELLED' THEN IF(p.paid > 0, 'CANCELLED_BUT_PAID', 'CANCELLED')
            WHEN COALESCE(p.paid,0) = 0 THEN 'UNPAID'
            WHEN p.paid < b.net_amount THEN 'PARTIALLY_PAID'
            WHEN p.paid = b.net_amount THEN 'FULLY_PAID'
            ELSE 'OVERPAID' END AS reconciliation_status
FROM bills b
JOIN visits v ON v.visit_id = b.visit_id
LEFT JOIN (SELECT bill_id, SUM(amount) AS paid FROM payments
           WHERE payment_status = 'SUCCESS' GROUP BY bill_id) p ON p.bill_id = b.bill_id;

-- One row per prescription. FAILED dispenses do not count.
CREATE OR REPLACE VIEW v_dispensing_reconciliation AS
SELECT r.prescription_id, r.visit_id, r.medicine_code, r.prescription_status,
       r.prescribed_quantity, COALESCE(d.qty,0) AS dispensed_quantity,
       CASE WHEN r.prescription_status = 'CANCELLED' THEN IF(d.qty > 0, 'CANCELLED_BUT_DISPENSED', 'CANCELLED')
            WHEN COALESCE(d.qty,0) = 0 THEN 'NOT_DISPENSED'
            WHEN d.qty < r.prescribed_quantity THEN 'PARTIAL'
            WHEN d.qty = r.prescribed_quantity THEN 'MATCHED'
            ELSE 'EXCESS' END AS reconciliation_status
FROM prescriptions r
LEFT JOIN (SELECT prescription_id, SUM(dispensed_quantity) AS qty FROM pharmacy_dispensing
           WHERE dispense_status <> 'FAILED' GROUP BY prescription_id) d ON d.prescription_id = r.prescription_id;

-- One row per appointment (with its visit, if any), plus any visit that has no appointment.
-- Child tables are aggregated per visit first, so joins never multiply amounts.
CREATE OR REPLACE VIEW v_patient_journey AS
WITH lab AS (SELECT visit_id, COUNT(*) AS lab_orders, SUM(lab_status <> 'COMPLETED') AS labs_pending
             FROM lab_orders GROUP BY visit_id),
     rx AS (SELECT visit_id, COUNT(*) AS prescriptions, SUM(prescribed_quantity) AS prescribed_qty,
                   SUM(dispensed_quantity) AS dispensed_qty
            FROM v_dispensing_reconciliation GROUP BY visit_id),
     bill AS (SELECT visit_id, COUNT(*) AS bills,
                     SUM(IF(bill_status='CANCELLED',0,net_amount)) AS billed_amount,
                     SUM(paid_amount) AS paid_amount
              FROM v_bill_reconciliation GROUP BY visit_id),
     adm AS (SELECT visit_id, COUNT(*) AS admissions, MIN(admitted_at) AS first_admitted_at,
                    MAX(discharged_at) AS last_discharged_at
             FROM admissions_discharge GROUP BY visit_id),
     j AS (SELECT a.appointment_id, v.visit_id, a.patient_id, a.department_id
           FROM appointments a LEFT JOIN visits v ON v.appointment_id = a.appointment_id
           UNION ALL
           SELECT NULL, visit_id, patient_id, department_id FROM visits WHERE appointment_id IS NULL)
SELECT x.canonical_patient_key, j.patient_id, p.registration_date, j.department_id,
       j.appointment_id, a.appointment_datetime, a.status AS appointment_status,
       j.visit_id, v.checkin_time, v.consultation_start, v.consultation_end, v.visit_status,
       TIMESTAMPDIFF(MINUTE, v.checkin_time, v.consultation_start) AS waiting_minutes,
       TIMESTAMPDIFF(MINUTE, v.consultation_start, v.consultation_end) AS consultation_minutes,
       COALESCE(lab.lab_orders,0) AS lab_orders, COALESCE(lab.labs_pending,0) AS labs_pending,
       COALESCE(rx.prescriptions,0) AS prescriptions,
       COALESCE(rx.prescribed_qty,0) AS prescribed_qty, COALESCE(rx.dispensed_qty,0) AS dispensed_qty,
       COALESCE(bill.bills,0) AS bills, COALESCE(bill.billed_amount,0) AS billed_amount,
       COALESCE(bill.paid_amount,0) AS paid_amount,
       COALESCE(adm.admissions,0) AS admissions, adm.first_admitted_at, adm.last_discharged_at
FROM j
JOIN patient_master p ON p.patient_id = j.patient_id
JOIN patient_xref x ON x.source_patient_id = j.patient_id
LEFT JOIN appointments a ON a.appointment_id = j.appointment_id
LEFT JOIN visits v ON v.visit_id = j.visit_id
LEFT JOIN lab ON lab.visit_id = j.visit_id
LEFT JOIN rx ON rx.visit_id = j.visit_id
LEFT JOIN bill ON bill.visit_id = j.visit_id
LEFT JOIN adm ON adm.visit_id = j.visit_id;
