import os
from config.db_config import get_mysql_connection, RAW_DATA_DIR
from etl.extract import extract_csv
from etl.transform import transform_dataset
from etl.load import log_etl_run_start, log_etl_run_end, upsert_dataframe_mysql
from etl.logger_utils import get_logger

logger = get_logger("ETL.FullLoad")

# Ordered by foreign key dependency
TABLES_CONFIG = [
    ("department_master", "department_master.csv", "department_id", [], ["active_flag"], None),
    ("patient_master", "patient_master.csv", "patient_id", ["dob", "registration_date", "updated_at"], [], "updated_at"),
    ("appointments", "appointments.csv", "appointment_id", ["appointment_datetime"], [], "appointment_datetime"),
    ("visits", "visits.csv", "visit_id", ["checkin_time", "consultation_start", "consultation_end"], [], "checkin_time"),
    ("admissions_discharge", "admissions_discharge.csv", "admission_id", ["admitted_at", "discharged_at"], [], "admitted_at"),
    ("lab_orders", "lab_orders.csv", "lab_order_id", ["ordered_at", "sample_collected_at", "result_ready_at"], [], "ordered_at"),
    ("prescriptions", "prescriptions.csv", "prescription_id", ["prescribed_at"], ["prescribed_quantity"], "prescribed_at"),
    ("pharmacy_dispensing", "pharmacy_dispensing.csv", "dispense_id", ["dispensed_at"], ["dispensed_quantity"], "dispensed_at"),
    ("bills", "bills.csv", "bill_id", ["bill_date"], ["consultation_charge", "lab_charge", "pharmacy_charge", "discount", "net_amount"], "bill_date"),
    ("payments", "payments.csv", "payment_id", ["payment_datetime"], ["amount"], "payment_datetime"),
]

def run_full_load():
    conn = get_mysql_connection()
    logger.info("=== STARTING FULL ETL LOAD PIPELINE ===")
    try:
        for table, csv_file, pk, date_cols, num_cols, wm_col in TABLES_CONFIG:
            run_id = log_etl_run_start(conn, "healthcare_full_load", table, "FULL", wm_col)
            try:
                file_path = os.path.join(RAW_DATA_DIR, csv_file)
                raw_df = extract_csv(file_path)
                clean_df, rejected = transform_dataset(raw_df, table, pk, date_cols, num_cols)
                loaded = upsert_dataframe_mysql(conn, clean_df, table, pk)

                max_wm = None
                if wm_col and wm_col in clean_df.columns and not clean_df[wm_col].isna().all():
                    max_wm = str(clean_df[wm_col].max())

                log_etl_run_end(
                    conn, run_id, "SUCCESS",
                    extracted=len(raw_df), transformed=len(clean_df),
                    loaded=loaded, rejected=rejected, last_watermark=max_wm
                )
            except Exception as e:
                logger.exception(f"Error loading {table}: {e}")
                log_etl_run_end(conn, run_id, "FAILED", error_message=str(e))
    finally:
        conn.close()
        logger.info("=== FINISHED FULL ETL LOAD PIPELINE ===")

if __name__ == "__main__":
    run_full_load()
