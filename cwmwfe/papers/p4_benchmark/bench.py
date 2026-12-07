"""
P4 — benchmark of six shear-wave-speed estimators against acquisition and processing factors.
New maps (seeds 5,000,000+), disjoint from the P1 study. One factor is changed at a time from a baseline
(50 Hz, elastic, 6 kHz frame rate, ROI 25-65 mm, separable correlated noise sigma_z = 2 samples,
sigma_t = 0.667 ms, depth ratio 3). The W1-CUE settings are the frozen P1 settings (no re-tuning).

  python papers/p4_benchmark/bench.py        -> papers/p4_benchmark/results/bench_raw.jsonl
"""
import os

os.environ.setdefault("OPENBLAS_NUM_THREADS", "1")
os.environ.setdefault("OMP_NUM_THREADS", "1")

import json
import sys
import time
from multiprocessing import Pool

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)
os.chdir(ROOT)

import comparators as cmp            # noqa: E402
import core                          # noqa: E402
import experiment as ex              # noqa: E402
import forward as fw                 # noqa: E402

OUT = os.path.join(HERE, "results", "bench_raw.jsonl")
SPEEDS = (1.0, 2.0, 4.0)
SNRS = (10, 20)
REPS = int(os.environ.get("REPS", "30"))
BASE = dict(f=0.05, eta=0.0, fs=6.0, roi_z=(25.0, 65.0), sz=2.0, st_ms=4.0 / 6.0, t_end=90.0)


def conditions():
    C = []

    def add(factor, level, **kw):
        d = dict(BASE)
        d.update(kw)
        d["factor"], d["level"] = factor, level
        C.append(d)

    add("baseline", "baseline")
    for f in (0.025, 0.05, 0.075, 0.1):
        te = 130.0 if f < 0.05 else 90.0
        if f != 0.05:
            add("freq_elastic", f"{1e3 * f:.0f} Hz", f=f, t_end=te)
        add("freq_kv", f"{1e3 * f:.0f} Hz", f=f, eta=2.0, t_end=te)
    for eta in (0.5, 1.0, 4.0):                       # eta = 0 is the baseline, eta = 2 is freq_kv 50 Hz
        add("viscosity", f"{eta:g}", eta=eta)
    for fs in (1.5, 3.0, 12.0):
        add("frame_rate", f"{fs:g} kHz", fs=fs)
    for L in (10.0, 20.0, 30.0):
        add("roi_length", f"{L:.0f} mm", roi_z=(45.0 - L / 2, 45.0 + L / 2))
    for st in (0.0, 1.0, 2.0, 8.0):                   # in 6-kHz samples; 4 is the baseline
        add("noise_corr_t", f"{st:g}", st_ms=st / 6.0)
    for sz in (0.0, 1.0, 4.0):
        add("noise_corr_z", f"{sz:g}", sz=sz)
    for k, d in enumerate(C):
        d["cid"] = k
    return C


def grid(cd):
    return fw.export_grid(fs_khz=cd["fs"], t_range=(-10.0, cd["t_end"]))


def field(cd, c):
    """Noise-free map and reference speed (phase velocity at the excitation frequency)."""
    z, t = grid(cd)
    f = cd["f"]
    if cd["eta"] == 0:
        return fw.source(t[None, :] - z[:, None] / c, f), c
    orig = fw.source
    fw.source = lambda tau, f_=f: orig(tau, f_)          # FDTD boundary drive at frequency f
    try:
        u = fw.fdtd_1d(z, t, lambda zz: np.full_like(zz, c), eta=cd["eta"], dz=0.2)
    finally:
        fw.source = orig
    return u, float(fw.kv_phase_velocity(c, cd["eta"], f))


G = {}


def _init(fields, conds):
    G["fields"], G["conds"], G["cache"] = fields, conds, {}


def setup(cd):
    key = cd["cid"]
    if key not in G["cache"]:
        z, t = grid(cd)
        roi_t = (0.0, cd["t_end"])
        bank = core.build_bank(z, t, cd["roi_z"], roi_t, ex.HZ, ex.HT, step_frac=1.0)
        nm = fw.NoiseModel(z, t, sigma_z=cd["sz"], sigma_t=cd["st_ms"] * cd["fs"], depth_ratio=3.0)
        G["cache"][key] = dict(z=z, t=t, roi_t=roi_t, bank=bank, nm=nm,
                               zm=(z >= cd["roi_z"][0]) & (z <= cd["roi_z"][1]),
                               tm=(t >= roi_t[0]) & (t <= roi_t[1]), base=t < 0)
    return G["cache"][key]


