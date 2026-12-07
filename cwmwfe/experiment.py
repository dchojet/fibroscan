"""
Monte Carlo evaluation of CW-MWFE and benchmark estimators on synthetic depth-time maps.

  python experiment.py train   -> tunes the shrinkage lambda on a training set (disjoint seeds)
  python experiment.py main    -> frozen protocol (results/frozen_params.json), writes results/mc_raw.jsonl
"""
import os

os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
os.environ.setdefault("OMP_NUM_THREADS", "1")
os.environ.setdefault("MKL_NUM_THREADS", "1")

import json
import sys
import time
from multiprocessing import Pool

import numpy as np

import comparators as cmp
import core
import forward as fw

ROI_Z, ROI_T = (25.0, 65.0), (0.0, 90.0)
HZ, HT = (4.0, 7.0, 12.0), (3.0, 6.0, 10.0)
SPEEDS = (1.0, 1.5, 2.0, 3.0, 4.0)
ETA_KV = 2.0          # mm^2/ms  (= 2 Pa s / 1000 kg m^-3)
LAYER_RATIO, Z_IF = 1.2, 45.0
C_GRID = np.exp(np.linspace(np.log(cmp.C_BOUNDS[0]), np.log(cmp.C_BOUNDS[1]), 20))
FORMS = ("wave1", "wave2")
TAG = {"wave1": "W1", "wave2": "W2"}

NOISE = {
    "N1_white": dict(sigma_z=0.0, sigma_t=0.0, depth_ratio=1.0),
    "N2_white_hetero": dict(sigma_z=0.0, sigma_t=0.0, depth_ratio=3.0),
    "N3_corr_hetero": dict(sigma_z=2.0, sigma_t=4.0, depth_ratio=3.0),
    "N4_corr_hetero_outliers": dict(sigma_z=2.0, sigma_t=4.0, depth_ratio=3.0,
                                    spike_frac=0.002, spike_amp=(2.0, 5.0),
                                    bad_frames=2, bad_frame_sd=0.5),
    "N5_oscillatory": dict(sigma_z=2.0, sigma_t=4.0, depth_ratio=3.0, period_t=10.0),
}

G = {}


def theta_of(form, c):
    return c ** 2 if form == "wave2" else -c


def theta_bounds(form):
    a, b = theta_of(form, cmp.C_BOUNDS[0]), theta_of(form, cmp.C_BOUNDS[1])
    return (min(a, b), max(a, b))


def c_interval(form, th_ci):
    lo, hi = th_ci
    if not (np.isfinite(lo) and np.isfinite(hi)):
        return (np.nan, np.nan)
    if form == "wave1":
        return (-hi, -lo)
    return (np.sqrt(max(lo, 0)), np.sqrt(max(hi, 0)))


def _init(fields):
    z, t = fw.export_grid()
    G["z"], G["t"] = z, t
    G["bank"] = core.build_bank(z, t, ROI_Z, ROI_T, HZ, HT, step_frac=1.0)
    G["noise"] = {k: fw.NoiseModel(z, t, **v) for k, v in NOISE.items()}
    G["fields"] = fields
    G["base_mask"] = t < 0
    G["roi_zmask"] = (z >= ROI_Z[0]) & (z <= ROI_Z[1])
    G["roi_tmask"] = (t >= ROI_T[0]) & (t <= ROI_T[1])


def make_fields():
    z, t = fw.export_grid()
    fields = {}
    for c in SPEEDS:
        fields[("plane", c)] = (fw.plane_elastic(z, t, c), c)
        fields[("spherical", c)] = (fw.spherical_elastic(z, t, c), c)
        fields[("kv", c)] = (fw.fdtd_1d(z, t, lambda zz, c=c: np.full_like(zz, c), eta=ETA_KV, dz=0.2),
                             float(fw.kv_phase_velocity(c, ETA_KV)))
        c2 = LAYER_RATIO * c
        fields[("layered", c)] = (fw.fdtd_1d(z, t, lambda zz, c=c, c2=c2: np.where(zz < Z_IF, c, c2), eta=0.0),
                                  float(fw.layered_reference_speed(c, c2, Z_IF, ROI_Z)))
    return fields


