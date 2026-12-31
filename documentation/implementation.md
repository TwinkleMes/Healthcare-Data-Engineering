# IMPLEMENTATION

## 1. Introduction

The CarePoint project was implemented using a structured healthcare data engineering workflow. The implementation includes data preparation, database development, SQL analytics, reconciliation, and dashboard development.

## 2. Data Processing

Synthetic healthcare datasets were used as the source data.

Python and Pandas were used as part of the data processing environment to handle structured datasets and support data preparation.

The datasets cover:

- Patient master information
- Appointments
- Visits
- Laboratory orders
- Prescriptions
- Pharmacy dispensing
- Bills
- Payments
- Admissions and discharges
- Department information

## 3. Database Development

MySQL was used to create the relational database named `carepoint_db`.

The database contains 11 tables:

1. patient_master
2. patient_xref
3. department_master
4. appointments
5. visits
6. lab_orders
7. prescriptions
8. pharmacy_dispensing
9. bills
10. payments
11. admissions_discharge

SQL scripts were used for table creation, data insertion, analytical view creation, and database validation.

## 4. Data Integration

Related healthcare datasets were connected using their relevant identifiers.

The integration supports analysis across patient registration, appointments, visits, laboratory activity, prescriptions, pharmacy dispensing, billing, payments, and admissions.

## 5. Patient Journey Analytics

SQL queries were developed to analyse:

- Patient appointments and visits.
- Waiting time.
- Consultation duration.
- Laboratory turnaround time.
- Patient revisit information.
- Inpatient admission and length of stay.
- Department-wise operational performance.

## 6. Pharmacy Reconciliation

The pharmacy module compares prescribed medicine quantities with actual dispensed quantities.

The analysis considers fully dispensed, partially dispensed, failed, and cancelled records to identify dispensing differences.

## 7. Billing and Payment Reconciliation

The billing module compares bill information with payment transactions.

It supports analysis of successful, pending, and failed payments, as well as fully paid, partially paid, unpaid, and cancelled bills.

## 8. SQL Analytics

SQL queries were implemented to support appointment analysis, department performance, revenue analysis, payment trends, laboratory performance, inpatient analysis, and patient revisit analysis.

## 9. Power BI Dashboard

MySQL analytical views were connected to Power BI Desktop using MySQL Connector/NET.

The CarePoint dashboard includes KPI cards for:

- Total Patient Visits
- Total Successful Payments
- Total Medicines Dispensed

The dashboard also includes:

- Department-wise Appointments
- Department-wise Revenue
- Prescription-wise Medicine Dispensing

## 10. Implementation Outcome

The implementation connects healthcare data processing, relational database management, SQL analytics, reconciliation, and visual reporting into one healthcare operational analytics project.
