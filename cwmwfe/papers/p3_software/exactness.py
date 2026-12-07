"""Noise-free accuracy of W1/W2 moments and comparators on analytic plane waves (1-5 m/s), for the
software paper -> results/exactness.json.  (The pass/fail versions of these checks are in tests/.)

    .venv\\Scripts\\python papers\\p3_software\\exactness.py
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(os.path.dirname(HERE)))
os.environ.setdefault("OPENBLAS_NUM_THREADS", "2")

import numpy as np  # noqa: E402

import core  # noqa: E402
import cwmwfe  # noqa: E402
import forward as fw  # noqa: E402

SPEEDS = (1.0, 1.5, 2.0, 3.0, 4.0, 5.0)
z, t = fw.export_grid()
bank = cwmwfe.make_bank(z, t)
out = {"speeds": SPEEDS, "M": int(bank.M)}
for form in ("wave1", "wave2"):
    errs = []
    for c in SPEEDS:
        A, B = core.moments(fw.plane_elastic(z, t, c), bank, form)
        th = (A @ B) / (A @ A)
        errs.append(float(100 * ((-th if form == "wave1" else np.sqrt(th)) / c - 1)))
    out[f"{form}_rel_err_pct"] = errs
comp = {}
for c in SPEEDS:
    for name, (ch, ci, ok) in cwmwfe.run_comparators(fw.plane_elastic(z, t, c), z, t).items():
        comp.setdefault(name, []).append(float(100 * (ch / c - 1)))
out["comparators_rel_err_pct"] = comp
json.dump(out, open(os.path.join(HERE, "results", "exactness.json"), "w"), indent=1)
print(json.dumps({k: (np.round(v, 5).tolist() if isinstance(v, list) else v) for k, v in out.items()
                  if k != "comparators_rel_err_pct"}, indent=1))
print({k: float(np.max(np.abs(v))) for k, v in comp.items()})
