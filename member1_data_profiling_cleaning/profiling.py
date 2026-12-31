import json
from pathlib import Path
import pandas as pd

REPO_ROOT = Path(__file__).resolve().parent.parent
OUT_DIR = Path(__file__).resolve().parent / "reports"
OUT_DIR.mkdir(parents=True, exist_ok=True)

def find_raw_dir() -> Path:
    for candidate in [
        REPO_ROOT / "datasets" / "raw",
        REPO_ROOT / "datasets" / "Healthcare_Synthetic_Dataset" / "raw",
        REPO_ROOT / "datasets",
        REPO_ROOT / "member1_data_profiling_cleaning" / "data" / "raw",
    ]:
        if (candidate / "patient_master.csv").exists():
            return candidate
    raise FileNotFoundError("Could not locate raw CSVs under datasets/.")

KEYS = {
    "department_master": "department_id",
    "patient_master": "patient_id",
    "appointments": "appointment_id",
    "visits": "visit_id",
    "lab_orders": "lab_order_id",
    "prescriptions": "prescription_id",
    "pharmacy_dispensing": "dispense_id",
    "bills": "bill_id",
    "payments": "payment_id",
    "admissions_discharge": "admission_id",
}

def main():
    raw_dir = find_raw_dir()
    summary = []
    for name, pk in KEYS.items():
        path = raw_dir / f"{name}.csv"
        if not path.exists():
            continue
        df = pd.read_csv(path)
        summary.append({
            "dataset": name,
            "rows": len(df),
            "columns": len(df.columns),
            "null_pct_avg": round(float(df.isna().mean().mean() * 100), 2),
            "exact_duplicates": int(df.duplicated().sum()),
            "distinct_pk": int(df[pk].nunique(dropna=True)) if pk in df.columns else None,
            "null_pk": int(df[pk].isna().sum()) if pk in df.columns else None,
        })

    pd.DataFrame(summary).to_csv(OUT_DIR / "profiling_summary.csv", index=False)
    (OUT_DIR / "profiling_summary.json").write_text(json.dumps(summary, indent=2))
    print(f"Profiled {len(summary)} datasets from {raw_dir} -> {OUT_DIR}")

if __name__ == "__main__":
    main()
    