"""
Design stage (training seeds only, disjoint from the test seeds used in experiment.py):
compares weak-form order (2nd-order wave equation vs 1st-order one-way equation) and
test-function bank design (fixed vs pilot-speed-adapted aspect ratio).
"""
import os

os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
import json
import sys
from multiprocessing import Pool

import numpy as np

import comparators as cmp
import core
import forward as fw

ROI_Z, ROI_T = (25.0, 65.0), (0.0, 90.0)
HZ, HT = (4.0, 7.0, 12.0), (3.0, 6.0, 10.0)
HT_ADAPT = (3.0, 5.0, 8.0)
KAPPA = (0.5, 1.0)
HZ_MIN, HZ_MAX = 3.0, 18.0


def adaptive_pairs(c0):
    pairs = []
    for ht in HT_ADAPT:
        for k in KAPPA:
            hz = float(np.clip(round(2 * k * c0 * ht) / 2, HZ_MIN, HZ_MAX))   # 0.5 mm resolution
            pairs.append((hz, ht))
    return sorted(set(pairs))


def bounds_for(form):
    return ((cmp.C_BOUNDS[0] ** 2, cmp.C_BOUNDS[1] ** 2) if form == "wave2"
            else (-cmp.C_BOUNDS[1], -cmp.C_BOUNDS[0]))


def theta0(form, c0):
    return c0 ** 2 if form == "wave2" else -c0


def one(task):
    snr, c, rep, seed = task
    z, t = fw.export_grid()
    rng = np.random.default_rng(seed)
    nm = fw.NoiseModel(z, t, sigma_z=2.0, sigma_t=4.0, depth_ratio=3.0)
    u = fw.plane_elastic(z, t, c)
    zm, tm = (z >= ROI_Z[0]) & (z <= ROI_Z[1]), (t >= ROI_T[0]) & (t <= ROI_T[1])
    peak = np.abs(u[np.ix_(zm, tm)]).max()
    level = fw.level_for_snr(peak, nm.s_shape[zm], snr)
    U = u + nm.sample(rng, level, peak)
    Ub = U[:, t < 0]
    U = U - np.median(Ub, axis=1, keepdims=True)
    res = dict(snr=snr, c=c, rep=rep)
    cr, _, okr = cmp.ransac_tof(U, z, t, ROI_Z, ROI_T, rng)
    cd, _, _ = cmp.radon_tof(U, z, t, ROI_Z, ROI_T)
    res["RANSAC-TOF"], res["Radon-TOF"] = cr, cd
    c0 = cr if okr and np.isfinite(cr) else cd
    Cz, Ct = core.estimate_noise_cov(Ub, t.size)
    for bank_name in ("fixed", "adapt"):
        if bank_name == "fixed":
            bank = core.build_bank(z, t, ROI_Z, ROI_T, HZ, HT)
        else:
            pr = adaptive_pairs(c0)
            bank = core.build_bank(z, t, ROI_Z, ROI_T, sorted({p[0] for p in pr}), HT_ADAPT, pairs=pr)
        for form in ("wave2", "wave1"):
            A, B = core.moments(U, bank, form)
            cov = core.propagate_cov(bank, Cz, Ct, form)
            th0, bd = theta0(form, c0), bounds_for(form)
            for bc in (False, True):
                e = core.gmm(A, B, cov, th0, "full", 0.02, bc=bc, bounds=bd, want_var=False)
                e.form = form
                res[f"{form}-{bank_name}-{'BC' if bc else '2S'}"] = e.c
            e = core.gmm_cue(A, B, cov, 0.02, bounds=bd, p_hint=th0)
            e.form = form
            res[f"{form}-{bank_name}-CUE"] = e.c
            res[f"M-{bank_name}"] = int(bank.M)
    return res


if __name__ == "__main__":
    tasks = []
    k = 0
    for snr in (10, 20):
        for c in (1.0, 2.0, 4.0):
            for r in range(30):
                tasks.append((snr, c, r, 20_000_000 + k)); k += 1
    with Pool(int(os.environ.get("NPROC", "24"))) as p:
        rows = p.map(one, tasks, chunksize=2)
    json.dump(rows, open("results/design_raw.json", "w"))
    keys = [k for k in rows[0] if k not in ("snr", "c", "rep") and not k.startswith("M-")]
    print("M fixed:", rows[0]["M-fixed"], " M adapt (example):", rows[0]["M-adapt"])
    print(f"{'method':24s}" + "".join(f"  snr{s}/c{c:g}" for s in (10, 20) for c in (1, 2, 4)) + "   (rel. RMSE %)")
    for key in keys:
        line = f"{key:24s}"
        for s in (10, 20):
            for c in (1.0, 2.0, 4.0):
                v = np.array([r[key] for r in rows if r["snr"] == s and r["c"] == c], float)
                line += f"  {100 * np.sqrt(np.nanmean((v / c - 1) ** 2)):10.1f}"
        print(line)
