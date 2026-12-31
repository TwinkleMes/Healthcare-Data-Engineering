import pandas as pd
from typing import Tuple, List
from etl.logger_utils import get_logger

logger = get_logger("ETL.Transform")

STATUS_COLUMNS = {
    "status", "visit_status", "discharge_status",
    "lab_status", "prescription_status", "dispense_status",
    "bill_status", "payment_status"
}

def transform_dataset(
    df: pd.DataFrame,
    table_name: str,
    primary_key: str,
    date_cols: List[str] = None,
    numeric_cols: List[str] = None,
) -> Tuple[pd.DataFrame, int]:
    """
    Clean, standardize, deduplicate, and validate a healthcare dataset.
    Returns (cleaned_df, rejected_count).
    """
    if df.empty:
        return df, 0

    initial_count = len(df)
    clean_df = df.copy()

    # 1. Strip whitespace from string columns
    for col in clean_df.select_dtypes(include="object").columns:
        clean_df[col] = clean_df[col].astype(str).str.strip()
        clean_df[col] = clean_df[col].replace({"nan": None, "None": None, "": None})

    # 2. Standardize status columns to UPPERCASE
    for col in clean_df.columns:
        if col in STATUS_COLUMNS:
            clean_df[col] = clean_df[col].apply(lambda x: x.upper() if isinstance(x, str) else x)

    # 3. Parse date/datetime columns
    for col in (date_cols or []):
        if col in clean_df.columns:
            clean_df[col] = pd.to_datetime(clean_df[col], errors="coerce")

    # 4. Coerce numeric columns
    for col in (numeric_cols or []):
        if col in clean_df.columns:
            clean_df[col] = pd.to_numeric(clean_df[col], errors="coerce")

    # 5. Drop rows with NULL primary key
    null_pk_mask = clean_df[primary_key].isna()
    null_pk_count = int(null_pk_mask.sum())
    clean_df = clean_df[~null_pk_mask]

    # 6. Deduplicate on primary key (keep latest record)
    before_dedup = len(clean_df)
    clean_df = clean_df.drop_duplicates(subset=[primary_key], keep="last")
    dup_count = before_dedup - len(clean_df)

    rejected = null_pk_count + dup_count
    logger.info(
        f"Transformed {table_name}: in={initial_count}, out={len(clean_df)}, "
        f"null_pk_dropped={null_pk_count}, duplicates_removed={dup_count}"
    )
    return clean_df, rejected
