# CarePoint – Healthcare Operations & Patient Journey Intelligence Platform

<p align="center">

**Healthcare Data Engineering & Business Intelligence Project**

*An Integrated Healthcare Data Analytics Solution*

</p>

---

## 1. Project Overview

**CarePoint – Healthcare Operations & Patient Journey Intelligence Platform** is a healthcare data engineering and analytics project designed to integrate operational healthcare datasets and transform them into meaningful insights.

Healthcare organisations generate data across multiple departments, including patient registration, appointments, hospital visits, laboratory services, prescriptions, pharmacy dispensing, billing, payments, and admissions.

Managing these datasets separately makes it difficult to understand the complete patient journey and monitor hospital operational performance.

CarePoint addresses this challenge by integrating synthetic healthcare datasets into a structured MySQL database and using Python, Pandas, SQL, and Power BI for data processing, analytics, reconciliation, and reporting.

The platform provides a consolidated approach to healthcare operational analysis.

## 2. Project Information

| Attribute | Details |
|---|---|
| Project Name | CarePoint |
| Full Title | Healthcare Operations & Patient Journey Intelligence Platform |
| Domain | Healthcare |
| Project Type | Data Engineering and Business Intelligence |
| Organisation | Multi-Specialty Hospital Network |
| Dataset | Synthetic Healthcare Dataset |
| Database | MySQL |
| Programming Language | Python |
| Data Processing | Pandas |
| Analytics | SQL |
| Visualisation | Power BI |
| Version Control | Git and GitHub |
| Team Size | 4 Members |
| Hackathon | HCL Cloud Data Engineering Hackathon – Day 10 |

## 3. Problem Statement

Healthcare organisations maintain operational information across multiple systems and departments.

Patient details, appointments, visits, laboratory orders, prescriptions, pharmacy dispensing, bills, payments, and admissions may be stored separately.

This creates challenges such as:

- Difficulty tracking complete patient journeys.
- Limited visibility into patient waiting times.
- Difficulty monitoring laboratory turnaround times.
- Differences between prescribed and dispensed medicine quantities.
- Billing and payment mismatches.
- Difficulty comparing department-wise performance.
- Time-consuming manual reporting and analysis.

CarePoint provides an integrated data engineering and analytics solution to address these operational challenges.

## 4. Project Objectives

The main objectives are:

1. Collect and organise healthcare operational datasets.
2. Prepare and process datasets for integration.
3. Implement a structured relational database using MySQL.
4. Integrate patient and hospital operational information.
5. Analyse complete patient journeys.
6. Calculate patient waiting time and laboratory turnaround time.
7. Perform pharmacy dispensing reconciliation.
8. Perform billing and payment reconciliation.
9. Develop SQL-based healthcare analytics.
10. Analyse department-wise appointments and revenue.
11. Connect MySQL with Power BI.
12. Develop healthcare KPI cards and visualisations.
13. Validate the complete project workflow.

## 5. Technology Stack

| Technology | Purpose |
|---|---|
| Python | Programming and data processing |
| Pandas | Dataset manipulation and preparation |
| MySQL | Relational database management |
| MySQL Workbench | Database development and SQL execution |
| SQL | Data integration, analytics, and reconciliation |
| Power BI Desktop | Dashboard development and reporting |
| MySQL Connector/NET | Database connectivity |
| Git | Version control |
| GitHub | Repository hosting and collaboration |

## 6. Dataset Description

The project uses synthetic healthcare datasets representing different hospital operational activities.

| Dataset | Description |
|---|---|
| patient_master.csv | Patient registration information |
| appointments.csv | Appointment details |
| visits.csv | Hospital visit information |
| lab_orders.csv | Laboratory orders and processing details |
| prescriptions.csv | Prescribed medicine information |
| pharmacy_dispensing.csv | Pharmacy dispensing transactions |
| bills.csv | Patient billing information |
| payments.csv | Payment transaction information |
| admissions_discharge.csv | Inpatient admission and discharge information |
| department_master.csv | Hospital department information |

A patient cross-reference dataset is also used to support patient identity mapping.

## 7. System Architecture

The project follows a structured data engineering workflow.