def rec(est: core.Est, ci=True, extra_ci=None):
    lo, hi = est.ci_c() if ci else (np.nan, np.nan)
    d = dict(c=est.c, lo=lo, hi=hi, ok=bool(est.ok))
    if extra_ci is not None:
        d["qlo"], d["qhi"] = extra_ci
    return d


def run_one(task):
    exp, model, noise_key, snr, c, rep, seed, lam, lam_grid = task
    z, t, bank = G["z"], G["t"], G["bank"]
    rng = np.random.default_rng(seed)
    u, c_ref = G["fields"][(model, c)]
    nm = G["noise"][noise_key]
    u_roi = u[np.ix_(G["roi_zmask"], G["roi_tmask"])]
    peak = float(np.abs(u_roi).max())
    level = fw.level_for_snr(peak, nm.s_shape[G["roi_zmask"]], snr)
    U = u + nm.sample(rng, level, peak)
    Ub = U[:, G["base_mask"]]
    U = U - np.median(Ub, axis=1, keepdims=True)          # documented baseline-offset removal
    out = dict(exp=exp, model=model, noise=noise_key, snr=snr, c_true=c, c_ref=c_ref, rep=rep, seed=seed)
    R = {}

    t0 = time.perf_counter()
    cp, ci, ok = cmp.peak_tof(U, z, t, ROI_Z, ROI_T)
    out["rt_peak_ms"] = 1e3 * (time.perf_counter() - t0)
    R["Peak-TOF"] = dict(c=cp, lo=ci[0], hi=ci[1], ok=ok)
    t0 = time.perf_counter()
    cr, ci, okr = cmp.ransac_tof(U, z, t, ROI_Z, ROI_T, rng)
    out["rt_ransac_ms"] = 1e3 * (time.perf_counter() - t0)
    R["RANSAC-TOF"] = dict(c=cr, lo=ci[0], hi=ci[1], ok=okr)
    t0 = time.perf_counter()
    cd, _, okd = cmp.radon_tof(U, z, t, ROI_Z, ROI_T)
    out["rt_radon_ms"] = 1e3 * (time.perf_counter() - t0)
    R["Radon-TOF"] = dict(c=cd, lo=np.nan, hi=np.nan, ok=okd)
    c_pilot = cr if (okr and np.isfinite(cr)) else cd

    Cz, Ct = core.estimate_noise_cov(Ub, t.size, model="separable")
    # ablations only where they are analysed (E2, and E1 at 10 and 20 dB) to limit cost
    ablate = exp == "E2_noise" or (exp == "E1_snr" and snr in (10, 20))
    if ablate:
        Czo, Cto = nm.oracle_cov(level)
        Czw, Ctw = core.estimate_noise_cov(Ub, t.size, model="white")
        Czn, Ctn = core.estimate_noise_cov(Ub, t.size, model="nonparametric")

    for form in FORMS:
        T = TAG[form]
        grid = theta_of(form, C_GRID)
        bd = theta_bounds(form)
        t0 = time.perf_counter()
        A, B = core.moments(U, bank, form)
        cov = core.propagate_cov(bank, Cz, Ct, form)
        e = core.gmm_cue(A, B, cov, grid, lam[form], q_interval=(form == "wave1"), form=form)
        out[f"rt_{T}_cue_ms"] = 1e3 * (time.perf_counter() - t0)
        R[f"{T}-CUE"] = rec(e, True, c_interval(form, e.q_ci))
        if exp == "train":
            for lg in lam_grid:
                if lg == lam[form]:
                    continue
                e = core.gmm_cue(A, B, cov, grid, lg, want_var=False, form=form)
                R[f"{T}-CUE-lam{lg:g}"] = rec(e, False)
            R[f"{T}-CUE-lam{lam[form]:g}"] = R[f"{T}-CUE"]
            continue
        th0 = theta_of(form, c_pilot)
        e = core.gmm(A, B, cov, th0, "identity", bc=False, bounds=bd, want_var=False); e.form = form
        R[f"{T}-UW"] = rec(e, False)
        if form == "wave2":
            continue
        e = core.gmm(A, B, cov, th0, "full", lam[form], bc=False, bounds=bd); e.form = form
        R[f"{T}-CW2S"] = rec(e)
        e = core.gmm_cue(A, B, cov, grid, lam[form], kind="diag", want_var=False, form=form)
        e.var_p = core.gmm_naive_var(A, cov, e.p)            # independence-assumption interval
        R[f"{T}-CUE-diag"] = rec(e)
        if ablate:
            e = core.gmm_cue(A, B, cov, grid, lam[form], loss="huber", want_var=False, form=form)
            R[f"{T}-CUE-Huber"] = rec(e, False)
            cov_o = core.propagate_cov(bank, Czo, Cto, form)
            R[f"{T}-CUE-oracle"] = rec(core.gmm_cue(A, B, cov_o, grid, lam[form], form=form))
            cov_w = core.propagate_cov(bank, Czw, Ctw, form)
            R[f"{T}-CUE-whiteCov"] = rec(core.gmm_cue(A, B, cov_w, grid, lam[form], form=form))
            cov_n = core.propagate_cov(bank, Czn, Ctn, form)
            R[f"{T}-CUE-nonparCov"] = rec(core.gmm_cue(A, B, cov_n, grid, lam[form], want_var=False, form=form))
    out["R"] = R
    return out


