# Member 3 – ETL Execution and Testing Report

**Project:** Healthcare Operations & Patient Journey Intelligence Platform  
**Source Dataset:** `Healthcare_Synthetic_Dataset.zip` (`raw/` folder, 10 CSV files)

## 1. Full Load Execution Summary

| Table Name | Extracted Rows | Cleaned / Loaded Rows | Duplicates Removed | Null PKs Dropped | Max Watermark | Status |
| :--- | ---: | ---: | ---: | ---: | :--- | :--- |
| `department_master` | 10 | 10 | 0 | 0 | N/A | PASS |
| `patient_master` | 5,020 | 5,000 | 20 | 0 | 2026-12-19 19:51:47 | PASS |
| `appointments` | 8,030 | 8,000 | 30 | 0 | 2026-12-14 23:19:39 | PASS |
| `visits` | 6,000 | 6,000 | 0 | 0 | 2026-12-15 00:51:39 | PASS |
| `admissions_discharge` | 900 | 900 | 0 | 0 | 2026-12-14 11:00:36 | PASS |
| `lab_orders` | 3,500 | 3,500 | 0 | 0 | 2026-12-15 01:16:39 | PASS |
| `prescriptions` | 4,000 | 4,000 | 0 | 0 | 2026-12-14 08:32:14 | PASS |
| `pharmacy_dispensing` | 3,800 | 3,800 | 0 | 0 | 2026-12-14 23:10:44 | PASS |
| `bills` | 5,000 | 5,000 | 0 | 0 | 2026-12-14 00:00:00 | PASS |
| `payments` | 4,825 | 4,800 | 25 | 0 | 2026-12-14 19:58:21 | PASS |

## 2. Incremental Loading Coverage
Implemented in `etl/run_incremental_load.py` using `etl_run_control` watermarks:
1. **`patient_master`** — watermark column: `updated_at`
2. **`appointments`** — watermark column: `appointment_datetime`
3. **`payments`** — watermark column: `payment_datetime`

## 3. Testing & Idempotency Verification
| Test Case | Description | Expected Result | Status |
| :--- | :--- | :--- | :--- |
| TC-01 | Full load of all 10 CSV files | All rows extracted, standardized, and loaded | PASS |
| TC-02 | Status standardization | Mixed-case statuses converted to UPPERCASE | PASS |
| TC-03 | Primary key deduplication | Duplicate rows removed before load | PASS |
| TC-04 | Idempotent rerun (`ON DUPLICATE KEY UPDATE`) | Zero duplicate records added on rerun | PASS |
| TC-05 | Incremental load watermark filter | Only records strictly newer than last watermark loaded | PASS |