```mermaid
flowchart TD
    A["Synthetic Healthcare Datasets"]
    B["Data Preparation and Quality Handling"]
    C["Python and Pandas"]
    D["MySQL Database"]
    E["11 Relational Tables"]
    F["SQL Integration and Analytics"]
    G["Patient Journey Analysis"]
    H["Pharmacy Reconciliation"]
    I["Billing and Payment Reconciliation"]
    J["Operational Analytics"]
    K["Analytical Views"]
    L["Power BI Desktop"]
    M["CarePoint Analytics Dashboard"]
    N["KPI Cards and Visualisations"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F --> G
    F --> H
    F --> I
    F --> J
    G --> K
    H --> K
    I --> K
    J --> K
    K --> L
    L --> M
    M --> N
```

### Architecture Explanation

**Data Source Layer:** Contains synthetic healthcare datasets.

**Data Processing Layer:** Uses Python and Pandas for dataset handling and preparation.

**Database Layer:** Stores healthcare operational information in MySQL.

**Analytics Layer:** Uses SQL queries and analytical views for data integration, reconciliation, and reporting.

**Visualisation Layer:** Uses Power BI to display healthcare operational metrics and analytical results.

## 8. Database Design

**Database Name:** `carepoint_db`

The database contains 11 relational tables.

| No. | Table Name | Description |
|---:|---|---|
| 1 | patient_master | Patient information |
| 2 | patient_xref | Patient identity mapping |
| 3 | department_master | Department details |
| 4 | appointments | Appointment records |
| 5 | visits | Visit and consultation records |
| 6 | lab_orders | Laboratory orders |
| 7 | prescriptions | Prescription information |
| 8 | pharmacy_dispensing | Dispensing transactions |
| 9 | bills | Billing information |
| 10 | payments | Payment transactions |
| 11 | admissions_discharge | Admission and discharge records |

### Analytical Views

Three analytical views were developed:

**1. v_patient_journey**

Provides integrated information for analysing patient journeys and related hospital activities.

**2. v_dispensing_reconciliation**

Supports comparison of prescribed and dispensed medicine quantities.

**3. v_bill_reconciliation**

Supports billing and payment reconciliation.

## 9. Major Project Modules

### Module 1 – Data Processing and Data Quality

- Healthcare dataset preparation.
- CSV data handling.
- Data type validation.
- Missing-value identification and handling.
- Duplicate record identification.
- Data quality checks.
- Preparation of datasets for database loading.

### Module 2 – Database Development

- MySQL database creation.
- Relational table creation.
- Healthcare data loading.
- Database structure validation.
- Analytical view creation.
- SQL-based database operations.

### Module 3 – Patient Journey Analytics

- Patient and appointment integration.
- Visit and consultation analysis.
- Patient waiting-time calculation.
- Consultation duration calculation.
- Laboratory turnaround-time calculation.
- Patient revisit analysis.
- Inpatient admission and length-of-stay analysis.

### Module 4 – Pharmacy Reconciliation

- Prescription and dispensing record matching.
- Prescribed quantity comparison.
- Dispensed quantity comparison.
- Fully dispensed prescription identification.
- Partially dispensed prescription identification.
- Failed and cancelled record handling.
- Pharmacy reconciliation summary.

### Module 5 – Billing and Payment Reconciliation

- Bill and payment record matching.
- Successful payment analysis.
- Pending and failed payment analysis.
- Fully paid bill identification.
- Partially paid bill identification.
- Unpaid and cancelled bill analysis.
- Outstanding payment identification.

### Module 6 – SQL Analytics

- Daily appointment analysis.
- Department-wise appointment status.
- Department-wise revenue.
- Monthly successful payment trends.
- Laboratory performance analysis.
- Payment collection by payment mode.
- Inpatient admission analysis.
- Patient revisit analysis.

### Module 7 – Power BI Dashboard

- MySQL database connectivity.
- Analytical view import.
- KPI card development.
- Department-wise comparison.
- Revenue visualisation.
- Pharmacy dispensing visualisation.
- Healthcare operational reporting.

## 10. SQL Implementation

The Member 4 analytics module contains three main SQL scripts.

| SQL File | Purpose |
|---|---|
| patient_journey.sql | Patient journey and operational time analysis |
| reconciliation.sql | Pharmacy and billing/payment reconciliation |
| analytics_queries.sql | Healthcare operational analytics |

