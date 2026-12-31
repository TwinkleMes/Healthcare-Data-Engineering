from pathlib import Path
import pandas as pd

REPO_ROOT = Path(__file__).resolve().parent.parent
MOD_DIR = Path(__file__).resolve().parent
IDENT_DIR = MOD_DIR / "data" / "identity"
IDENT_DIR.mkdir(parents=True, exist_ok=True)

def find_raw_dir() -> Path:
    for candidate in [
        REPO_ROOT / "datasets" / "raw",
        REPO_ROOT / "datasets" / "Healthcare_Synthetic_Dataset" / "raw",
        REPO_ROOT / "datasets",
        MOD_DIR / "data" / "raw",
    ]:
        if (candidate / "patient_master.csv").exists():
            return candidate
    raise FileNotFoundError("Could not locate patient_master.csv.")

def main():
    raw_dir = find_raw_dir()
    df = pd.read_csv(raw_dir / "patient_master.csv")

    grp = df.groupby("patient_id", dropna=False).agg(
        distinct_phones=("phone_token", "nunique"),
        distinct_dobs=("dob", "nunique"),
        distinct_names=("name_token", "nunique"),
    )
    collision_ids = set(
        grp[(grp["distinct_phones"] > 1) | (grp["distinct_dobs"] > 1)].index
    )

    unresolved = df[df["patient_id"].isin(collision_ids)].copy()
    unresolved["reason_code"] = "PATIENT_ID_COLLISION_REVIEW"
    unresolved.to_csv(IDENT_DIR / "unresolved_identity_exceptions.csv", index=False)

    clean_patients = (
        df[~df["patient_id"].isin(collision_ids)]
        .sort_values("updated_at", ascending=False)
        .drop_duplicates(subset=["patient_id"], keep="first")
        .copy()
    )
    clean_patients["canonical_patient_key"] = "CPAT_" + clean_patients["patient_id"].astype(str)

    crosswalk = clean_patients[
        ["patient_id", "canonical_patient_key", "phone_token", "dob", "updated_at"]
    ]
    crosswalk.to_csv(IDENT_DIR / "patient_crosswalk.csv", index=False)
    print(f"Crosswalk: {len(crosswalk)} | Unresolved collisions: {len(unresolved)}")

if __name__ == "__main__":
    main()
    