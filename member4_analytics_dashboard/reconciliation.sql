-- MEMBER 4: PHARMACY RECONCILIATION

SELECT
    p.prescription_id,
    p.visit_id,
    p.medicine_code,
    p.prescribed_quantity,
    COALESCE(SUM(
        CASE
            WHEN pd.dispense_status = 'DISPENSED'
            THEN pd.dispensed_quantity
            ELSE 0
        END
    ), 0) AS total_dispensed_quantity,

    p.prescribed_quantity - COALESCE(SUM(
        CASE
            WHEN pd.dispense_status = 'DISPENSED'
            THEN pd.dispensed_quantity
            ELSE 0
        END
    ), 0) AS quantity_difference,

    CASE
        WHEN COALESCE(SUM(
            CASE WHEN pd.dispense_status = 'DISPENSED'
            THEN pd.dispensed_quantity ELSE 0 END
        ), 0) = 0 THEN 'NOT DISPENSED'

        WHEN COALESCE(SUM(
            CASE WHEN pd.dispense_status = 'DISPENSED'
            THEN pd.dispensed_quantity ELSE 0 END
        ), 0) < p.prescribed_quantity THEN 'PARTIAL'

        WHEN COALESCE(SUM(
            CASE WHEN pd.dispense_status = 'DISPENSED'
            THEN pd.dispensed_quantity ELSE 0 END
        ), 0) = p.prescribed_quantity THEN 'MATCHED'

        ELSE 'EXCESS'
    END AS reconciliation_status

FROM prescriptions p
LEFT JOIN pharmacy_dispensing pd
    ON p.prescription_id = pd.prescription_id

GROUP BY
    p.prescription_id,
    p.visit_id,
    p.medicine_code,
    p.prescribed_quantity;



-- BILLING AND PAYMENT RECONCILIATION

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
    END AS payment_status_result

FROM bills b
LEFT JOIN payments p
    ON b.bill_id = p.bill_id

GROUP BY
    b.bill_id,
    b.visit_id,
    b.net_amount;




-- PHARMACY RECONCILIATION SUMMARY

SELECT
    reconciliation_status,
    COUNT(*) AS total_prescriptions
FROM (
    SELECT
        p.prescription_id,
        CASE
            WHEN COALESCE(SUM(
                CASE
                    WHEN pd.dispense_status = 'DISPENSED'
                    THEN pd.dispensed_quantity
                    ELSE 0
                END
            ), 0) = 0 THEN 'NOT DISPENSED'

            WHEN COALESCE(SUM(
                CASE
                    WHEN pd.dispense_status = 'DISPENSED'
                    THEN pd.dispensed_quantity
                    ELSE 0
                END
            ), 0) < p.prescribed_quantity THEN 'PARTIAL'

            WHEN COALESCE(SUM(
                CASE
                    WHEN pd.dispense_status = 'DISPENSED'
                    THEN pd.dispensed_quantity
                    ELSE 0
                END
            ), 0) = p.prescribed_quantity THEN 'MATCHED'

            ELSE 'EXCESS'
        END AS reconciliation_status

    FROM prescriptions p
    LEFT JOIN pharmacy_dispensing pd
        ON p.prescription_id = pd.prescription_id

    GROUP BY p.prescription_id, p.prescribed_quantity
) AS pharmacy_results
GROUP BY reconciliation_status;



-- BILLING RECONCILIATION SUMMARY

SELECT
    payment_status_result,
    COUNT(*) AS total_bills,
    SUM(bill_amount) AS total_billed,
    SUM(total_paid) AS total_collected,
    SUM(outstanding_amount) AS total_outstanding
FROM (
    SELECT
        b.bill_id,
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
        END AS payment_status_result

    FROM bills b
    LEFT JOIN payments p
        ON b.bill_id = p.bill_id

    GROUP BY b.bill_id, b.net_amount
) AS payment_results
GROUP BY payment_status_result;