import json
from pathlib import Path
import pandas as pd

REPO_ROOT = Path(__file__).resolve().parent.parent
MOD_DIR = Path(__file__).resolve().parent
CLEAN_DIR = MOD_DIR / "data" / "clean"
QUAR_DIR = MOD_DIR / "data" / "quarantine"
IDENT_DIR = MOD_DIR / "data" / "identity"
REP_DIR = MOD_DIR / "reports"

for d in (CLEAN_DIR, QUAR_DIR, REP_DIR):
    d.mkdir(parents=True, exist_ok=True)

def find_raw_dir() -> Path:
    for candidate in [
        REPO_ROOT / "datasets" / "raw",
        REPO_ROOT / "datasets" / "Healthcare_Synthetic_Dataset" / "raw",
        REPO_ROOT / "datasets",
        MOD_DIR / "data" / "raw",
    ]:
        if (candidate / "patient_master.csv").exists():
            return candidate
    raise FileNotFoundError("Could not locate raw CSVs.")

def split_and_save(df: pd.DataFrame, invalid_mask: pd.Series, reason: str, name: str):
    q = df[invalid_mask].copy()
    q["reason_code"] = reason
    c = df[~invalid_mask].copy()
    q.to_csv(QUAR_DIR / f"{name}_quarantine.csv", index=False)
    c.to_csv(CLEAN_DIR / f"{name}_clean.csv", index=False)
    return {"total": len(df), "clean": len(c), "quarantined": len(q)}

def main():
    raw_dir = find_raw_dir()
    scorecard = {}

    # Departments
    depts = pd.read_csv(raw_dir / "department_master.csv")
    depts.to_csv(CLEAN_DIR / "department_master_clean.csv", index=False)
    valid_depts = set(depts["department_id"].dropna())

    # Patients (exclude unresolved collisions)
    patients = pd.read_csv(raw_dir / "patient_master.csv")
    unresolved_path = IDENT_DIR / "unresolved_identity_exceptions.csv"
    collision_ids = set(pd.read_csv(unresolved_path)["patient_id"]) if unresolved_path.exists() else set()
    patients["gender_std"] = (
        patients["gender_code"].astype(str).str.strip().str.upper()
        .replace({"MALE": "M", "FEMALE": "F", "NAN": pd.NA, "NONE": pd.NA})
    )
    bad_pat = patients["patient_id"].isna() | patients["patient_id"].isin(collision_ids)
    pat_q = patients[bad_pat].copy()
    pat_q["reason_code"] = "NULL_OR_COLLISION_PATIENT_ID"
    pat_c = patients[~bad_pat].drop_duplicates(subset=["patient_id"], keep="first").copy()
    pat_c["canonical_patient_key"] = "CPAT_" + pat_c["patient_id"].astype(str)
    pat_q.to_csv(QUAR_DIR / "patient_master_quarantine.csv", index=False)
    pat_c.to_csv(CLEAN_DIR / "patient_master_clean.csv", index=False)
    scorecard["patient_master"] = {"total": len(patients), "clean": len(pat_c), "quarantined": len(pat_q)}
    valid_patients = set(pat_c["patient_id"].dropna())

    # Appointments
    appts = pd.read_csv(raw_dir / "appointments.csv")
    bad_appt = (
        appts["appointment_id"].isna()
        | appts.duplicated(subset=["appointment_id"], keep="first")
        | ~appts["patient_id"].isin(valid_patients)
        | ~appts["department_id"].isin(valid_depts)
    )
    scorecard["appointments"] = split_and_save(appts, bad_appt, "DUP_OR_INVALID_FK", "appointments")
    valid_appts = set(appts.loc[~bad_appt, "appointment_id"].dropna())

    # Visits
    visits = pd.read_csv(raw_dir / "visits.csv")
    cs = pd.to_datetime(visits["consultation_start"], errors="coerce")
    ce = pd.to_datetime(visits["consultation_end"], errors="coerce")
    bad_visit = (
        visits["visit_id"].isna()
        | visits.duplicated(subset=["visit_id"], keep="first")
        | ~visits["patient_id"].isin(valid_patients)
        | (ce < cs)
    )
    scorecard["visits"] = split_and_save(visits, bad_visit, "DUP_FK_OR_BAD_CHRONOLOGY", "visits")
    valid_visits = set(visits.loc[~bad_visit, "visit_id"].dropna())

    # Lab orders, prescriptions, dispensing
    labs = pd.read_csv(raw_dir / "lab_orders.csv")
    bad_lab = labs["lab_order_id"].isna() | labs.duplicated(subset=["lab_order_id"], keep="first")
    scorecard["lab_orders"] = split_and_save(labs, bad_lab, "DUP_OR_NULL_PK", "lab_orders")

    rx = pd.read_csv(raw_dir / "prescriptions.csv")
    bad_rx = rx["prescription_id"].isna() | rx.duplicated(subset=["prescription_id"], keep="first")
    scorecard["prescriptions"] = split_and_save(rx, bad_rx, "DUP_OR_NULL_PK", "prescriptions")
    valid_rx = set(rx.loc[~bad_rx, "prescription_id"].dropna())

    disp = pd.read_csv(raw_dir / "pharmacy_dispensing.csv")
    bad_disp = (
        disp["dispense_id"].isna()
        | disp.duplicated(subset=["dispense_id"], keep="first")
        | (disp["dispensed_quantity"] <= 0)
    )
    scorecard["pharmacy_dispensing"] = split_and_save(disp, bad_disp, "DUP_OR_INVALID_QTY", "pharmacy_dispensing")

    # Bills & payments
    bills = pd.read_csv(raw_dir / "bills.csv")
    bad_bill = bills["bill_id"].isna() | bills.duplicated(subset=["bill_id"], keep="first") | (bills["net_amount"] < 0)
    scorecard["bills"] = split_and_save(bills, bad_bill, "DUP_OR_NEGATIVE_BILL", "bills")
    valid_bills = set(bills.loc[~bad_bill, "bill_id"].dropna())

    pays = pd.read_csv(raw_dir / "payments.csv")
    bad_pay = (
        pays["payment_id"].isna()
        | pays.duplicated(subset=["payment_id"], keep="first")
        | ~pays["bill_id"].isin(valid_bills)
        | (pays["amount"] <= 0)
    )
    scorecard["payments"] = split_and_save(pays, bad_pay, "DUP_ORPHAN_OR_NONPOS_PAYMENT", "payments")

    # Admissions
    adm = pd.read_csv(raw_dir / "admissions_discharge.csv")
    a_start = pd.to_datetime(adm["admitted_at"], errors="coerce")
    a_end = pd.to_datetime(adm["discharged_at"], errors="coerce")
    bad_adm = adm["admission_id"].isna() | (a_end < a_start)
    scorecard["admissions_discharge"] = split_and_save(adm, bad_adm, "NULL_PK_OR_BAD_STAY", "admissions_discharge")

    (REP_DIR / "batch_scorecard.json").write_text(json.dumps(scorecard, indent=2))
    print("Cleaning complete. Scorecard written to", REP_DIR / "batch_scorecard.json")

if __name__ == "__main__":
    main()
    