def run_one(task):
    cid, snr, c, rep, seed = task
    cd = G["conds"][cid]
    S = setup(cd)
    z, t, bank, nm = S["z"], S["t"], S["bank"], S["nm"]
    rng = np.random.default_rng(seed)
    u, c_ref = G["fields"][(cid, c)]
    peak = float(np.abs(u[np.ix_(S["zm"], S["tm"])]).max())
    level = fw.level_for_snr(peak, nm.s_shape[S["zm"]], snr)
    U = u + nm.sample(rng, level, peak)
    Ub = U[:, S["base"]]
    U = U - np.median(Ub, axis=1, keepdims=True)
    rz, rt = cd["roi_z"], S["roi_t"]
    out = dict(cid=cid, factor=cd["factor"], level=cd["level"], snr=snr, c0=c, c_ref=c_ref, rep=rep,
               seed=seed, M=int(bank.M))
    R = {}

    def timed(name, fn):
        t0 = time.perf_counter()
        try:
            cc, ci, ok = fn()
        except Exception as e:                     # recorded as a failure, never silently dropped
            cc, ci, ok = np.nan, (np.nan, np.nan), False
            out.setdefault("errors", {})[name] = repr(e)[:200]
        R[name] = dict(c=cc, lo=ci[0], hi=ci[1], ok=bool(ok), ms=1e3 * (time.perf_counter() - t0))

    timed("Peak-TOF", lambda: cmp.peak_tof(U, z, t, rz, rt))
    timed("RANSAC-TOF", lambda: cmp.ransac_tof(U, z, t, rz, rt, rng))
    timed("Radon-TOF", lambda: cmp.radon_tof(U, z, t, rz, rt))
    timed("XCorr-TOF", lambda: cmp.xcorr_tof(U, z, t, rz, rt))
    timed("Phase-f0", lambda: cmp.phase_velocity(U, z, t, rz, rt, f0=cd["f"]))

    def w1():
        Cz, Ct = core.estimate_noise_cov(Ub, t.size, model="separable")
        A, B = core.moments(U, bank, "wave1")
        cov = core.propagate_cov(bank, Cz, Ct, "wave1")
        e = core.gmm_cue(A, B, cov, ex.theta_of("wave1", ex.C_GRID), 0.1, q_interval=False, form="wave1")
        return e.c, e.ci_c(), e.ok
    timed("W1-CUE", w1)
    out["R"] = R
    return out


def tasks(conds):
    T = []
    for cd in conds:
        for si, snr in enumerate(SNRS):
            for ci, c in enumerate(SPEEDS):
                for r in range(REPS):
                    T.append((cd["cid"], snr, c, r, 5_000_000 + 10_000 * cd["cid"] + 1000 * si + 100 * ci + r))
    return T


if __name__ == "__main__":
    nproc = int(os.environ.get("NPROC", "20"))
    t0 = time.time()
    conds = conditions()
    fields = {(cd["cid"], c): field(cd, c) for cd in conds for c in SPEEDS}
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    json.dump(conds, open(os.path.join(HERE, "results", "conditions.json"), "w"), indent=1)
    T = tasks(conds)
    done = set()
    if os.path.exists(OUT):
        for line in open(OUT):
            d = json.loads(line)
            done.add(d["seed"])
    T = [tk for tk in T if tk[4] not in done]
    print(f"{len(conds)} conditions; fields {time.time() - t0:.0f}s; {len(T)} maps on {nproc} processes",
          flush=True)
    with Pool(nproc, initializer=_init, initargs=(fields, conds)) as pool, open(OUT, "a") as f:
        for i, r in enumerate(pool.imap_unordered(run_one, T, chunksize=4)):
            f.write(json.dumps(r, default=float) + "\n")
            if (i + 1) % 200 == 0:
                f.flush()
                print(f"{i + 1}/{len(T)}  {time.time() - t0:.0f}s", flush=True)
    print(f"done in {time.time() - t0:.0f}s", flush=True)
