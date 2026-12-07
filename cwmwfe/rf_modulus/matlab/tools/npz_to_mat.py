"""Convert selected displacement maps of the P2 dataset (.npz) to a MATLAB/Octave .mat file.

MATLAB cannot read .npz natively. This script picks maps from metadata.csv, loads them from the
.npz archives, attaches ground truth and the stored Python estimates (estimates.csv), and writes
a MATLAB 5 .mat file (double precision) for papers/P2_dataset_demo.m.

Usage (project venv):
    python npz_to_mat.py                                   # 10 maps: E1_snr, 20 dB, 5 speeds x reps 0-1
    python npz_to_mat.py --experiment E3_mismatch --snr 15 --reps 0 --models kv spherical
    python npz_to_mat.py --ids 1000000 1000123 --out my_maps.mat

Output variables:
    U            Nz x Nt x n displacement maps (float32 values stored as double; baseline removed)
    z_mm, t_ms   axes (mm, ms)
    map_id, c_true, c_ref, snr_db, replicate   (n x 1)
    forward_model, noise_model, experiment     (n x 1 cell arrays of char)
    est_names    1 x k cell of estimator names in estimates.csv
    est_c, est_lo, est_hi, est_ok              n x k (NaN where missing), stored Python estimates
"""
import argparse
import csv
import os
import sys

# NumPy 2.5.5 on the development machine showed intermittent faults in its AVX2 kernels (SPEC.md);
# disabling the X86_V3 dispatch targets avoids them and leaves results unchanged.
os.environ.setdefault("NPY_DISABLE_CPU_FEATURES", "X86_V3")

import numpy as np                      # noqa: E402
from scipy.io import savemat            # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
DEFAULT_DS = os.path.abspath(os.path.join(HERE, "..", "..", "..", "papers", "p2_data", "dataset"))
DEFAULT_OUT = os.path.abspath(os.path.join(HERE, "..", "papers", "data", "p2_selected.mat"))


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--dataset", default=DEFAULT_DS, help="dataset folder (metadata.csv, *.npz)")
    ap.add_argument("--out", default=DEFAULT_OUT, help="output .mat file")
    ap.add_argument("--experiment", default="E1_snr")
    ap.add_argument("--snr", type=float, nargs="*", default=[20.0])
    ap.add_argument("--speeds", type=float, nargs="*", default=None, help="c_true values (default: all)")
    ap.add_argument("--models", nargs="*", default=None, help="forward models (default: all)")
    ap.add_argument("--reps", type=int, nargs="*", default=[0, 1], help="replicate numbers")
    ap.add_argument("--ids", type=int, nargs="*", default=None, help="explicit map ids (override filters)")
    a = ap.parse_args(argv)

    meta = list(csv.DictReader(open(os.path.join(a.dataset, "metadata.csv"), newline="")))
    if a.ids:
        want = set(a.ids)
        sel = [m for m in meta if int(m["map_id"]) in want]
    else:
        sel = [m for m in meta if m["experiment"] == a.experiment
               and float(m["snr_db"]) in a.snr
               and int(m["replicate"]) in a.reps
               and (a.speeds is None or float(m["c_true_m_s"]) in a.speeds)
               and (a.models is None or m["forward_model"] in a.models)]
    if not sel:
        sys.exit("no map matches the selection")
    sel.sort(key=lambda m: int(m["map_id"]))

    U, z, t = [], None, None
    cache = {}
    for m in sel:
        f = m["file"]
        if f not in cache:
            d = np.load(os.path.join(a.dataset, f))
            cache[f] = (d["U"], d["z_mm"], d["t_ms"])
        Uall, z, t = cache[f]
        U.append(np.asarray(Uall[int(m["index"])], dtype=np.float64))
    U = np.stack(U, axis=2)                                       # Nz x Nt x n

    ids = [m["map_id"] for m in sel]
    pos = {mid: i for i, mid in enumerate(ids)}
    names, rows = [], []
    for e in csv.DictReader(open(os.path.join(a.dataset, "estimates.csv"), newline="")):
        if e["map_id"] in pos:
            if e["estimator"] not in names:
                names.append(e["estimator"])
            rows.append(e)
    k = len(names)
    est = {key: np.full((len(sel), k), np.nan) for key in ("c", "lo", "hi", "ok")}
    for e in rows:
        i, j = pos[e["map_id"]], names.index(e["estimator"])
        for key, col in (("c", "c_hat"), ("lo", "ci_lo"), ("hi", "ci_hi"), ("ok", "ok")):
            if e[col] != "":
                est[key][i, j] = float(e[col])

    def col(name, conv=float):
        return np.array([[conv(m[name])] for m in sel])

    def cell(name):
        c = np.empty((len(sel), 1), dtype=object)
        for i, m in enumerate(sel):
            c[i, 0] = m[name]
        return c

    names_cell = np.empty((1, k), dtype=object)
    for j, n in enumerate(names):
        names_cell[0, j] = n
    os.makedirs(os.path.dirname(os.path.abspath(a.out)), exist_ok=True)
    savemat(a.out, dict(U=U, z_mm=np.asarray(z, float), t_ms=np.asarray(t, float),
                        map_id=col("map_id"), c_true=col("c_true_m_s"), c_ref=col("c_ref_m_s"),
                        snr_db=col("snr_db"), replicate=col("replicate"),
                        forward_model=cell("forward_model"), noise_model=cell("noise_model"),
                        experiment=cell("experiment"), est_names=names_cell,
                        est_c=est["c"], est_lo=est["lo"], est_hi=est["hi"], est_ok=est["ok"]),
            do_compression=True)
    print(f"wrote {a.out}: {len(sel)} maps {U.shape[:2]}, estimators {names}")


if __name__ == "__main__":
    main()