def tasks_main(lam, reps=60, base_seed=1_000_000):
    T, k = [], 0
    for snr in (5, 10, 15, 20, 30):
        for c in SPEEDS:
            for r in range(reps):
                T.append(("E1_snr", "plane", "N3_corr_hetero", snr, c, r, base_seed + k, lam, None)); k += 1
    for nk in ("N1_white", "N2_white_hetero", "N4_corr_hetero_outliers", "N5_oscillatory"):
        for c in SPEEDS:
            for r in range(reps):
                T.append(("E2_noise", "plane", nk, 15, c, r, base_seed + k, lam, None)); k += 1
    for model in ("spherical", "kv", "layered"):
        for c in SPEEDS:
            for r in range(reps):
                T.append(("E3_mismatch", model, "N3_corr_hetero", 15, c, r, base_seed + k, lam, None)); k += 1
    return T


def tasks_train(lam_grid, reps=30, base_seed=10_000_000):
    T, k = [], 0
    lam0 = {"wave1": lam_grid[0], "wave2": lam_grid[0]}
    for snr in (10, 20):
        for c in SPEEDS:
            for r in range(reps):
                T.append(("train", "plane", "N3_corr_hetero", snr, c, r, base_seed + k, lam0, lam_grid)); k += 1
    return T


if __name__ == "__main__":
    mode = sys.argv[1]
    nproc = int(os.environ.get("NPROC", "24"))
    t0 = time.time()
    if mode == "train":
        z, t = fw.export_grid()
        fields = {("plane", c): (fw.plane_elastic(z, t, c), c) for c in SPEEDS}
        tasks = tasks_train((0.0, 0.005, 0.02, 0.05, 0.1, 0.3))
        fn = "results/train_raw.jsonl"
    else:
        fields = make_fields()
        lam = json.load(open("results/frozen_params.json"))["lambda"]
        reps_used = int(os.environ.get("REPS", "30"))
        tasks = [tk for tk in tasks_main(lam) if tk[5] < reps_used]     # same seeds as the 60-rep design
        fn = "results/mc_raw.jsonl"
        done = set()
        if os.path.exists(fn):
            for line in open(fn):
                d = json.loads(line)
                done.add((d["exp"], d["model"], d["noise"], d["snr"], d["c_true"], d["rep"]))
        kept = [d for d in (json.loads(l) for l in open(fn)) if d["rep"] < reps_used] if os.path.exists(fn) else []
        tasks = [tk for tk in tasks if tk[:6] not in done]
        with open(fn, "w") as f:
            for d in kept:
                f.write(json.dumps(d, default=float) + "\n")
        print(f"reusing {len(kept)} completed realisations", flush=True)
    print(f"fields ready in {time.time() - t0:.1f}s; {len(tasks)} realisations on {nproc} processes", flush=True)
    with Pool(nproc, initializer=_init, initargs=(fields,)) as pool, open(fn, "a" if mode == "main" else "w") as f:
        for i, r in enumerate(pool.imap_unordered(run_one, tasks, chunksize=2)):
            f.write(json.dumps(r, default=float) + "\n")
            if (i + 1) % 250 == 0:
                print(f"{i + 1}/{len(tasks)}  {time.time() - t0:.0f}s", flush=True)
    print(f"done in {time.time() - t0:.0f}s", flush=True)
