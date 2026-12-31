# Member 3 – Python ETL Pipeline

End-to-end Python ETL pipeline for the **Healthcare Operations & Patient Journey Intelligence Platform**, using the shared `Healthcare_Synthetic_Dataset/raw/` CSV files and loading into MySQL (`healthcare_dw`).

## Folder Structure
```text
member3_python_etl/
├── config/db_config.py               # MySQL connection configuration
├── etl/
│   ├── extract.py                    # CSV extraction + incremental watermark filter
│   ├── transform.py                  # Cleaning, status standardization, deduplication
│   ├── load.py                       # Idempotent MySQL upsert + etl_run_control logging
│   ├── logger_utils.py               # File & console logging
│   ├── run_full_load.py              # Full load orchestration (all 10 datasets)
│   └── run_incremental_load.py       # Incremental load (patient_master, appointments, payments)
├── sql/schema_and_control.sql        # MySQL DDL for all 10 tables + etl_run_control
├── tests/test_etl_pipeline.py        # Unit tests for transform & deduplication
├── logs/etl_execution.log            # Captured execution log
├── reports/ETL_Execution_and_Testing_Report.md
├── screenshots/                      # Place execution screenshots here
└── requirements.txt
```

## Quick Start
```bash
pip install -r requirements.txt
mysql -u root -p < sql/schema_and_control.sql
python -m etl.run_full_load
python -m etl.run_incremental_load
pytest tests/
```

## Key Features
- **Full & Incremental Loading:** Full load for all 10 tables; incremental watermark loading for `patient_master` (`updated_at`), `appointments` (`appointment_datetime`), and `payments` (`payment_datetime`).
- **Idempotency:** Uses `INSERT ... ON DUPLICATE KEY UPDATE` on primary keys so pipeline reruns never insert duplicate records.
- **Run-Control & Observability:** Tracks every run in `etl_run_control` with timestamps, counts, watermark, status, and error details, plus structured file logging.
