-- MEMBER 4: PATIENT JOURNEY ANALYTICS
-- Project: Healthcare Operations & Patient Journey Intelligence Platform

SELECT
    p.patient_id,
    p.name_token,
    a.appointment_id,
    a.appointment_datetime,
    a.status AS appointment_status,
    v.visit_id,
    v.checkin_time,
    v.consultation_start,
    v.consultation_end,
    v.visit_status,
    l.lab_order_id,
    l.test_code,
    l.lab_status,
    pr.prescription_id,
    pr.medicine_code,
    pr.prescribed_quantity,
    ph.dispensed_quantity,
    b.bill_id,
    b.net_amount,
    b.bill_status,
    pay.amount AS payment_amount,
    pay.payment_status
FROM patient_master p
LEFT JOIN appointments a
    ON p.patient_id = a.patient_id
LEFT JOIN visits v
    ON a.appointment_id = v.appointment_id
LEFT JOIN lab_orders l
    ON v.visit_id = l.visit_id
LEFT JOIN prescriptions pr
    ON v.visit_id = pr.visit_id
LEFT JOIN pharmacy_dispensing ph
    ON pr.prescription_id = ph.prescription_id
LEFT JOIN bills b
    ON v.visit_id = b.visit_id
LEFT JOIN payments pay
    ON b.bill_id = pay.bill_id;


-- 2. Patient Waiting Time Analysis

SELECT
    visit_id,
    patient_id,
    department_id,
    checkin_time,
    consultation_start,
    TIMESTAMPDIFF(
        MINUTE,
        checkin_time,
        consultation_start
    ) AS waiting_time_minutes
FROM visits
WHERE checkin_time IS NOT NULL
  AND consultation_start IS NOT NULL;

-- 3. Laboratory Turnaround Time Analysis

SELECT
    lab_order_id,
    visit_id,
    test_code,
    ordered_at,
    result_ready_at,
    TIMESTAMPDIFF(
        MINUTE,
        ordered_at,
        result_ready_at
    ) AS lab_turnaround_minutes
FROM lab_orders
WHERE ordered_at IS NOT NULL
  AND result_ready_at IS NOT NULL;


-- 4. Consultation Duration Analysis

SELECT
    visit_id,
    patient_id,
    department_id,
    consultation_start,
    consultation_end,
    TIMESTAMPDIFF(
        MINUTE,
        consultation_start,
        consultation_end
    ) AS consultation_duration_minutes
FROM visits
WHERE consultation_start IS NOT NULL
  AND consultation_end IS NOT NULL;



-- 5. Department-wise Average Patient Waiting Time

SELECT
    department_id,
    COUNT(*) AS total_patients,
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                MINUTE,
                checkin_time,
                consultation_start
            )
        ), 2
    ) AS average_waiting_minutes
FROM visits
WHERE checkin_time IS NOT NULL
  AND consultation_start IS NOT NULL
GROUP BY department_id
ORDER BY average_waiting_minutes DESC;



-- 6. Department-wise Average Consultation Duration

SELECT
    department_id,
    COUNT(*) AS total_consultations,
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                MINUTE,
                consultation_start,
                consultation_end
            )
        ), 2
    ) AS average_consultation_minutes
FROM visits
WHERE consultation_start IS NOT NULL
  AND consultation_end IS NOT NULL
GROUP BY department_id
ORDER BY average_consultation_minutes DESC;


-- 7. Appointment-to-Visit Conversion Analysis

SELECT
    a.department_id,
    COUNT(DISTINCT a.appointment_id) AS total_appointments,
    COUNT(DISTINCT v.appointment_id) AS completed_visits,
    ROUND(
        COUNT(DISTINCT v.appointment_id) * 100.0 /
        NULLIF(COUNT(DISTINCT a.appointment_id), 0),
        2
    ) AS conversion_percentage
FROM appointments a
LEFT JOIN visits v
    ON a.appointment_id = v.appointment_id
GROUP BY a.department_id
ORDER BY conversion_percentage DESC;


-- 8. Daily Appointment Volume by Department and Status

SELECT
    DATE(appointment_datetime) AS appointment_date,
    department_id,
    status AS appointment_status,
    COUNT(*) AS total_appointments
FROM appointments
GROUP BY
    DATE(appointment_datetime),
    department_id,
    status
ORDER BY appointment_date, department_id;


-- 9. Pending Lab Orders Beyond 24 Hours

SELECT
    lab_order_id,
    visit_id,
    test_code,
    ordered_at,
    lab_status,
    TIMESTAMPDIFF(
        HOUR,
        ordered_at,
        NOW()
    ) AS pending_hours
FROM lab_orders
WHERE lab_status NOT IN ('COMPLETED', 'CANCELLED')
  AND ordered_at IS NOT NULL
  AND TIMESTAMPDIFF(HOUR, ordered_at, NOW()) > 24
ORDER BY pending_hours DESC;




-- 9. Pending Lab Orders Beyond 24 Hours

SELECT
    lab_order_id,
    visit_id,
    test_code,
    ordered_at,
    lab_status,
    TIMESTAMPDIFF(
        HOUR,
        ordered_at,
        NOW()
    ) AS pending_hours
