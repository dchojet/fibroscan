"""
Post-hoc additions (after the frozen test run), reported as such:

  (a) two further benchmark estimators, cross-correlation TOF and the 50 Hz phase-gradient estimator,
      evaluated on exactly the same 1800 maps as the main study (noise regenerated from the same seeds);
  (b) experiment E5: plane wave at 5 m/s (upper end of the VCTE range), noise N3, 10/15/20 dB, 30 maps
      each, with all estimators.

  python extra.py   -> results/extra_raw.jsonl, results/e5_raw.jsonl
"""
import os

os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
os.environ.setdefault("OMP_NUM_THREADS", "1")

import json
import time
from multiprocessing import Pool

import numpy as np

import comparators as cmp
import experiment as ex
import forward as fw

C5 = 5.0


def regen_map(task):
    """Re-create the displacement map of experiment.run_one for this task (identical noise draw)."""
    exp, model, noise_key, snr, c, rep, seed = task[:7]
    z, t = ex.G["z"], ex.G["t"]
    rng = np.random.default_rng(seed)
    u, c_ref = ex.G["fields"][(model, c)]
    nm = ex.G["noise"][noise_key]
    u_roi = u[np.ix_(ex.G["roi_zmask"], ex.G["roi_tmask"])]
    peak = float(np.abs(u_roi).max())
    level = fw.level_for_snr(peak, nm.s_shape[ex.G["roi_zmask"]], snr)
    U = u + nm.sample(rng, level, peak)
    U = U - np.median(U[:, ex.G["base_mask"]], axis=1, keepdims=True)
    return U, c_ref


def extra_one(task):
    U, c_ref = regen_map(task)
    z, t = ex.G["z"], ex.G["t"]
    R = {}
    for name, fn in (("XCorr-TOF", cmp.xcorr_tof), ("Phase-50Hz", cmp.phase_velocity)):
        t0 = time.perf_counter()
        c, ci, ok = fn(U, z, t, ex.ROI_Z, ex.ROI_T)
        R[name] = dict(c=c, lo=ci[0], hi=ci[1], ok=ok, ms=1e3 * (time.perf_counter() - t0))
    exp, model, noise_key, snr, c, rep, seed = task[:7]
    return dict(exp=exp, model=model, noise=noise_key, snr=snr, c_true=c, c_ref=c_ref, rep=rep, seed=seed, R=R)


def e5_one(task):
    out = ex.run_one(task)
    out["R"].update(extra_one(task)["R"])
    return out


if __name__ == "__main__":
    nproc = int(os.environ.get("NPROC", "8"))
    t0 = time.time()
    lam = json.load(open("results/frozen_params.json"))["lambda"]
    fields = ex.make_fields()
    z, t = fw.export_grid()
    fields[("plane", C5)] = (fw.plane_elastic(z, t, C5), C5)
    main = [tk for tk in ex.tasks_main(lam) if tk[5] < 30]
    e5 = [("E5_speed5", "plane", "N3_corr_hetero", snr, C5, r, 3_000_000 + 100 * snr + r, lam, None)
          for snr in (10, 15, 20) for r in range(30)]
    print(f"fields ready {time.time() - t0:.0f}s; {len(main)} + {len(e5)} maps", flush=True)
    with Pool(nproc, initializer=ex._init, initargs=(fields,)) as pool:
        with open("results/extra_raw.jsonl", "w") as f:
            for i, r in enumerate(pool.imap_unordered(extra_one, main, chunksize=8)):
                f.write(json.dumps(r, default=float) + "\n")
        print(f"extra comparators done {time.time() - t0:.0f}s", flush=True)
        with open("results/e5_raw.jsonl", "w") as f:
            for i, r in enumerate(pool.imap_unordered(e5_one, e5, chunksize=1)):
                f.write(json.dumps(r, default=float) + "\n")
    print(f"done in {time.time() - t0:.0f}s", flush=True)
