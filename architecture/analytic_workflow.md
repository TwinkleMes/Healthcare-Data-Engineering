analytics workflow follows this architecture:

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
