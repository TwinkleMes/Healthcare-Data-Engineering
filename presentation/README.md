# Healthcare Data Engineering Project

## Project Overview
The Healthcare Data Engineering Project focuses on collecting, cleaning, storing, processing and analyzing healthcare data using Python, MySQL and Power BI.

The project integrates multiple healthcare datasets into a structured data warehouse to support healthcare reporting and analytics.

## Project Objectives
- Clean and validate healthcare datasets.
- Design a relational MySQL database.
- Develop a Python ETL pipeline.
- Perform healthcare data analysis.
- Build an interactive Power BI dashboard.

## Dataset Description

The project uses 10 common healthcare datasets:

1. patient_master.csv
2. appointments.csv
3. visits.csv
4. lab_orders.csv
5. prescriptions.csv
6. pharmacy_dispensing.csv
7. bills.csv
8. payments.csv
9. admissions_discharge.csv
10. department_master.csv

## Project Architecture

```text
Raw Healthcare Datasets
          |
          v
Data Profiling and Cleaning
          |
          v
Identity Mapping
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

## Team Member Responsibilities

### Member 1 – Data Profiling and Cleaning
- Data profiling
- Missing value identification
- Duplicate removal
- Data standardization
- Patient identity mapping

### Member 2 – MySQL Data Warehouse (Kaviya)
- Database creation
- Creation of 10 relational tables
- Primary key and foreign key implementation
- Database constraints
- Index creation
- CSV data import
- Healthcare ER diagram
- Database validation

### Member 3 – Python ETL
- Data extraction
- Data transformation
- Data loading
- Incremental loading
- Logging and configuration

### Member 4 – Analytics and Dashboard
- Healthcare SQL queries
- Patient journey analysis
- Billing and payment reconciliation
- Power BI dashboard development

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | ETL processing |
| Pandas | Data cleaning |
| MySQL 8.0 | Database warehouse |
| MySQL Workbench | Database modelling |
| SQL | Database operations |
| Power BI | Data visualization |
| GitHub | Version control |

## Database Validation

- Total tables created: 10
- Storage engine: InnoDB
- Sample records: 42
- Primary and foreign key relationships implemented.
- Database table counts verified.

## Testing

- Data quality validation
- Duplicate record checks
- Missing value checks
- Database constraint validation
- Table count verification
- ETL testing
- Dashboard testing

## Expected Project Outcomes

- Structured healthcare database.
- Improved healthcare data quality.
- Integrated data processing workflow.
- Reliable healthcare analytics.
- Interactive reporting dashboard.

## Conclusion

This project demonstrates an end-to-end healthcare data engineering workflow by integrating data cleaning, MySQL database design, Python ETL processing and Power BI analytics.

## Team Project

Healthcare Data Engineering Project

**Team Members:** Member 1, Member 2, Member 3 and Member 4.
