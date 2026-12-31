import os
import pandas as pd
from typing import Optional
from etl.logger_utils import get_logger

logger = get_logger("ETL.Extract")

def extract_csv(
    file_path: str,
    watermark_col: Optional[str] = None,
    last_watermark: Optional[str] = None,
) -> pd.DataFrame:
    """Extract data from a CSV file with optional incremental watermark filtering."""
    if not os.path.exists(file_path):
        raise FileNotFoundError(f"Source file not found: {file_path}")

    df = pd.read_csv(file_path)
    total_rows = len(df)

    if watermark_col and last_watermark and watermark_col in df.columns:
        df[watermark_col] = pd.to_datetime(df[watermark_col], errors="coerce")
        wm_dt = pd.to_datetime(last_watermark)
        df = df[df[watermark_col] > wm_dt].copy()
        logger.info(
            f"Extracted {len(df)}/{total_rows} incremental rows from {os.path.basename(file_path)} "
            f"(filter: {watermark_col} > {last_watermark})"
        )
    else:
        logger.info(f"Extracted {total_rows} rows (FULL) from {os.path.basename(file_path)}")

    return df
