# HEALTHCARE DATA ENGINEERING PROJECT REPORT

## 1. Introduction

Healthcare organizations generate large amounts of data from patient registrations, appointments, visits, laboratory tests, prescriptions, billing and admissions.

The Healthcare Data Engineering Project aims to collect, clean, integrate, store and analyze healthcare data using modern data engineering technologies.

## 2. Project Objectives

- Collect healthcare datasets from multiple sources.
- Identify and handle missing and duplicate records.
- Perform data cleaning and validation.
- Design a relational MySQL database.
- Develop a Python ETL pipeline.
- Perform healthcare data analysis.
- Create an interactive Power BI dashboard.

## 3. Dataset Description

The project uses 10 healthcare datasets:

| S.No | Dataset |
|---|---|
| 1 | Patient Master |
| 2 | Appointments |
| 3 | Visits |
| 4 | Lab Orders |
| 5 | Prescriptions |
| 6 | Pharmacy Dispensing |
| 7 | Bills |
| 8 | Payments |
| 9 | Admissions and Discharge |
| 10 | Department Master |

## 4. Project Architecture

```text
Raw Healthcare Datasets
          |
          v
Data Profiling and Cleaning
          |
          v
Patient Identity Mapping
          |
          v
MySQL Data Warehouse
          |
          v
Python ETL Pipeline
          |
          v
Data Transformation
          |
          v
Healthcare Analytics
          |
          v
Power BI Dashboard
```

## 5. Team Member Contributions

### Member 1 – Data Profiling and Cleaning

Responsibilities:
- Analyze raw healthcare datasets.
- Identify missing and duplicate records.
- Handle inconsistent data.
- Clean and standardize datasets.
- Perform patient identity mapping.
- Separate clean and quarantined records.

### Member 2 – MySQL Data Warehouse (Kaviya)

Responsibilities:
- Create healthcare_db database.
- Create 10 relational tables.
- Define primary keys and foreign keys.
- Implement database constraints.
- Create indexes.
- Import cleaned CSV datasets.
- Generate healthcare ER diagram.
- Prepare database data dictionary.
- Validate database tables and relationships.

**Database Validation Results:**
- 10 tables successfully created.
- 42 sample records imported.
- All 10 tables use InnoDB.
- Foreign key relationships verified.

### Member 3 – Python ETL Pipeline

Responsibilities:
- Extract healthcare data.
- Transform and validate data.
- Load data into MySQL.
- Implement incremental loading.
- Maintain configuration files.
- Generate execution logs.

### Member 4 – Analytics and Dashboard

Responsibilities:
- Develop healthcare SQL queries.
- Analyze patient journeys.
- Perform billing and payment reconciliation.
- Develop analytics reports.
- Create an interactive Power BI dashboard.

## 6. Database Design

The MySQL database contains the following tables:

1. patient_master
2. department_master
3. appointments
4. visits
5. lab_orders
6. prescriptions
7. pharmacy_dispensing
8. bills
9. payments
10. admissions_discharge

Primary keys uniquely identify records, while foreign keys connect related tables.

Indexes are created to improve query performance.

## 7. Tools and Technologies

| Technology | Purpose |
|---|---|
| Python | ETL processing |
| Pandas | Data cleaning |
| MySQL 8.0 | Database warehouse |
| MySQL Workbench | Database design |
| SQL | Data management |
| Power BI | Dashboard and visualization |
| GitHub | Project collaboration |

## 8. Testing and Validation

The following testing activities are included:

- Missing value validation.
- Duplicate record checking.
- Data type validation.
- Primary key verification.
- Foreign key verification.
- Database table verification.
- Record count validation.
- ETL pipeline testing.
- Dashboard validation.

## 9. Project Results

The Member 2 database implementation was validated with:

- 10 relational tables.
- 42 sample records.
- InnoDB storage engine across all tables.
- Database relationships and indexes.

The overall project is designed to integrate cleaned healthcare information, automate data processing and support analytics.

## 10. Challenges

- Handling inconsistent healthcare data.
- Maintaining unique patient identities.
- Managing relationships between multiple tables.
- Ensuring data quality during ETL.
- Validating imported records.

## 11. Conclusion

The Healthcare Data Engineering Project demonstrates how healthcare data can be transformed into structured and useful information.

By combining data cleaning, MySQL database design, Python ETL and Power BI analytics, the project establishes an integrated healthcare data engineering workflow.

## 12. Future Enhancements

- Automate data ingestion.
- Implement advanced data quality monitoring.
- Add real-time healthcare data processing.
- Improve dashboard functionality.
- Expand analytical reporting.

## 13. Team Information

**Project Name:** Healthcare Data Engineering

**Team Members:**
- Member 1 – Data Profiling and Cleaning
- Member 2 – MySQL Data Warehouse (Kaviya)
- Member 3 – Python ETL
- Member 4 – Analytics and Dashboard

**Repository:** Healthcare Data Engineering Project
