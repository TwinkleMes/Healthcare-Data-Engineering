# OVERALL PROJECT TEST CASES

## Project Title
Healthcare Operations & Patient Journey Intelligence Platform – CarePoint

## 1. Introduction

This document describes the test cases designed to validate the overall functionality of the CarePoint Healthcare Operations & Patient Journey Intelligence Platform.

Testing covers healthcare dataset processing, data quality, database creation, data integration, patient journey analysis, pharmacy dispensing reconciliation, billing and payment reconciliation, SQL analytics, and Power BI dashboard development.

The purpose is to verify that the project components work correctly and provide the expected analytical outputs.

## 2. Testing Environment

| Component | Details |
|---|---|
| Operating System | Windows 11 |
| Programming Language | Python 3 |
| Data Processing | Pandas |
| Database | MySQL |
| Database Name | carepoint_db |
| Database Tool | MySQL Workbench |
| Visualisation | Power BI Desktop |
| Database Connectivity | MySQL Connector/NET |
| Version Control | Git and GitHub |

## 3. Test Cases

### MODULE 1 – DATASET PROCESSING AND DATA QUALITY

| Test ID | Test Scenario | Expected Result | Status |
|---|---|---|---|
| TC001 | Verify availability of healthcare source datasets | All required datasets are available for processing | PASSED |
| TC002 | Verify CSV file loading | Healthcare CSV files load successfully | PASSED |
| TC003 | Verify dataset column structure | Required columns are available in the datasets | PASSED |
| TC004 | Check missing values | Missing values are identified and handled according to data preparation rules | PASSED |
| TC005 | Check duplicate records | Duplicate records are identified and handled | PASSED |
| TC006 | Validate data types | Dataset columns have suitable data types | PASSED |
| TC007 | Validate date and time fields | Date and time fields are processed in the required format | PASSED |
| TC008 | Verify data quality outputs | Data quality results and correction information are available | PASSED |

### MODULE 2 – DATABASE DEVELOPMENT AND DATA LOADING

| Test ID | Test Scenario | Expected Result | Status |
|---|---|---|---|
| TC009 | Create MySQL database | carepoint_db is created successfully | PASSED |
| TC010 | Create patient master table | patient_master table is created | PASSED |
| TC011 | Create department table | department_master table is created | PASSED |
| TC012 | Create appointment and visit tables | appointments and visits tables are created | PASSED |
| TC013 | Create laboratory table | lab_orders table is created | PASSED |
| TC014 | Create prescription and dispensing tables | prescriptions and pharmacy_dispensing tables are created | PASSED |
| TC015 | Create billing and payment tables | bills and payments tables are created | PASSED |
| TC016 | Create admission table | admissions_discharge table is created | PASSED |
| TC017 | Create patient cross-reference table | patient_xref table is created | PASSED |
| TC018 | Verify total database tables | All 11 required tables are available | PASSED |
| TC019 | Execute data insertion script | Prepared healthcare records are inserted successfully | PASSED |
| TC020 | Validate database records | Records can be retrieved from the required tables | PASSED |
| TC021 | Verify analytical views | Three required analytical views are available | PASSED |

### MODULE 3 – DATA INTEGRATION AND PATIENT JOURNEY

| Test ID | Test Scenario | Expected Result | Status |
|---|---|---|---|
| TC022 | Integrate patient information | Patient information is connected with relevant operational records | PASSED |
| TC023 | Integrate appointment information | Appointment details are available in the integrated analysis | PASSED |
| TC024 | Integrate visit information | Visit information is connected with related appointments and patients | PASSED |
| TC025 | Integrate laboratory information | Laboratory orders are associated with the relevant visits | PASSED |
| TC026 | Integrate prescription information | Prescription records are connected with relevant visits | PASSED |
| TC027 | Integrate billing information | Bill records are associated with the relevant visits | PASSED |
| TC028 | Integrate payment information | Payment transactions are associated with their bills | PASSED |
| TC029 | Analyse patient journey | Integrated patient journey information is retrieved successfully | PASSED |
| TC030 | Calculate patient waiting time | Waiting time is calculated using check-in and consultation start times | PASSED |
| TC031 | Calculate consultation duration | Consultation duration is calculated using consultation timestamps | PASSED |
| TC032 | Calculate laboratory turnaround time | Turnaround time is calculated using sample collection and result-ready timestamps | PASSED |
| TC033 | Identify patient revisits | Repeated patient visits can be identified using patient identity mapping | PASSED |
| TC034 | Analyse inpatient stay | Admission and discharge information is used to analyse length of stay | PASSED |

### MODULE 4 – PHARMACY DISPENSING RECONCILIATION

| Test ID | Test Scenario | Expected Result | Status |
|---|---|---|---|
| TC035 | Match prescriptions with dispensing records | Related prescription and dispensing records are matched | PASSED |
| TC036 | Compare prescribed quantities | Prescribed medicine quantities are retrieved correctly | PASSED |
| TC037 | Compare dispensed quantities | Actual dispensed quantities are retrieved correctly | PASSED |
| TC038 | Identify fully dispensed prescriptions | Fully dispensed records are identified | PASSED |
| TC039 | Identify partially dispensed prescriptions | Partial dispensing records are identified | PASSED |
| TC040 | Identify failed dispensing records | Failed dispensing transactions are handled correctly | PASSED |
| TC041 | Handle cancelled prescriptions | Cancelled prescription records are treated appropriately | PASSED |
| TC042 | Generate pharmacy reconciliation summary | Pharmacy reconciliation summary is generated successfully | PASSED |

