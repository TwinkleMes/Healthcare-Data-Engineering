import pandas as pd
from etl.transform import transform_dataset

def test_status_standardization():
    df = pd.DataFrame({
        "appointment_id": ["A1", "A2"],
        "status": ["pending", " Cancelled "]
    })
    clean, rejected = transform_dataset(df, "appointments", "appointment_id")
    assert list(clean["status"]) == ["PENDING", "CANCELLED"]
    assert rejected == 0

def test_deduplication_and_null_pk():
    df = pd.DataFrame({
        "patient_id": ["P1", "P1", None, "P2"],
        "city": ["Pune", "Mumbai", "Delhi", "Chennai"]
    })
    clean, rejected = transform_dataset(df, "patient_master", "patient_id")
    assert len(clean) == 2
    assert rejected == 2
    assert clean.loc[clean["patient_id"] == "P1", "city"].iloc[0] == "Mumbai"
