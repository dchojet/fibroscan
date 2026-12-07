"""
Post-hoc sensitivity analysis (E4) of the first-order CW-MWFE to its frozen settings.

Re-uses the E1 test maps (plane wave, noise N3, same seeds, repetitions 0..REPS-1 at 10/15/20 dB) and
re-estimates the speed with one setting changed at a time. Writes results/sens_raw.jsonl.
This analysis was added after the frozen test run and is reported as such.

  python sensitivity.py
"""
import os

os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
os.environ.setdefault("OMP_NUM_THREADS", "1")

import json
import time
from multiprocessing import Pool

import numpy as np

import core
import experiment as ex
import forward as fw

SNRS = (10, 15, 20)
LAM = 0.1

# name -> (hz, ht, step_frac, q, roi_z, roi_t, lam, baseline_ms)
BASE = dict(hz=ex.HZ, ht=ex.HT, step=1.0, q=6, roi_z=ex.ROI_Z, roi_t=ex.ROI_T, lam=LAM, base_ms=10.0)
VARIANTS = {
    "frozen": {},
    "lam0.03": dict(lam=0.03),
    "lam0.3": dict(lam=0.3),
    "q4": dict(q=4),
    "q8": dict(q=8),
    "step1.5": dict(step=1.5),
    "noSmallScale": dict(hz=(7.0, 12.0), ht=(6.0, 10.0)),
    "roiZ30-60": dict(roi_z=(30.0, 60.0)),
    "roiT0-60": dict(roi_t=(0.0, 60.0)),
    "baseline5ms": dict(base_ms=5.0),
}
W = {}


def _init(fields):
    z, t = fw.export_grid()
    W["z"], W["t"], W["fields"] = z, t, fields
    W["nm"] = fw.NoiseModel(z, t, **ex.NOISE["N3_corr_hetero"])
    W["banks"] = {}
    for name, v in VARIANTS.items():
        p = {**BASE, **v}
        key = (p["hz"], p["ht"], p["step"], p["q"], p["roi_z"], p["roi_t"])
        if key not in W["banks"]:
            W["banks"][key] = core.build_bank(z, t, p["roi_z"], p["roi_t"], p["hz"], p["ht"],
                                              step_frac=p["step"], q=p["q"])


def run(task):
    _, model, noise_key, snr, c, rep, seed = task[:7]
    z, t = W["z"], W["t"]
    rng = np.random.default_rng(seed)
    u, c_ref = W["fields"][("plane", c)]
    nm = W["nm"]
    zr, tr = (z >= ex.ROI_Z[0]) & (z <= ex.ROI_Z[1]), (t >= ex.ROI_T[0]) & (t <= ex.ROI_T[1])
    peak = float(np.abs(u[np.ix_(zr, tr)]).max())
    level = fw.level_for_snr(peak, nm.s_shape[zr], snr)
    # identical noise draw to experiment.run_one (same seed, same call order up to the noise sample)
    U0 = u + nm.sample(rng, level, peak)
    out = dict(snr=snr, c_true=c, c_ref=c_ref, rep=rep, seed=seed, R={})
    cov_cache = {}
    for name, v in VARIANTS.items():
        p = {**BASE, **v}
        bmask = (t < 0) & (t >= -p["base_ms"])
        Ub = U0[:, bmask]
        U = U0 - np.median(Ub, axis=1, keepdims=True)
        bank = W["banks"][(p["hz"], p["ht"], p["step"], p["q"], p["roi_z"], p["roi_t"])]
        ckey = (id(bank), p["base_ms"])
        if ckey not in cov_cache:
            Cz, Ct = core.estimate_noise_cov(Ub, t.size, model="separable")
            cov_cache[ckey] = core.propagate_cov(bank, Cz, Ct, "wave1")
        A, B = core.moments(U, bank, "wave1")
        t0 = time.perf_counter()
        e = core.gmm_cue(A, B, cov_cache[ckey], -ex.C_GRID, p["lam"], form="wave1")
        lo, hi = e.ci_c()
        out["R"][name] = dict(c=e.c, lo=lo, hi=hi, ok=bool(e.ok), M=int(A.size),
                              ms=1e3 * (time.perf_counter() - t0))
    return out


if __name__ == "__main__":
    reps = int(os.environ.get("REPS", "20"))
    nproc = int(os.environ.get("NPROC", "8"))
    lam = json.load(open("results/frozen_params.json"))["lambda"]
    tasks = [tk for tk in ex.tasks_main(lam) if tk[0] == "E1_snr" and tk[3] in SNRS and tk[5] < reps]
    z, t = fw.export_grid()
    fields = {("plane", c): (fw.plane_elastic(z, t, c), c) for c in ex.SPEEDS}
    t0 = time.time()
    print(f"{len(tasks)} maps x {len(VARIANTS)} variants on {nproc} processes", flush=True)
    with Pool(nproc, initializer=_init, initargs=(fields,)) as pool, open("results/sens_raw.jsonl", "w") as f:
        for i, r in enumerate(pool.imap_unordered(run, tasks, chunksize=1)):
            f.write(json.dumps(r, default=float) + "\n")
            if (i + 1) % 50 == 0:
                print(f"{i + 1}/{len(tasks)}  {time.time() - t0:.0f}s", flush=True)
    print(f"done in {time.time() - t0:.0f}s", flush=True)
