"""Independent validation of the RF -> modulus pipeline (seeds disjoint from mc_calib.py).
Models: plane and spherical elastic waves; random probe motion 0-2 mm, RF SNR 15-35 dB, wave amplitude
15-40 um; 160 and 120 lines; both banks. Output: validate.json and a summary table (speed and E errors,
95 % CI coverage, CI width, failures). Usage: python validate.py [reps]"""
import json
import os
import sys
from multiprocessing import Pool

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import te_ref                       # noqa: E402
import rf_sim                       # noqa: E402

SPEEDS = (1.0, 1.5, 2.0, 3.0, 4.0)


def one(task):
    model, nl, c, rep = task
    rng = np.random.default_rng(9_000_000 + 100_000 * (model == "spherical") + 1000 * rep + 10 * int(2 * c) + nl)
    probe, snr, amp = rng.uniform(0, 2000), rng.uniform(15, 35), rng.uniform(15, 40)
    rf = rf_sim.simulate_rf(c, n_lines=nl, rng=rng, model=model, probe_um=probe, snr_db=snr, amp_um=amp)
    cfg = te_ref.cfg_of()
    m = te_ref.strain_map(rf, cfg)
    out = dict(model=model, nl=nl, c=c, rep=rep, probe=probe, snr=snr)
    for bank in ("full", "compact"):
        r = te_ref.estimate(m["e"], m["z"], m["t"], te_ref.cfg_of(bank=bank))
        w = r["w1cue"]
        out[bank] = dict(c=w["c"], lo=w["lo"], hi=w["hi"], ok=w["ok"], E=w["E"])
        out["xcorr"] = dict(c=r["xcorr"]["c"], ok=r["xcorr"]["ok"])
    return out


if __name__ == "__main__":
    reps = int(sys.argv[1]) if len(sys.argv) > 1 else 30
    tasks = [(mo, nl, c, r) for mo in ("plane", "spherical") for nl in (160, 120) for c in SPEEDS for r in range(reps)]
    with Pool(int(os.environ.get("NPROC", "12"))) as p:
        res = p.map(one, tasks, chunksize=2)
    here = os.path.dirname(os.path.abspath(__file__))
    json.dump(res, open(os.path.join(here, "validate.json"), "w"))
    rows = []
    for mo in ("plane", "spherical"):
        for nl in (160, 120):
            R = [r for r in res if r["model"] == mo and r["nl"] == nl]
            for est in ("full", "compact", "xcorr"):
                c_rel = np.array([r[est]["c"] / r["c"] - 1 for r in R])
                ok = np.array([r[est]["ok"] for r in R])
                line = (f"{mo:9s} {nl:3d} {est:7s} n={len(R)}  speed RMSE {100*np.sqrt(np.nanmean(c_rel**2)):5.2f}%  "
                        f"bias {100*np.nanmean(c_rel):+5.2f}%  E RMSE {100*np.sqrt(np.nanmean(((1+c_rel)**2-1)**2)):5.2f}%  "
                        f"invalid {100*np.mean(~ok):4.1f}%")
                if est != "xcorr":
                    cov = np.mean([r[est]["lo"] <= r["c"] <= r[est]["hi"] for r in R])
                    wid = np.nanmedian([(r[est]["hi"] - r[est]["lo"]) / r["c"] for r in R])
                    line += f"  CI cover {100*cov:4.1f}%  width {100*wid:4.1f}%"
                    per = "  ".join(f"{c:g}:{100*np.sqrt(np.nanmean(np.array([r[est]['c']/r['c']-1 for r in R if r['c']==c])**2)):.1f}"
                                    for c in SPEEDS)
                    line += f"\n{'':22s}RMSE% by speed {per}"
                print(line)
                rows.append(line)
    open(os.path.join(here, "validate_summary.txt"), "w").write("\n".join(rows) + "\n")
