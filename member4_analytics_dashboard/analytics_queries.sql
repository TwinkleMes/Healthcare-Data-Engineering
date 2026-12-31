-- MEMBER 4: HEALTHCARE ANALYTICS
-- 1. Daily Appointment Analysis

SELECT
    DATE(appointment_datetime) AS appointment_date,
    status AS appointment_status,
    COUNT(*) AS total_appointments
FROM appointments
GROUP BY
    DATE(appointment_datetime),
    status
ORDER BY appointment_date;



-- 2. Department-wise Appointment Performance

SELECT
    department_id,
    COUNT(*) AS total_appointments,
    SUM(CASE WHEN status = 'COMPLETED' THEN 1 ELSE 0 END)
        AS completed_appointments,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END)
        AS cancelled_appointments,
    SUM(CASE WHEN status = 'NO_SHOW' THEN 1 ELSE 0 END)
        AS no_show_appointments
FROM appointments
GROUP BY department_id
ORDER BY total_appointments DESC;




-- 3. Department-wise Revenue Analysis

SELECT
    v.department_id,
    COUNT(DISTINCT b.bill_id) AS total_bills,
    SUM(b.consultation_charge) AS consultation_revenue,
    SUM(b.lab_charge) AS lab_revenue,
    SUM(b.pharmacy_charge) AS pharmacy_revenue,
    SUM(b.discount) AS total_discount,
    SUM(b.net_amount) AS total_revenue
FROM bills b
JOIN visits v
    ON b.visit_id = v.visit_id
GROUP BY v.department_id
ORDER BY total_revenue DESC;




-- 4. Monthly Revenue Trend

SELECT
    DATE_FORMAT(bill_date, '%Y-%m') AS billing_month,
    COUNT(bill_id) AS total_bills,
    SUM(net_amount) AS monthly_revenue,
    SUM(discount) AS monthly_discount
FROM bills
GROUP BY DATE_FORMAT(bill_date, '%Y-%m')
ORDER BY billing_month;




-- 5. Department-wise Laboratory Performance

SELECT
    v.department_id,
    COUNT(l.lab_order_id) AS total_lab_orders,
    SUM(
        CASE
            WHEN l.lab_status = 'COMPLETED' THEN 1
            ELSE 0
        END
    ) AS completed_lab_orders,
    SUM(
        CASE
            WHEN l.lab_status NOT IN ('COMPLETED', 'CANCELLED') THEN 1
            ELSE 0
        END
    ) AS pending_lab_orders,
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                MINUTE,
                l.ordered_at,
                l.result_ready_at
            )
        ), 2
    ) AS average_lab_turnaround_minutes
FROM visits v
JOIN lab_orders l
    ON v.visit_id = l.visit_id
GROUP BY v.department_id
ORDER BY average_lab_turnaround_minutes DESC;




-- 6. Daily Payment Collection Trend

SELECT
    DATE(payment_datetime) AS payment_date,
    payment_mode,
    COUNT(payment_id) AS total_transactions,
    SUM(amount) AS total_collection
FROM payments
WHERE payment_status = 'SUCCESS'
GROUP BY
    DATE(payment_datetime),
    payment_mode
ORDER BY payment_date;



-- 7. Inpatient Admission Analysis

SELECT
    ward_id,
    COUNT(*) AS total_admissions,
    SUM(
        CASE
            WHEN discharged_at IS NULL THEN 1
            ELSE 0
        END
    ) AS pending_discharges,
    ROUND(
        AVG(
            CASE
                WHEN discharged_at >= admitted_at
                THEN TIMESTAMPDIFF(HOUR, admitted_at, discharged_at)
            END
        ), 2
    ) AS average_stay_hours
FROM admissions_discharge
GROUP BY ward_id
ORDER BY total_admissions DESC;