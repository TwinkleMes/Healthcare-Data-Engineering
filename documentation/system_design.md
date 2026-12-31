# SYSTEM DESIGN

## 1. Introduction

The CarePoint system is designed to integrate healthcare operational datasets and transform them into structured analytical information.

The architecture consists of data sources, data processing, database storage, SQL analytics, reconciliation, and visual reporting.

## 2. System Architecture

```mermaid
flowchart TD
    A["Synthetic Healthcare Datasets"] --> B["Data Preparation"]
    B --> C["Python and Pandas"]
    C --> D["MySQL Database - carepoint_db"]
    D --> E["Relational Healthcare Tables"]
    E --> F["SQL Analytics and Data Integration"]
    F --> G["Patient Journey Analysis"]
    F --> H["Pharmacy Reconciliation"]
    F --> I["Billing and Payment Reconciliation"]
    F --> J["Operational Analytics"]
    G --> K["Analytical Views"]
    H --> K
    I --> K
    J --> K
    K --> L["Power BI Desktop"]
    L --> M["Healthcare Analytics Dashboard"]
    M --> N["KPI Cards and Charts"]
```

## 3. Data Source Layer

The data source layer contains synthetic healthcare datasets representing:

- Patients
- Appointments
- Visits
- Laboratory orders
- Prescriptions
- Pharmacy dispensing
- Bills
- Payments
- Departments
- Admissions and discharges

## 4. Data Processing Layer

Python and Pandas support the preparation and handling of structured healthcare datasets.

This layer prepares data for integration into the relational database.

## 5. Database Layer

MySQL is used to store healthcare operational information.

The `carepoint_db` database contains 11 relational tables that represent different hospital processes.

## 6. Analytics Layer

SQL is used to integrate datasets, calculate operational metrics, and perform reconciliation.

The main analytical areas include:

- Patient journey integration.
- Waiting-time analysis.
- Laboratory turnaround-time analysis.
- Pharmacy dispensing reconciliation.
- Billing and payment reconciliation.
- Department-wise analytics.
- Patient revisit and admission analysis.

## 7. Presentation Layer

Power BI Desktop connects to the analytical views and presents selected healthcare information using KPI cards and charts.

## 8. System Output

The final system provides:

- Structured healthcare database.
- Analytical SQL scripts.
- Patient journey information.
- Pharmacy reconciliation.
- Billing and payment reconciliation.
- Healthcare operational dashboard.
- Project documentation and testing reports.

## 9. Design Considerations

The system uses relational identifiers to connect datasets and SQL aggregations to support analysis across related records.

Synthetic datasets are used for project implementation and demonstration. The platform is intended for operational analytics and not clinical decision-making.
