# MEMBER 4 – PROJECT IMPLEMENTATION REPORT

## Healthcare Operations & Patient Journey Intelligence Platform – CarePoint

### 1. Project Overview

The CarePoint Healthcare Operations & Patient Journey Intelligence Platform is designed to integrate healthcare operational data and transform it into meaningful analytical insights.

The project uses synthetic healthcare datasets to analyse patient journeys, pharmacy dispensing, billing and payments, waiting times, laboratory turnaround times, and department-wise operational performance.

The Member 4 module focuses on patient journey integration, SQL analytics, transaction reconciliation, and Power BI dashboard development.

### 2. Role and Responsibilities

**Team Role:** Member 4 – Patient Journey, SQL Analytics & Power BI

The responsibilities included:

- Integrating healthcare information to analyse the complete patient journey.
- Performing pharmacy dispensing reconciliation.
- Performing billing and payment reconciliation.
- Calculating patient waiting time and laboratory turnaround time.
- Developing SQL queries for healthcare operational analysis.
- Connecting MySQL analytical views with Power BI.
- Developing KPI cards and analytical visualisations.
- Preparing dashboard screenshots and analytical documentation.

### 3. Technologies Used

| Technology | Purpose |
|---|---|
| Python | Data processing support |
| Pandas | Healthcare dataset handling |
| MySQL | Relational database management |
| MySQL Workbench | SQL development and execution |
| SQL | Data integration and analytics |
| Power BI Desktop | Dashboard development |
| MySQL Connector/NET | Database connectivity |
| Git and GitHub | Version control and project submission |

### 4. Database Integration

The healthcare datasets were stored and organised in the MySQL database named `carepoint_db`.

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

Three analytical views were created to support the Member 4 analytics module:

- `v_patient_journey`
- `v_dispensing_reconciliation`
- `v_bill_reconciliation`

These views provide integrated information for patient journey analysis, pharmacy reconciliation, and billing and payment reconciliation.

### 5. Technical Implementation

#### 5.1 Patient Journey Integration

Patient-related information was integrated using patient, appointment, visit, laboratory, prescription, billing, payment, and admission records.

The analysis included:

- Patient appointment and visit details.
- Patient waiting time.
- Consultation duration.
- Laboratory turnaround time.
- Patient revisit analysis.
- Inpatient admission and length of stay.
- Department-wise operational performance.

The integrated patient journey view helps analyse different stages of a patient's hospital visit.

#### 5.2 Pharmacy Dispensing Reconciliation

Pharmacy reconciliation was implemented by comparing prescribed medicine quantities with actual dispensed quantities.

The analysis considered:

- Prescribed quantity.
- Dispensed quantity.
- Fully dispensed prescriptions.
- Partially dispensed prescriptions.
- Failed dispensing records.
- Cancelled prescriptions.
- Differences between prescribed and dispensed quantities.

This module helps identify dispensing discrepancies and understand pharmacy operations.

#### 5.3 Billing and Payment Reconciliation

Billing and payment reconciliation was performed by comparing bill information with payment transactions.

The analysis included:

- Bill amount and payment amount comparison.
- Successful payment transactions.
- Pending and failed payments.
- Fully paid bills.
- Partially paid bills.
- Unpaid bills.
- Cancelled bills.
- Outstanding payment identification.

This helps provide visibility into hospital billing and payment operations.

#### 5.4 Waiting-Time and Laboratory Turnaround Analysis

SQL calculations were implemented to analyse operational time intervals.

**Patient Waiting Time:** Measures the time between patient check-in and consultation start.

**Consultation Duration:** Measures the time between consultation start and consultation end.

**Laboratory Turnaround Time:** Measures the time between sample collection and result availability.

These metrics help understand patient flow and laboratory operational performance.

### 6. SQL Analytics Implementation

Three SQL files were developed for the Member 4 module.

**1. patient_journey.sql**

Contains queries for:

- Integrated patient journey analysis.
- Patient waiting-time calculation.
- Consultation duration.
- Laboratory turnaround time.
- Department-wise operational performance.
- Appointment-to-visit conversion.
- Pending laboratory orders.
- Patient revisit analysis.
- Inpatient length of stay.

**2. reconciliation.sql**

Contains queries for:

- Detailed pharmacy dispensing reconciliation.
- Pharmacy reconciliation summary.
- Billing and payment reconciliation.
- Billing summary by payment status.

**3. analytics_queries.sql**

Contains queries for:

- Daily appointment volume.
- Department-wise appointment status.
- Department-wise billed revenue.
- Monthly successful payment trends.
- Department-wise laboratory performance.
- Payment collection by payment mode.
- Inpatient admission analysis.
- Patient revisit analysis.

