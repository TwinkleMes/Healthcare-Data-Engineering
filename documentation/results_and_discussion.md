# RESULTS AND DISCUSSION

## 1. Introduction

The CarePoint project integrates healthcare operational datasets and provides analytical outputs using MySQL, SQL, Python, Pandas, and Power BI.

The results demonstrate the implementation of database management, patient journey integration, transaction reconciliation, and healthcare operational reporting.

## 2. Database Results

The MySQL database `carepoint_db` was successfully created with 11 tables.

The tables cover:

- Patient master information.
- Patient cross-reference information.
- Department information.
- Appointments.
- Visits.
- Laboratory orders.
- Prescriptions.
- Pharmacy dispensing.
- Bills.
- Payments.
- Admissions and discharges.

Three analytical views were created:

- `v_patient_journey`
- `v_dispensing_reconciliation`
- `v_bill_reconciliation`

## 3. Patient Journey Analysis

The integrated patient journey analysis combines information from different healthcare operational datasets.

The analysis supports:

- Appointment and visit tracking.
- Patient waiting-time analysis.
- Consultation duration analysis.
- Laboratory turnaround-time analysis.
- Patient revisit analysis.
- Inpatient admission analysis.
- Department-wise operational analysis.

## 4. Pharmacy Reconciliation Results

The pharmacy reconciliation module compares prescribed medicine quantities with actual dispensed quantities.

It supports the identification of fully dispensed, partially dispensed, failed, and cancelled records.

This provides an analytical view of pharmacy dispensing operations.

## 5. Billing and Payment Reconciliation Results

The billing reconciliation module compares bill information with payment transactions.

The analysis supports the identification of successful, pending, and failed payments and the classification of paid, partially paid, unpaid, and cancelled bills.

## 6. SQL Analytics Results

SQL analytics were developed for appointment volume, department-wise appointment status, revenue, payment trends, laboratory performance, inpatient admissions, and patient revisits.

These queries provide structured outputs for understanding different areas of healthcare operations.

## 7. Power BI Dashboard Results

The analytical views were connected to Power BI Desktop.

The completed dashboard contains three KPI cards:

1. Total Patient Visits
2. Total Successful Payments
3. Total Medicines Dispensed

The dashboard contains three visualisations:

1. Department-wise Appointments
2. Department-wise Revenue
3. Prescription-wise Medicine Dispensing

## 8. Discussion

The project demonstrates that multiple healthcare operational datasets can be organised within a relational database and analysed using SQL.

The reconciliation queries provide a structured way to compare pharmacy and financial transactions. Patient journey queries help connect information from different stages of hospital operations.

Power BI provides a visual representation of selected analytical measures, making the information easier to understand.

The overall implementation demonstrates the importance of integrated data management and analytics in healthcare operations.

## 9. Overall Outcome

The project successfully brings together healthcare data processing, database management, SQL analytics, reconciliation, and business intelligence reporting.

The numerical values and performance metrics should be interpreted from the final validated SQL outputs and Power BI dashboard.
