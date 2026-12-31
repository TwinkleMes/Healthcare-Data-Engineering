# Healthcare Data Engineering Project

## Project Overview

The **Healthcare Data Engineering Project** focuses on building a structured data pipeline to manage, clean, store, and analyse healthcare data.

The project uses multiple healthcare datasets, performs data profiling and cleaning, stores the cleaned data in a MySQL relational database, and supports analytics through dashboards.

The main objective is to transform raw healthcare data into reliable, structured, and analysis-ready information.


Team Members & Responsibilities

Member

Name

Responsibility

Member 1

Trisha

Data Profiling & Cleaning

Member 2

Kaviya

MySQL Database & Data Warehouse

Member 3

Poojitha

Python ETL

Member 4

Trisha

Analytics & Dashboard


## Project Objectives

- Understand and profile raw healthcare datasets.
- Clean and validate healthcare data.
- Handle missing, duplicate, and invalid records.
- Design a relational MySQL database.
- Build a Python-based ETL pipeline.
- Load cleaned data into the MySQL warehouse.
- Create dashboards and generate useful healthcare insights.

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Data processing and ETL |
| Pandas, NumPy | Data cleaning and transformation |
| MySQL 8.0 | Relational database and data warehouse |
| MySQL Workbench | Database design and management |
| SQL | Table creation, constraints and queries |
| Power BI | Data visualisation and dashboards |
| GitHub | Version control and collaboration |

## Project Workflow

The project follows an end-to-end healthcare data engineering workflow.

```text
        Raw Healthcare Datasets
                  |
                  v
          Data Profiling
                  |
                  v
        Data Cleaning and Validation
                  |
          +-------+-------+
          |               |
          v               v
     Clean Dataset    Quarantine Data
          |
          v
       Python ETL
          |
          v
      MySQL Database
          |
          v
   Data Validation and SQL
          |
          v
    Analytics and Reporting
          |
          v
     Power BI Dashboard
          |
          v
    Healthcare Insights
```

## Project Modules and Responsibilities

### Member 1 – Data Profiling and Cleaning

- Analyses the raw healthcare datasets.
- Identifies missing values, duplicate records and invalid data.
- Cleans and standardises the datasets.
- Stores cleaned records separately from quarantined records.

### Member 2 – MySQL Database and Data Modelling

- Designs the healthcare relational database.
- Creates and manages the `healthcare_db` database.
- Creates 10 relational tables.
- Defines primary keys and foreign key relationships.
- Creates indexes to improve query performance.
- Imports and validates the cleaned healthcare data.
- Prepares the Entity Relationship Diagram (ERD) and data dictionary.

**Database tables:**

1. `patient_master`
2. `department_master`
3. `appointments`
4. `visits`
5. `lab_orders`
6. `prescriptions`
7. `pharmacy_dispensing`
8. `bills`
9. `payments`
10. `admissions_discharge`

### Member 3 – Python ETL Pipeline

- Develops the Python ETL process.
- Extracts data from cleaned datasets.
- Performs required transformations.
- Loads processed data into the MySQL database.
- Handles errors and validates data loading.

### Member 4 – Analytics and Dashboard

- Connects the database to the analytics environment.
- Develops SQL queries for reporting.
- Creates healthcare dashboards using Power BI.
- Presents meaningful insights through charts and KPIs.

## Database Design

The project uses a relational MySQL database named `healthcare_db`.

The database contains 10 tables covering patient details, departments, appointments, visits, laboratory orders, prescriptions, pharmacy dispensing, billing, payments, and admissions/discharges.

Primary keys uniquely identify records, while foreign keys establish relationships between tables and maintain referential integrity.

Indexes are created on frequently used columns to support efficient data retrieval.

## Data Validation

Data validation is performed to check:

- Record counts in database tables.
- Primary key uniqueness.
- Foreign key relationships.
- Missing and invalid values.
- Successful data loading.
- Database table structure and storage engine.

## Expected Outcomes

- Clean and structured healthcare datasets.
- A relational MySQL healthcare database.
- An automated or repeatable Python ETL pipeline.
- Validated and analysis-ready data.
- Interactive healthcare analytics dashboards.
- Useful insights to support healthcare reporting and decision-making.

## How to Run the Project

1. Clone the repository:

   ```bash
   git clone <repository-url>
   ```

2. Install the required Python packages:

   ```bash
   pip install -r requirements.txt
   ```

3. Set up MySQL 8.0 or later.

4. Execute the database creation SQL script.

5. Apply the database constraints and indexes.

6. Import or load the cleaned healthcare datasets.

7. Run the Python ETL scripts.

8. Validate the loaded data using SQL queries.

9. Open the Power BI dashboard to explore the analytics.

*Note: Update the repository URL and follow the SQL script execution order documented by the project team.*

## Team Collaboration

This project is developed collaboratively. Each team member is responsible for a specific module, and all modules are integrated to build the complete healthcare data engineering workflow.

GitHub is used for source-code management, collaboration, and project documentation.

## Conclusion

This project demonstrates an end-to-end healthcare data engineering solution, covering data profiling, cleaning, ETL development, relational database design, data validation, and analytics.

The final goal is to create a reliable healthcare data pipeline that converts raw data into structured information for meaningful analysis.

---

**Project:** Healthcare Data Engineering  
**Database:** MySQL  
**Language:** Python and SQL  
**Analytics:** Power BI