### 7. Power BI Dashboard Development

The MySQL database was successfully connected to Power BI Desktop using MySQL Connector/NET.

The following analytical views were imported:

- `v_patient_journey`
- `v_dispensing_reconciliation`
- `v_bill_reconciliation`

The CarePoint Healthcare Analytics Dashboard was developed to display important operational metrics and comparisons.

#### KPI Cards

1. Total Patient Visits
2. Total Successful Payments
3. Total Medicines Dispensed

#### Dashboard Visualisations

1. Department-wise Appointments
2. Department-wise Revenue
3. Prescription-wise Medicine Dispensing

The dashboard provides a visual representation of healthcare operations and supports easier understanding of the analytical information.

### 8. Solution Architecture

The Member 4 analytics workflow follows this architecture:

```mermaid
flowchart TD
    A["Synthetic Healthcare Datasets"] --> B["Cleaned Healthcare CSV Files"]
    B --> C["MySQL Database - carepoint_db"]
    C --> D["11 Relational Tables"]
    D --> E["SQL Integration and Analytics"]
    E --> F["v_patient_journey"]
    E --> G["v_dispensing_reconciliation"]
    E --> H["v_bill_reconciliation"]
    F --> I["Power BI Desktop"]
    G --> I
    H --> I
    I --> J["Healthcare Analytics Dashboard"]
    J --> K["KPI Cards"]
    J --> L["Department-wise Appointments"]
    J --> M["Department-wise Revenue"]
    J --> N["Medicine Dispensing Analysis"]
```

### 9. Challenges Faced and Solutions

**Challenge 1: Power BI Memory Error**

An out-of-memory error occurred while loading multiple database tables and views.

**Solution:** The required analytical views were loaded individually, which resolved the loading issue.

**Challenge 2: MySQL and Power BI Connectivity**

The database connection needed to be configured before analytical data could be imported.

**Solution:** MySQL Connector/NET was installed and the connection to the MySQL database was established successfully.

**Challenge 3: Integrating Multiple Healthcare Datasets**

Different datasets contained information about patients, appointments, visits, prescriptions, dispensing, bills, and payments.

**Solution:** SQL joins, aggregations, and analytical views were used to combine the required information for analysis.

### 10. Testing and Validation

The Member 4 module included the following testing activities:

- Database table and analytical view validation.
- Patient journey query execution.
- Waiting-time and laboratory turnaround calculations.
- Pharmacy dispensing reconciliation.
- Billing and payment reconciliation.
- Department-wise SQL analytics.
- MySQL and Power BI connectivity testing.
- KPI card and dashboard visualisation checks.

The developed SQL analytics and Power BI dashboard were used to validate the required operational analysis.

### 11. Deliverables

The following deliverables were prepared for the Member 4 module:

| Deliverable | File |
|---|---|
| Patient Journey SQL | `patient_journey.sql` |
| Reconciliation SQL | `reconciliation.sql` |
| Analytics SQL | `analytics_queries.sql` |
| Power BI Dashboard | `healthcare_dashboard.pbix` |
| Dashboard Screenshots | `screenshots/` |
| Analytics Report | `analytics_report.md` |
| Testing Report | `Overall_Project_Testing_Report.txt` |

### 12. Contribution to the Team

The Member 4 module contributed to the overall CarePoint project by implementing patient journey analytics, pharmacy dispensing reconciliation, billing and payment analysis, and healthcare operational reporting.

The SQL analytics provided structured information for understanding patient flow and financial operations, while the Power BI dashboard presented important metrics and comparisons visually.

This module connected the database outputs with business intelligence reporting and supported the project's overall healthcare analytics objectives.

### 13. Learning Outcomes

Through this implementation, the following concepts and practical skills were developed:

- Relational database management using MySQL.
- Writing SQL joins, aggregations, and analytical queries.
- Integrating multiple healthcare datasets.
- Performing pharmacy and billing reconciliation.
- Calculating operational time-based metrics.
- Connecting MySQL with Power BI.
- Creating KPI cards and analytical charts.
- Troubleshooting database connectivity and dashboard loading issues.
- Organising project deliverables and documentation using Git and GitHub.

### 14. Conclusion

The Member 4 module of the CarePoint Healthcare Operations & Patient Journey Intelligence Platform was successfully implemented.

Patient journey integration, SQL analytics, pharmacy dispensing reconciliation, billing and payment reconciliation, and Power BI dashboard development were completed as part of the assigned responsibilities.

The module demonstrates how structured healthcare operational data can be transformed into useful analytical information through SQL and business intelligence tools.

**Member 4 Module Status: COMPLETED**