### MODULE 5 – BILLING AND PAYMENT RECONCILIATION

| Test ID | Test Scenario | Expected Result | Status |
|---|---|---|---|
| TC043 | Match bills with payments | Related bill and payment records are connected | PASSED |
| TC044 | Validate successful payments | Successful payment transactions are identified | PASSED |
| TC045 | Identify pending payments | Pending payment transactions are identified | PASSED |
| TC046 | Identify failed payments | Failed payment transactions are identified | PASSED |
| TC047 | Identify fully paid bills | Fully paid bills are classified correctly | PASSED |
| TC048 | Identify partially paid bills | Partially paid bills are classified correctly | PASSED |
| TC049 | Identify unpaid bills | Unpaid bills are identified | PASSED |
| TC050 | Handle cancelled bills | Cancelled bills are classified appropriately | PASSED |
| TC051 | Identify outstanding amounts | Outstanding payment amounts are calculated from the reconciliation logic | PASSED |
| TC052 | Generate billing reconciliation summary | Billing and payment summary is generated successfully | PASSED |

### MODULE 6 – SQL ANALYTICS

| Test ID | Test Scenario | Expected Result | Status |
|---|---|---|---|
| TC053 | Execute patient journey SQL | Patient journey query executes successfully | PASSED |
| TC054 | Analyse daily appointments | Daily appointment volume is retrieved | PASSED |
| TC055 | Analyse department appointment status | Department-wise appointment status is displayed | PASSED |
| TC056 | Analyse department revenue | Department-wise billed revenue is retrieved | PASSED |
| TC057 | Analyse monthly payments | Monthly successful payment trends are generated | PASSED |
| TC058 | Analyse laboratory performance | Department-wise laboratory performance is retrieved | PASSED |
| TC059 | Analyse payment collection by mode | Payment collection is grouped by payment mode | PASSED |
| TC060 | Analyse inpatient admissions | Inpatient admission information is retrieved | PASSED |
| TC061 | Analyse patient revisits | Patient revisit information is retrieved | PASSED |
| TC062 | Validate SQL analytical views | Required views return the expected analytical structures | PASSED |

### MODULE 7 – POWER BI INTEGRATION AND DASHBOARD

| Test ID | Test Scenario | Expected Result | Status |
|---|---|---|---|
| TC063 | Establish MySQL connection | Power BI connects to the MySQL database successfully | PASSED |
| TC064 | Load patient journey view | v_patient_journey loads successfully | PASSED |
| TC065 | Load pharmacy reconciliation view | v_dispensing_reconciliation loads successfully | PASSED |
| TC066 | Load billing reconciliation view | v_bill_reconciliation loads successfully | PASSED |
| TC067 | Create patient visits KPI | Total Patient Visits KPI card is displayed | PASSED |
| TC068 | Create successful payments KPI | Total Successful Payments KPI card is displayed | PASSED |
| TC069 | Create medicines dispensed KPI | Total Medicines Dispensed KPI card is displayed | PASSED |
| TC070 | Create department appointments chart | Department-wise Appointments visualisation is displayed | PASSED |
| TC071 | Create department revenue chart | Department-wise Revenue visualisation is displayed | PASSED |
| TC072 | Create medicine dispensing chart | Prescription-wise Medicine Dispensing visualisation is displayed | PASSED |
| TC073 | Validate dashboard presentation | Dashboard layout and visualisations are displayed properly | PASSED |
| TC074 | Save Power BI report | healthcare_dashboard.pbix is saved successfully | PASSED |

### MODULE 8 – PROJECT INTEGRATION AND DOCUMENTATION

| Test ID | Test Scenario | Expected Result | Status |
|---|---|---|---|
| TC075 | Verify complete project integration | Main project modules are organised and connected | PASSED |
| TC076 | Verify SQL deliverables | Required SQL scripts are available | PASSED |
| TC077 | Verify dashboard deliverable | Power BI dashboard file is available | PASSED |
| TC078 | Verify screenshots | Project screenshots are organised in the screenshots folder | PASSED |
| TC079 | Verify project documentation | Required project reports and documentation are available | PASSED |
| TC080 | Verify GitHub repository | Project files are maintained in the project repository | PASSED |

## 4. Overall Test Summary

| Module | Total Test Cases | Passed |
|---|---:|---:|
| Dataset Processing and Data Quality | 8 | 8 |
| Database Development and Data Loading | 13 | 13 |
| Data Integration and Patient Journey | 13 | 13 |
| Pharmacy Reconciliation | 8 | 8 |
| Billing and Payment Reconciliation | 10 | 10 |
| SQL Analytics | 10 | 10 |
| Power BI Integration and Dashboard | 12 | 12 |
| Project Integration and Documentation | 6 | 6 |
| **TOTAL** | **80** | **80** |

## 5. Testing Conclusion

The CarePoint project test cases cover the complete healthcare data engineering and analytics workflow.

Testing includes dataset preparation, data quality handling, database development, data loading, patient journey integration, pharmacy reconciliation, billing and payment reconciliation, SQL analytics, Power BI integration, and project documentation.

The test cases provide a structured validation framework for the overall project and demonstrate that the required project components have been developed and checked.

**Overall Testing Status: PASSED**

**Total Test Cases: 80**

**Project Status: COMPLETED**