The overall database setup also includes:

| SQL File | Purpose |
|---|---|
| create_tables.sql | Creates the relational database tables |
| insert_data.sql | Loads prepared healthcare data |
| views.sql | Creates analytical database views |
| validation_queries.sql | Performs database validation queries |

## 11. Power BI Dashboard

The CarePoint Healthcare Analytics Dashboard was developed using Power BI Desktop.

MySQL was connected using MySQL Connector/NET.

### KPI Cards

The dashboard includes:

1. **Total Patient Visits**
2. **Total Successful Payments**
3. **Total Medicines Dispensed**

### Dashboard Charts

1. **Department-wise Appointments**
2. **Department-wise Revenue**
3. **Prescription-wise Medicine Dispensing**

The dashboard provides a visual representation of selected healthcare operational measures.

## 12. Project Workflow

The overall project workflow follows these steps:

1. Collect synthetic healthcare datasets.
2. Prepare and organise source datasets.
3. Perform data quality handling.
4. Create the MySQL database.
5. Create relational database tables.
6. Load prepared healthcare datasets.
7. Create analytical database views.
8. Integrate related healthcare information.
9. Execute SQL analytics queries.
10. Perform pharmacy reconciliation.
11. Perform billing and payment reconciliation.
12. Analyse patient journeys and operational metrics.
13. Connect MySQL with Power BI.
14. Develop KPI cards and dashboard charts.
15. Perform testing and validation.
16. Prepare project documentation and deliverables.

## 13. Testing and Validation

Testing was carried out across the major project modules.

| Testing Module | Validation Area | Status |
|---|---|---|
| Dataset Processing | Dataset availability and preparation | Completed |
| Data Quality | Data validation and quality handling | Completed |
| Database | Table creation and data loading | Completed |
| Data Integration | Healthcare record integration | Completed |
| Patient Journey | Waiting time and journey analysis | Completed |
| Pharmacy | Dispensing reconciliation | Completed |
| Billing | Payment reconciliation | Completed |
| SQL Analytics | Analytical query development and execution | Completed |
| Power BI | Database connectivity and dashboard | Completed |
| Documentation | Reports and project deliverables | Completed |

For detailed test scenarios, refer to `Overall_Project_Test_Cases.md`.

## 14. Challenges and Solutions

### Challenge 1 – Multiple Healthcare Datasets

Different healthcare operational records needed to be integrated.

**Solution:** Relational database tables and SQL joins were used to connect related information.

### Challenge 2 – Data Quality

Datasets may contain missing values, duplicates, invalid dates, and inconsistent statuses.

**Solution:** Data preparation and quality-handling activities were included in the workflow.

### Challenge 3 – Pharmacy and Billing Reconciliation

Related transactions needed to be compared across different datasets.

**Solution:** SQL queries were developed to compare prescribed and dispensed quantities and bill amounts with successful payments.

### Challenge 4 – Power BI Memory Error

Power BI initially displayed an out-of-memory error when multiple database objects were loaded together.

**Solution:** The required analytical views were loaded individually.

### Challenge 5 – Database Connectivity

MySQL connectivity needed to be configured for Power BI.

**Solution:** MySQL Connector/NET was installed and the database connection was established successfully.

## 15. Project Deliverables

The project deliverables include:

- Prepared healthcare datasets.
- MySQL database structure.
- SQL database creation scripts.
- SQL data insertion scripts.
- Analytical database views.
- Patient journey SQL queries.
- Pharmacy reconciliation queries.
- Billing and payment reconciliation queries.
- Healthcare analytics SQL queries.
- Power BI dashboard.
- Project screenshots.
- Testing documentation.
- Overall project report.
- Technical documentation.

## 16. Repository Structure

The repository is organised to maintain datasets, database scripts, analytics, dashboard files, screenshots, and reports.

