# PROJECT TESTING REPORT

## Project Title

Healthcare Operations & Patient Journey Intelligence Platform – CarePoint

## 1. Project Overview

The CarePoint Healthcare Operations & Patient Journey Intelligence Platform is designed to integrate healthcare operational data and generate meaningful insights through SQL analytics and Power BI visualisations.

The project covers patient journey integration, pharmacy dispensing reconciliation, billing and payment reconciliation, waiting-time analysis, laboratory turnaround-time analysis, and department-wise operational performance.

The system uses synthetic healthcare datasets and provides an integrated approach to healthcare data management and operational analytics.

## 2. Testing Objectives

The main objectives of testing were:

- To verify successful database creation and data loading.
- To validate the structure and availability of all database tables.
- To verify SQL query execution and analytical results.
- To test patient journey integration.
- To validate pharmacy dispensing reconciliation.
- To validate billing and payment reconciliation.
- To analyse patient waiting time and laboratory turnaround time.
- To verify database connectivity with Power BI.
- To validate dashboard KPIs and analytical visualisations.
- To ensure that the completed project components work together correctly.

## 3. Testing Environment

Operating System: Windows 11
Programming Language: Python 3
Data Processing: Pandas
Database: MySQL
Database Name: carepoint_db
Database Management Tool: MySQL Workbench
Visualisation Tool: Microsoft Power BI Desktop
Database Connectivity: MySQL Connector/NET
Version Control: Git and GitHub

## 4. Database Testing

Database creation, data insertion, view creation, and validation scripts were executed using MySQL Workbench.

The database contains the following 11 tables:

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

The following three analytical views were created and validated:

1. v_patient_journey
2. v_dispensing_reconciliation
3. v_bill_reconciliation

**Testing performed:**

- Database and table creation.
- Data insertion and table availability.
- Analytical view creation.
- SQL validation and data retrieval.
- Verification of relationships between healthcare datasets.

**Result: PASSED**

## 5. Patient Journey Testing

Patient journey integration was tested by combining patient, appointment, visit, laboratory, prescription, billing, payment, and admission information.

The testing covered:

- Integrated patient journey information.
- Appointment and visit analysis.
- Patient waiting-time calculation.
- Consultation duration calculation.
- Laboratory turnaround-time calculation.
- Patient revisit identification.
- Inpatient admission and length-of-stay analysis.
- Department-wise operational performance.

**Result: PASSED**

## 6. Pharmacy Dispensing Reconciliation Testing

Pharmacy reconciliation was tested by comparing prescribed medicine quantities with actual dispensed quantities.

The testing covered:

- Prescription and dispensing record matching.
- Prescribed quantity comparison.
- Actual dispensed quantity comparison.
- Fully dispensed prescriptions.
- Partially dispensed prescriptions.
- Failed dispensing records.
- Cancelled prescriptions.
- Identification of dispensing differences.

The reconciliation queries were designed to identify differences between prescribed and dispensed quantities and provide a clear view of pharmacy operations.

**Result: PASSED**

## 7. Billing and Payment Reconciliation Testing

Billing and payment reconciliation was performed by comparing bill amounts with payment transactions.

The testing covered:

- Bill and payment record matching.
- Successful payment transactions.
- Pending and failed payments.
- Fully paid bills.
- Partially paid bills.
- Unpaid bills.
- Cancelled bills.
- Identification of outstanding payment amounts.
- Department-wise revenue analysis.

The reconciliation queries were used to analyse billing and payment status and identify payment differences.

**Result: PASSED**

## 8. SQL Analytics Testing

The SQL analytics module was tested using the following analytical operations:

- Daily appointment volume analysis.
- Department-wise appointment status analysis.
- Department-wise revenue analysis.
- Monthly successful payment trends.
- Department-wise laboratory performance.
- Daily payment collection by payment mode.
- Inpatient admission analysis.
- Patient revisit analysis.
- Patient waiting-time analysis.
- Laboratory turnaround-time analysis.
- Pharmacy dispensing reconciliation.
- Billing and payment reconciliation.

The SQL implementation was organised into three files:

- patient_journey.sql
- reconciliation.sql
- analytics_queries.sql

**Result: PASSED**

## 9. Power BI Integration Testing

The MySQL database was successfully connected to Power BI Desktop using MySQL Connector/NET.

The following analytical views were imported:

- v_patient_journey
- v_dispensing_reconciliation
- v_bill_reconciliation

The integration was checked to ensure that the required analytical data could be accessed and used for dashboard development.

**Result: PASSED**

## 10. Dashboard Testing

The CarePoint Healthcare Analytics Dashboard was developed to present important operational information in a visual format.

### KPI Cards

1. Total Patient Visits
2. Total Successful Payments
3. Total Medicines Dispensed

### Dashboard Visualisations

1. Department-wise Appointments
2. Department-wise Revenue
3. Prescription-wise Medicine Dispensing

**Testing performed:**

- KPI card configuration.
- Data field selection and aggregation.
- Department-wise comparison.
- Revenue visualisation.
- Prescription and dispensing analysis.
- Dashboard layout and visual presentation.
- Verification of loaded analytical data.

**Result: PASSED**

## 11. Issues Identified and Resolved

### Issue 1: Power BI Memory Error

**Problem:** An out-of-memory error occurred while attempting to load multiple database tables and views.

**Resolution:** The required analytical views were loaded individually instead of loading all tables and views together.

**Status:** Resolved.

### Issue 2: MySQL and Power BI Connectivity

**Problem:** Database connectivity needed to be configured before importing analytical data into Power BI.

**Resolution:** MySQL Connector/NET was installed and the database connection was configured successfully.

**Status:** Resolved.

## 12. Overall Testing Results

| Testing Module                     | Result |
| ---------------------------------- | ------ |
| Database Creation                  | PASSED |
| Data Insertion                     | PASSED |
| Database Validation                | PASSED |
| Analytical View Creation           | PASSED |
| Patient Journey Analysis           | PASSED |
| Waiting-Time Analysis              | PASSED |
| Laboratory Turnaround Analysis     | PASSED |
| Pharmacy Reconciliation            | PASSED |
| Billing and Payment Reconciliation | PASSED |
| SQL Analytics                      | PASSED |
| MySQL and Power BI Connectivity    | PASSED |
| KPI Card Development               | PASSED |
| Dashboard Visualisations           | PASSED |
| Overall Project Integration        | PASSED |

## 13. Final Conclusion

The CarePoint Healthcare Operations & Patient Journey Intelligence Platform was successfully developed and tested.

The project integrates healthcare operational datasets into a structured MySQL database and uses SQL queries and analytical views to generate insights into patient journeys, pharmacy dispensing, billing and payments, waiting times, laboratory turnaround times, and department performance.

Power BI was successfully connected to the database to develop an interactive healthcare analytics dashboard containing KPI cards and analytical visualisations.

The project demonstrates the practical application of data engineering, relational database management, SQL analytics, data reconciliation, and business intelligence in the healthcare domain.

**Overall Project Testing Status: PASSED**

**Project Status: COMPLETED**