FROM lab_orders
WHERE lab_status NOT IN ('COMPLETED', 'CANCELLED')
  AND ordered_at IS NOT NULL
  AND TIMESTAMPDIFF(HOUR, ordered_at, NOW()) > 24
ORDER BY pending_hours DESC;




-- 11. Billing and Payment Reconciliation

SELECT
    b.bill_id,
    b.visit_id,
    b.net_amount AS bill_amount,
    COALESCE(SUM(
        CASE
            WHEN p.payment_status = 'SUCCESS'
            THEN p.amount
            ELSE 0
        END
    ), 0) AS total_paid,
    b.net_amount - COALESCE(SUM(
        CASE
            WHEN p.payment_status = 'SUCCESS'
            THEN p.amount
            ELSE 0
        END
    ), 0) AS outstanding_amount,
    CASE
        WHEN COALESCE(SUM(
            CASE WHEN p.payment_status = 'SUCCESS'
            THEN p.amount ELSE 0 END
        ), 0) = 0 THEN 'UNPAID'
        WHEN COALESCE(SUM(
            CASE WHEN p.payment_status = 'SUCCESS'
            THEN p.amount ELSE 0 END
        ), 0) < b.net_amount THEN 'PARTIALLY PAID'
        WHEN COALESCE(SUM(
            CASE WHEN p.payment_status = 'SUCCESS'
            THEN p.amount ELSE 0 END
        ), 0) = b.net_amount THEN 'FULLY PAID'
        ELSE 'OVERPAID'
    END AS payment_reconciliation_status
FROM bills b
LEFT JOIN payments p
    ON b.bill_id = p.bill_id
GROUP BY b.bill_id, b.visit_id, b.net_amount;



-- 12. Patient Revisit Analysis

SELECT
    patient_id,
    COUNT(DISTINCT visit_id) AS total_visits,
    CASE
        WHEN COUNT(DISTINCT visit_id) > 1
            THEN 'REVISIT'
        ELSE 'FIRST VISIT'
    END AS patient_visit_category
FROM visits
WHERE patient_id IS NOT NULL
GROUP BY patient_id
ORDER BY total_visits DESC;





-- 13. Daily Billing and Revenue Analysis

SELECT
    DATE(b.bill_date) AS billing_date,
    v.department_id,
    COUNT(b.bill_id) AS total_bills,
    SUM(b.consultation_charge) AS consultation_revenue,
    SUM(b.lab_charge) AS lab_revenue,
    SUM(b.pharmacy_charge) AS pharmacy_revenue,
    SUM(b.discount) AS total_discount,
    SUM(b.net_amount) AS total_net_revenue
FROM bills b
JOIN visits v
    ON b.visit_id = v.visit_id
GROUP BY
    DATE(b.bill_date),
    v.department_id
ORDER BY billing_date, v.department_id;



-- 14. Inpatient Admission and Length of Stay Analysis

SELECT
    admission_id,
    patient_id,
    visit_id,
    ward_id,
    admitted_at,
    discharged_at,
    CASE
        WHEN discharged_at IS NULL THEN 'PENDING DISCHARGE'
        WHEN discharged_at < admitted_at THEN 'INVALID DATE'
        ELSE 'DISCHARGED'
    END AS admission_status,
    CASE
        WHEN discharged_at >= admitted_at
        THEN TIMESTAMPDIFF(
            HOUR,
            admitted_at,
            discharged_at
        )
        ELSE NULL
    END AS length_of_stay_hours
FROM admissions_discharge;



-- 15. Department Operational Scorecard

SELECT
    d.department_id,
    d.department_name,
    COALESCE(a.total_appointments, 0) AS total_appointments,
    COALESCE(v.total_visits, 0) AS total_visits,
    COALESCE(v.avg_waiting_minutes, 0) AS avg_waiting_minutes,
    COALESCE(l.pending_lab_orders, 0) AS pending_lab_orders,
    COALESCE(b.total_revenue, 0) AS total_revenue

FROM department_master d

LEFT JOIN (
    SELECT
        department_id,
        COUNT(*) AS total_appointments
    FROM appointments
    GROUP BY department_id
) a ON d.department_id = a.department_id

LEFT JOIN (
    SELECT
        department_id,
        COUNT(*) AS total_visits,
        ROUND(AVG(
            TIMESTAMPDIFF(
                MINUTE,
                checkin_time,
                consultation_start
            )
        ), 2) AS avg_waiting_minutes
    FROM visits
    GROUP BY department_id
) v ON d.department_id = v.department_id

LEFT JOIN (
    SELECT
        v.department_id,
        COUNT(l.lab_order_id) AS pending_lab_orders
    FROM visits v
    JOIN lab_orders l ON v.visit_id = l.visit_id
    WHERE l.lab_status NOT IN ('COMPLETED', 'CANCELLED')
    GROUP BY v.department_id
) l ON d.department_id = l.department_id

LEFT JOIN (
    SELECT
        v.department_id,
        SUM(b.net_amount) AS total_revenue
    FROM visits v
    JOIN bills b ON v.visit_id = b.visit_id
    GROUP BY v.department_id
) b ON d.department_id = b.department_id

ORDER BY total_revenue DESC;