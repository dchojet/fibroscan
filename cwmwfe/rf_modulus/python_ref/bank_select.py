"""Choose the MCU bank: accuracy of candidate banks (M must fit the STM32H743 RAM) on spherical-wave RF.
Seeds disjoint from validate.py and mc_calib.py. Usage: python bank_select.py [reps]"""
import os
import sys
from multiprocessing import Pool

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import te_ref                       # noqa: E402
import rf_sim                       # noqa: E402

CAND = {"full": ((4.0, 7.0, 12.0), (3.0, 6.0, 10.0)), "compact": ((7.0, 12.0), (6.0, 10.0)),
        "mid": ((4.0, 7.0, 12.0), (6.0, 10.0)), "mid47": ((4.0, 7.0), (6.0, 10.0)),
        "mid_t3": ((7.0, 12.0), (3.0, 6.0, 10.0))}


def one(task):
    model, nl, c, rep = task
    rng = np.random.default_rng(11_000_000 + 1000 * rep + 10 * int(2 * c) + nl + 500_000 * (model == "plane"))
    rf = rf_sim.simulate_rf(c, n_lines=nl, rng=rng, model=model, probe_um=rng.uniform(0, 2000),
                            snr_db=rng.uniform(15, 35), amp_um=rng.uniform(15, 40))
    m = te_ref.strain_map(rf, te_ref.cfg_of())
    out = dict(model=model, nl=nl, c=c)
    for name, b in CAND.items():
        te_ref.BANKS[name] = b
        r = te_ref.estimate(m["e"], m["z"], m["t"], te_ref.cfg_of(bank=name))
        w = r["w1cue"]
        out[name] = (w["c"], w["lo"], w["hi"], r["M"])
    return out


if __name__ == "__main__":
    reps = int(sys.argv[1]) if len(sys.argv) > 1 else 15
    tasks = [(mo, nl, c, r) for mo in ("spherical", "plane") for nl in (160, 120)
             for c in (1.0, 1.5, 2.0, 3.0, 4.0) for r in range(reps)]
    with Pool(int(os.environ.get("NPROC", "12"))) as p:
        res = p.map(one, tasks, chunksize=2)
    for mo in ("spherical", "plane"):
        for nl in (160, 120):
            R = [r for r in res if r["model"] == mo and r["nl"] == nl]
            print(f"=== {mo} {nl} lines")
            for name in CAND:
                rel = np.array([r[name][0] / r["c"] - 1 for r in R])
                cov = np.mean([r[name][1] <= r["c"] <= r[name][2] for r in R])
                M = int(np.median([r[name][3] for r in R]))
                per = " ".join(f"{c:g}:{100*np.sqrt(np.nanmean(np.array([r[name][0]/r['c']-1 for r in R if r['c']==c])**2)):.1f}"
                               for c in (1.0, 1.5, 2.0, 3.0, 4.0))
                print(f"  {name:8s} M={M:4d}  RMSE {100*np.sqrt(np.nanmean(rel**2)):5.2f}%  cover {100*cov:4.0f}%  [{per}]")
