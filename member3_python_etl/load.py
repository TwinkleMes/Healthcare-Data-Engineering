from datetime import datetime
import pandas as pd
from typing import Optional
from etl.logger_utils import get_logger

logger = get_logger("ETL.Load")

def get_last_watermark(conn, table_name: str) -> Optional[str]:
    cursor = conn.cursor()
    query = """
        SELECT MAX(last_watermark_value)
        FROM etl_run_control
        WHERE table_name = %s AND status = 'SUCCESS'
    """
    cursor.execute(query, (table_name,))
    row = cursor.fetchone()
    cursor.close()
    if row and row[0]:
        return str(row[0])
    return None

def log_etl_run_start(conn, pipeline_name: str, table_name: str, load_type: str, watermark_col: Optional[str]) -> int:
    cursor = conn.cursor()
    query = """
        INSERT INTO etl_run_control
        (pipeline_name, table_name, load_type, status, watermark_column, started_at)
        VALUES (%s, %s, %s, 'RUNNING', %s, %s)
    """
    cursor.execute(query, (pipeline_name, table_name, load_type, watermark_col, datetime.now()))
    conn.commit()
    run_id = cursor.lastrowid
    cursor.close()
    return run_id

def log_etl_run_end(
    conn,
    run_id: int,
    status: str,
    extracted: int = 0,
    transformed: int = 0,
    loaded: int = 0,
    rejected: int = 0,
    last_watermark: Optional[str] = None,
    error_message: Optional[str] = None,
):
    cursor = conn.cursor()
    query = """
        UPDATE etl_run_control
        SET status=%s, records_extracted=%s, records_transformed=%s,
            records_loaded=%s, records_rejected=%s, last_watermark_value=%s,
            ended_at=%s, error_message=%s
        WHERE run_id=%s
    """
    cursor.execute(query, (
        status, extracted, transformed, loaded, rejected,
        last_watermark, datetime.now(), error_message, run_id
    ))
    conn.commit()
    cursor.close()

def upsert_dataframe_mysql(conn, df: pd.DataFrame, table_name: str, primary_key: str) -> int:
    """Idempotent upsert using INSERT ... ON DUPLICATE KEY UPDATE."""
    if df.empty:
        return 0

    cols = list(df.columns)
    col_names = ", ".join(f"`{c}`" for c in cols)
    placeholders = ", ".join(["%s"] * len(cols))
    update_clause = ", ".join(f"`{c}` = VALUES(`{c}`)" for c in cols if c != primary_key)

    sql = f"""
        INSERT INTO `{table_name}` ({col_names})
        VALUES ({placeholders})
        ON DUPLICATE KEY UPDATE {update_clause}
    """

    def _clean_val(v):
        if pd.isna(v):
            return None
        if isinstance(v, pd.Timestamp):
            return v.to_pydatetime()
        return v

    records = [tuple(_clean_val(v) for v in row) for row in df.itertuples(index=False, name=None)]

    cursor = conn.cursor()
    cursor.executemany(sql, records)
    conn.commit()
    cursor.close()
    logger.info(f"Upserted {len(records)} rows into MySQL table `{table_name}`")
    return len(records)
