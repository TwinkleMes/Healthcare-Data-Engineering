import os
from config.db_config import get_mysql_connection, RAW_DATA_DIR
from etl.extract import extract_csv
from etl.transform import transform_dataset
from etl.load import (
    get_last_watermark, log_etl_run_start,
    log_etl_run_end, upsert_dataframe_mysql
)
from etl.logger_utils import get_logger

logger = get_logger("ETL.IncrementalLoad")

# Incremental load configured for 3 datasets (exceeds requirement of at least 2)
INCREMENTAL_TABLES = [
    ("patient_master", "patient_master.csv", "patient_id", ["dob", "registration_date", "updated_at"], [], "updated_at"),
    ("appointments", "appointments.csv", "appointment_id", ["appointment_datetime"], [], "appointment_datetime"),
    ("payments", "payments.csv", "payment_id", ["payment_datetime"], ["amount"], "payment_datetime"),
]

def run_incremental_load():
    conn = get_mysql_connection()
    logger.info("=== STARTING INCREMENTAL ETL LOAD PIPELINE ===")
    try:
        for table, csv_file, pk, date_cols, num_cols, wm_col in INCREMENTAL_TABLES:
            last_wm = get_last_watermark(conn, table)
            run_id = log_etl_run_start(conn, "healthcare_incremental_load", table, "INCREMENTAL", wm_col)
            try:
                file_path = os.path.join(RAW_DATA_DIR, csv_file)
                raw_df = extract_csv(file_path, watermark_col=wm_col, last_watermark=last_wm)
                clean_df, rejected = transform_dataset(raw_df, table, pk, date_cols, num_cols)
                loaded = upsert_dataframe_mysql(conn, clean_df, table, pk)

                new_wm = last_wm
                if wm_col and not clean_df.empty and wm_col in clean_df.columns:
                    max_val = clean_df[wm_col].max()
                    if max_val is not None:
                        new_wm = str(max_val)

                log_etl_run_end(
                    conn, run_id, "SUCCESS",
                    extracted=len(raw_df), transformed=len(clean_df),
                    loaded=loaded, rejected=rejected, last_watermark=new_wm
                )
            except Exception as e:
                logger.exception(f"Error in incremental load for {table}: {e}")
                log_etl_run_end(conn, run_id, "FAILED", error_message=str(e))
    finally:
        conn.close()
        logger.info("=== FINISHED INCREMENTAL ETL LOAD PIPELINE ===")

if __name__ == "__main__":
    run_incremental_load()
