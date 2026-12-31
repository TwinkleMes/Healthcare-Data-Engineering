# 🏥 HEALTHCARE DATA ENGINEERING PROJECT

\<p align="center">   \<strong>An End-to-End Healthcare Data Engineering and Analytics Solution\</strong> \</p>

\<p align="center">   \<img src="[https://img.shields.io/badge/Python-Data%20Processing-blue?logo=python](https://img.shields.io/badge/Python-Data%20Processing-blue?logo=python)" />   \<img src="[https://img.shields.io/badge/MySQL-8.0-orange?logo=mysql](https://img.shields.io/badge/MySQL-8.0-orange?logo=mysql)" />   \<img src="[https://img.shields.io/badge/Power%20BI-Dashboard-yellow?logo=powerbi](https://img.shields.io/badge/Power%20BI-Dashboard-yellow?logo=powerbi)" />   \<img src="[https://img.shields.io/badge/Project-Healthcare-green](https://img.shields.io/badge/Project-Healthcare-green)" /> \</p>

---

## 📌 1. Project Overview

The **Healthcare Data Engineering Project** focuses on building a structured data pipeline to manage, clean, store, process, and analyze healthcare data.

The project uses multiple healthcare datasets, performs data profiling and cleaning, stores the cleaned data in a MySQL relational database, and supports analytics through interactive Power BI dashboards.

The main objective is to transform raw healthcare data into reliable, structured, and analysis-ready information.

## 👥 2. Project Team Members

|  Member  | Name     | Responsibility                    |
| :------: | -------- | --------------------------------- |
| Member 1 | Trisha   | Data Profiling and Cleaning       |
| Member 2 | Kaviya   | MySQL Database and Data Modelling |
| Member 3 | Poojitha | Python ETL Pipeline               |
| Member 4 | Trisha   | Analytics and Power BI Dashboard  |

## 🎯 3. Project Objectives

- Understand and profile raw healthcare datasets.
- Clean and validate healthcare data.
- Handle missing, duplicate, and invalid records.
- Design a relational MySQL database.
- Build a Python-based ETL pipeline.
- Load cleaned data into the MySQL warehouse.
- Perform database and data validation.
- Create dashboards and generate useful healthcare insights.

## 🛠️ 4. Technologies Used

| Technology      | Purpose                                 |
| --------------- | --------------------------------------- |
| Python          | Data processing and ETL                 |
| Pandas          | Data cleaning and transformation        |
| NumPy           | Numerical data operations               |
| MySQL 8.0       | Relational database and data warehouse  |
| MySQL Workbench | Database design and management          |
| SQL             | Table creation, constraints and queries |
| Power BI        | Data visualization and dashboards       |
| GitHub          | Version control and collaboration       |

## 🔄 5. Project Architecture and Workflow

The project follows an end-to-end healthcare data engineering workflow.

```text
              RAW HEALTHCARE DATASETS
                         |
                         v
                  DATA PROFILING
                         |
                         v
              DATA CLEANING AND VALIDATION
                         |
                  +------+------+
                  |             |
                  v             v
             CLEAN DATA    QUARANTINE DATA
                  |
                  v
                PYTHON ETL
                  |
                  v
             MYSQL DATABASE
                  |
                  v
          DATA VALIDATION AND SQL
                  |
                  v
          ANALYTICS AND REPORTING
                  |
                  v
            POWER BI DASHBOARD
                  |
                  v
           HEALTHCARE INSIGHTS
```

## 📂 6. Dataset Description

The project uses 10 healthcare datasets:

| S.No. | Dataset Name             | Description                     |
| :---: | ------------------------ | ------------------------------- |
|   1   | patient_master.csv       | Patient information             |
|   2   | appointments.csv         | Appointment details             |
|   3   | visits.csv               | Patient visit records           |
|   4   | lab_orders.csv           | Laboratory test orders          |
|   5   | prescriptions.csv        | Prescription information        |
|   6   | pharmacy_dispensing.csv  | Medicine dispensing details     |
|   7   | bills.csv                | Healthcare billing information  |
|   8   | payments.csv             | Payment transactions            |
|   9   | admissions_discharge.csv | Admission and discharge details |
|   10  | department_master.csv    | Hospital department information |

## 👨‍💻 7. Project Modules and Responsibilities

### 👤 Member 1 – Data Profiling and Cleaning

**Responsibilities:**

- Analyze raw healthcare datasets.
- Identify missing values, duplicate records and invalid data.
- Perform data profiling and quality checks.
- Clean and standardize healthcare datasets.
- Handle inconsistent data formats.
- Perform patient identity mapping.
- Store cleaned records separately from quarantined records.

**Deliverables:** Profiling reports, cleaning scripts, identity mapping and cleaned datasets.

### 👤 Member 2 – MySQL Database and Data Modelling

**Responsibilities:**

- Design the healthcare relational database.
- Create and manage the `healthcare_db` database.
- Create 10 relational tables.
- Define primary keys and foreign key relationships.
- Implement database constraints.
- Create indexes to improve query performance.
- Import and validate healthcare datasets.
- Prepare the Entity Relationship Diagram (ERD).
- Prepare the database data dictionary.

**Database Tables:**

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

**Deliverables:** SQL scripts, MySQL database, ER diagram, indexes and data dictionary.

### 👤 Member 3 – Python ETL Pipeline