```text
Healthcare-Data-Engineering/
│
├── datasets/
│   ├── raw/
│   └── clean/
│
├── database/
│   ├── create_tables.sql
│   ├── insert_data.sql
│   ├── views.sql
│   └── validation_queries.sql
│
├── member4_analytics_dashboard/
│   ├── patient_journey.sql
│   ├── reconciliation.sql
│   ├── analytics_queries.sql
│   ├── healthcare_dashboard.pbix
│   │
│   ├── screenshots/
│   │
│   └── reports/
│       ├── analytics_report.md
│       ├── Overall_Project_Testing_Report.txt
│       └── Overall_Project_Test_Cases.md
│
├── README.md
├── project_report.docx
└── project_report.pdf
```

*Note: The folder structure above represents the intended organisation. Keep the actual filenames and paths consistent with the repository.*

## 17. How to Set Up the Project

### Prerequisites

Install the following tools:

- Python 3
- MySQL Server
- MySQL Workbench
- Power BI Desktop
- MySQL Connector/NET
- Git

### Step 1 – Clone the Repository

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
```

### Step 2 – Navigate to the Project

```bash
cd Healthcare-Data-Engineering
```

### Step 3 – Install Python Dependencies

If a `requirements.txt` file is available:

```bash
pip install -r requirements.txt
```

Otherwise, install the required libraries used by the Python scripts:

```bash
pip install pandas
```

### Step 4 – Set Up MySQL

Open MySQL Workbench and connect to your local MySQL server.

Create the database and execute the SQL scripts in the required order:

1. `create_tables.sql`
2. `insert_data.sql`
3. `views.sql`
4. `validation_queries.sql`

The resulting database is named:

```sql
carepoint_db
```

### Step 5 – Execute Analytics Queries

Open the Member 4 SQL scripts in MySQL Workbench:

- `patient_journey.sql`
- `reconciliation.sql`
- `analytics_queries.sql`

Execute the required queries to obtain healthcare operational analysis.

### Step 6 – Open the Power BI Dashboard

Open:

```text
healthcare_dashboard.pbix
```

Connect to the configured MySQL database if required and refresh the analytical data.

## 18. Future Enhancements

Future versions of CarePoint can include:

- Real-time healthcare data integration.
- Automated data ingestion.
- Advanced data quality monitoring.
- Additional dashboard KPI cards.
- Interactive dashboard filters.
- Predictive appointment and laboratory workload analysis.
- More detailed reconciliation reports.
- Cloud-based data engineering integration.
- Database performance optimisation.
- Enhanced security and access management.

## 19. Team Contribution

The project was developed collaboratively by four team members.

Each member contributed to different areas of the healthcare data engineering workflow, including data preparation, database development, analytical processing, patient journey integration, reconciliation, and dashboard reporting.

The combined contributions resulted in the development of the CarePoint healthcare analytics platform.

## 20. Learning Outcomes

The project provided practical experience in:

- Healthcare dataset handling.
- Python and Pandas.
- Relational database management.
- MySQL database development.
- SQL joins and aggregations.
- Data integration.
- Data quality handling.
- Pharmacy reconciliation.
- Billing and payment reconciliation.
- Operational analytics.
- Power BI dashboard development.
- Git and GitHub collaboration.
- Project documentation and testing.

## 21. Conclusion

CarePoint demonstrates how healthcare operational datasets can be integrated and transformed into meaningful analytical information using data engineering and business intelligence technologies.

The platform combines data preparation, MySQL database management, SQL analytics, transaction reconciliation, patient journey analysis, and Power BI reporting.

The project provides a structured approach to understanding healthcare operational activities and demonstrates the practical importance of integrated data management in the healthcare domain.

**Project Status: COMPLETED**

---

## 22. References

1. Python Documentation – https://docs.python.org/3/
2. Pandas Documentation – https://pandas.pydata.org/docs/
3. MySQL Documentation – https://dev.mysql.com/doc/
4. MySQL Workbench – https://dev.mysql.com/doc/workbench/en/
5. Microsoft Power BI – https://learn.microsoft.com/power-bi/
6. MySQL Connector/NET – https://dev.mysql.com/doc/connector-net/en/
7. Git Documentation – https://git-scm.com/doc/
8. Synthetic healthcare datasets and project materials supplied for the CarePoint hackathon.

---

<p align="center">

**CAREPOINT – HEALTHCARE OPERATIONS & PATIENT JOURNEY INTELLIGENCE PLATFORM**

*Data Engineering | SQL Analytics | Healthcare Intelligence*

</p>
