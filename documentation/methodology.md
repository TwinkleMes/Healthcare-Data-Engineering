# METHODOLOGY

## 1. Project Approach

The CarePoint project follows a structured data engineering methodology to process healthcare datasets and generate operational analytics.

The methodology consists of the following stages:

1. Dataset collection
2. Data preparation
3. Data quality handling
4. Database development
5. Data integration
6. SQL analytics
7. Reconciliation
8. Dashboard development
9. Testing and validation

## 2. Dataset Collection

Synthetic healthcare datasets were used as the input source.

The datasets contain information about patients, appointments, visits, laboratory orders, prescriptions, pharmacy dispensing, bills, payments, and admissions.

## 3. Data Preparation

The source datasets were prepared for database loading. Data preparation focused on organising records, handling data inconsistencies, and maintaining suitable structures for further processing.

Python and Pandas were used as part of the data processing workflow.

## 4. Database Development

MySQL was selected as the relational database management system.

A database named `carepoint_db` was created to store the healthcare datasets in separate related tables.

## 5. Data Integration

The related datasets were connected using identifiers such as patient IDs, appointment IDs, visit IDs, prescription IDs, and bill IDs.

This enabled the integration of information across different healthcare operational processes.

## 6. SQL Analytics

SQL queries were developed to analyse patient journeys, appointments, waiting time, laboratory turnaround time, pharmacy dispensing, billing, payments, and department performance.

Analytical views were created to provide structured datasets for reporting.

## 7. Reconciliation

Pharmacy dispensing reconciliation was performed by comparing prescribed quantities with dispensed quantities.

Billing and payment reconciliation was performed by comparing bill information with successful payment transactions.

## 8. Dashboard Development

Power BI Desktop was connected to the MySQL analytical views.

KPI cards and charts were developed to present selected healthcare operational measures.

## 9. Testing and Validation

Database creation, data insertion, SQL execution, analytical views, reconciliation operations, database connectivity, and dashboard components were checked during project development.

## 10. Final Output

The methodology resulted in an integrated healthcare analytics database, SQL analytical scripts, reconciliation outputs, and a Power BI dashboard.