**Responsibilities:**

- Develop the Python ETL process.
- Extract data from cleaned datasets.
- Perform required data transformations.
- Load processed data into the MySQL database.
- Implement incremental data loading.
- Handle processing errors.
- Maintain configuration and logging files.
- Validate data loading operations.

**Deliverables:** Python ETL scripts, configuration files, logging and loading results.

### 👤 Member 4 – Analytics and Dashboard

**Responsibilities:**

- Connect healthcare data to the analytics environment.
- Develop SQL queries for reporting.
- Analyze patient visits and healthcare activities.
- Perform billing and payment analysis.
- Create healthcare dashboards using Power BI.
- Present meaningful insights through charts and KPIs.

**Deliverables:** SQL analytics queries, Power BI dashboard and reporting screenshots.

## 🗄️ 8. Database Design

The project uses a relational MySQL database named `healthcare_db`.

The database contains 10 tables covering:

- Patient details
- Hospital departments
- Appointments
- Patient visits
- Laboratory orders
- Prescriptions
- Pharmacy dispensing
- Billing
- Payments
- Admissions and discharges

**Database Features:**

- Primary keys uniquely identify records.
- Foreign keys establish relationships between tables.
- Constraints maintain data integrity.
- Indexes support efficient data retrieval.
- InnoDB provides transactional storage and foreign key support.

### Database Validation Results

| Validation                   | Result     |
| ---------------------------- | ---------- |
| Database creation            | Successful |
| Total tables                 | 10         |
| Storage engine               | InnoDB     |
| Sample records               | 42         |
| Table structure verification | Completed  |
| Index verification           | Completed  |
| Foreign key verification     | Completed  |

## 📊 9. Power BI Dashboard

The project includes the **CAREPOINT – Healthcare Analytics Dashboard**.

The dashboard presents healthcare information through interactive visualizations.

**Dashboard Components:**

- Total Visits
- Total Successful Payments
- Total Medicines Dispensed
- Department-wise Appointments
- Department-wise Payments
- Prescription-wise Medicine Dispensing

These visualizations help users understand healthcare activities, payment performance, department activity and pharmacy operations.

## 🧪 10. Data Validation and Testing

Data validation and testing are performed to ensure the reliability of the healthcare data pipeline.

**Testing Activities:**

- Record count verification.
- Missing value identification.
- Duplicate record checking.
- Invalid data identification.
- Primary key uniqueness verification.
- Foreign key relationship verification.
- Database table structure validation.
- Storage engine verification.
- Data loading validation.
- Dashboard output verification.

## 📈 11. Expected Project Outcomes

- Clean and structured healthcare datasets.
- A relational MySQL healthcare database.
- A repeatable Python ETL pipeline.
- Validated and analysis-ready data.
- Improved data organization and consistency.
- Interactive healthcare analytics dashboards.
- Useful insights to support healthcare reporting and decision-making.

## ⚙️ 12. How to Run the Project

**Step 1 – Clone the Repository**

```bash
git clone <repository-url>
cd Healthcare-Data-Engineering
```

**Step 2 – Install Python Dependencies**

```bash
pip install -r requirements.txt
```

**Step 3 – Set Up MySQL**

- Install MySQL 8.0 or later.
- Open MySQL Workbench.
- Connect to your local MySQL server.

**Step 4 – Create the Database**

Execute the database creation SQL script.

**Step 5 – Apply Constraints and Indexes**

Execute the constraints and indexes SQL scripts.

**Step 6 – Import Healthcare Datasets**

Import the cleaned CSV files into the corresponding MySQL tables.

**Step 7 – Run the Python ETL Pipeline**

Execute the main Python ETL script according to the project configuration.

**Step 8 – Validate the Database**

Run SQL validation queries to verify the imported records and database relationships.

**Step 9 – Open the Power BI Dashboard**

Open the `.pbix` file in Power BI Desktop to explore healthcare analytics.

*Note: Replace the repository URL and follow the actual SQL script execution order documented by the project team.*

## 🤝 13. Team Collaboration

This project is developed collaboratively, with each team member responsible for a specific module.

GitHub is used for:

- Source-code management.
- Project documentation.
- Sharing SQL and Python scripts.
- Maintaining project files.
- Team collaboration and version control.

## 🚀 14. Future Enhancements

- Automate healthcare data ingestion.
- Implement advanced data quality monitoring.
- Introduce real-time healthcare data processing.
- Improve dashboard functionality.
- Expand healthcare analytical reporting.
- Implement advanced patient journey analysis.

## 📝 15. Conclusion

The **Healthcare Data Engineering Project** demonstrates an end-to-end healthcare data engineering solution covering data profiling, data cleaning, ETL development, relational database design, data validation and analytics.

By integrating Python, MySQL, SQL and Power BI, the project transforms raw healthcare data into structured and meaningful information.

The final goal is to create a reliable healthcare data pipeline that supports efficient data management, reporting and healthcare decision-making.

---

\<p align="center">
&#x20; \<strong>🏥 HEALTHCARE DATA ENGINEERING PROJECT\</strong>
&#x20; \<br/>
&#x20; \<em>Transforming Healthcare Data into Meaningful Insights\</em>
&#x20; \<br/>\<br/>
&#x20; Developed by Team Members 1, 2, 3 and 4.
\</p>
