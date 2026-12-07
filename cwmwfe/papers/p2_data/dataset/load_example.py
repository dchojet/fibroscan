"""Minimal example: load one map, its ground truth and the stored estimates (requires numpy only)."""
import csv

import numpy as np

meta = list(csv.DictReader(open("metadata.csv")))
row = next(m for m in meta if m["experiment"] == "E1_snr" and m["snr_db"] == "15" and m["c_true_m_s"] == "2.0")
d = np.load(row["file"])
U = d["U"][int(row["index"])]                  # depth x time displacement map (float32)
z, t = d["z_mm"], d["t_ms"]                    # depth (mm), time (ms); t < 0 is the pre-excitation baseline
print("map", row["map_id"], U.shape, "true speed", row["c_true_m_s"], "m/s, reference", row["c_ref_m_s"])
for e in csv.DictReader(open("estimates.csv")):
    if e["map_id"] == row["map_id"]:
        print(f"  {e['estimator']:<18} c = {e['c_hat']:>8}  95% CI [{e['ci_lo']}, {e['ci_hi']}]  ok = {e['ok']}")
