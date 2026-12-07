"""
Runtime and memory benchmarks of the W1-CUE pipeline for the software paper (P3).

    .venv\\Scripts\\python papers\\p3_software\\bench.py            # all benchmarks -> results/bench.json
    .venv\\Scripts\\python papers\\p3_software\\bench.py worker '<json>'   (internal)

Each configuration runs in a fresh subprocess with a fixed number of BLAS threads (at most 8; another job
uses the remaining cores), so that the process peak working set refers to that configuration only.

Stages timed (median of repeated runs, wall clock, time.perf_counter):
  bank       core.build_bank
  noise_cov  core.estimate_noise_cov (separable Matern) on the pre-excitation segment
  moments    core.moments (W1)
  propagate  core.propagate_cov (Kronecker-structured)
  cue        core.gmm_cue scan + Brent, without variance (want_var=False, q_interval=False)
  variance   weighting matrix + many-moment sandwich variance, exactly as in core.gmm_cue
  profile    distance-type interval {Q(th) - Q(th_hat) <= 3.84}, same loop as in core.gmm_cue
Per-stage allocation peaks are measured separately with tracemalloc (NumPy registers its buffers with
tracemalloc); the process peak working set (psutil) is reported per configuration.
"""
import json
import os
import platform
import statistics
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
OUT = os.path.join(HERE, "results")
MAX_THREADS = 8


# ----------------------------------------------------------------------------------------------- worker
def _median_time(fn, reps):
    ts, out = [], None
    for _ in range(reps):
        t0 = time.perf_counter()
        out = fn()
        ts.append(1e3 * (time.perf_counter() - t0))
    return statistics.median(ts), ts, out


def worker(cfg):
    sys.path.insert(0, ROOT)
    import tracemalloc

    import numpy as np
    import psutil
    from scipy.optimize import brentq

    import core
    import cwmwfe
    import forward as fw

    proc = psutil.Process()
    dz, fs = cfg.get("dz", 0.5), cfg.get("fs", 6.0)
    z, t = fw.export_grid(dz=dz, fs_khz=fs)
    hz, ht, step = tuple(cfg.get("hz", (4.0, 7.0, 12.0))), tuple(cfg.get("ht", (3.0, 6.0, 10.0))), cfg.get("step", 1.0)
    U, z, t = cwmwfe.simulate_map(c=2.0, snr_db=15.0, noise="N3_corr_hetero", seed=cfg.get("seed", 2026), z=z, t=t)
    base = t < 0
    Ub = U[:, base]
    U0 = U - np.median(Ub, axis=1, keepdims=True)
    lam = 0.1
    grid = -cwmwfe.pipeline.speed_grid()
    reps_small, reps_big = cfg.get("reps_small", 5), cfg.get("reps_big", 3)
    wset0 = proc.memory_info().wset

    # count objective evaluations
    n_eval = {"n": 0}
    orig = core.cue_objective

    def counted(*a, **k):
        Q = orig(*a, **k)

        def Qc(th):
            n_eval["n"] += 1
            return Q(th)
        return Qc

    core.cue_objective = counted

    st = {}
    st["bank"], _, bank = _median_time(lambda: core.build_bank(z, t, (25.0, 65.0), (0.0, 90.0), hz, ht, step_frac=step),
                                       reps_small)
    st["noise_cov"], _, (Cz, Ct) = _median_time(lambda: core.estimate_noise_cov(Ub, t.size, model="separable"),
                                                reps_small)
    st["moments"], _, (A, B) = _median_time(lambda: core.moments(U0, bank, "wave1"), reps_small)
    st["propagate"], _, cov = _median_time(lambda: core.propagate_cov(bank, Cz, Ct, "wave1"), reps_small)
    n_eval["n"] = 0
    st["cue"], _, est = _median_time(lambda: core.gmm_cue(A, B, cov, grid, lam, want_var=False, form="wave1"),
                                     reps_big)
    n_cue = n_eval["n"] / reps_big
    th = est.p

    def variance():
        W = core._weight(cov.g(th), lam, "full")
        num, den = core._ratio(A, B, W, cov, True)
        return core.gmm_variance(A, W, cov, th, den, True)

    st["variance"], _, var = _median_time(variance, reps_big)
    Q = orig(A, B, cov, lam)
    q0 = Q(th)

    def profile():
        f = lambda x: Q(x) - q0 - 3.841459
        ends, nev = [], 0
        for side in (-1, 1):
            step_ = 0.02 * abs(th)
            x_in, x_out = th, th + side * step_
            while f(x_out) < 0 and abs(x_out - th) < 0.9 * abs(th):
                x_in, x_out = x_out, x_out + side * step_
                step_ *= 1.6
            ends.append(brentq(f, *sorted((x_in, x_out))) if f(x_out) >= 0 else np.nan)
        return tuple(sorted(ends))

    st["profile"], _, qci = _median_time(profile, reps_big)
    # single-evaluation cost of Q (Cholesky of the M x M shrunk covariance + triangular solve)
    st["Q_eval"], _, _ = _median_time(lambda: Q(th), max(reps_big, 5))
    wset_peak = proc.memory_info().peak_wset
    moment_cov_MB = float(sum(a.nbytes for a in (cov.S_AA, cov.S_BB, cov.S_AB, cov.S_X, cov._buf)) / 2 ** 20)
    del cov, est
    Q = None                     # free the timing-pass covariance before the tracemalloc pass

    # tracemalloc pass (separate, so that tracing overhead does not affect the timings)
    mem = {}
    tracemalloc.start()

    def traced(name, fn):
        tracemalloc.reset_peak()
        cur0 = tracemalloc.get_traced_memory()[0]
        out = fn()
        mem[name] = (tracemalloc.get_traced_memory()[1] - cur0) / 2 ** 20
        return out

    bank2 = traced("bank", lambda: core.build_bank(z, t, (25.0, 65.0), (0.0, 90.0), hz, ht, step_frac=step))
    Cz2, Ct2 = traced("noise_cov", lambda: core.estimate_noise_cov(Ub, t.size, model="separable"))
    A2, B2 = traced("moments", lambda: core.moments(U0, bank2, "wave1"))
    cov2 = traced("propagate", lambda: core.propagate_cov(bank2, Cz2, Ct2, "wave1"))
    est2 = traced("cue", lambda: core.gmm_cue(A2, B2, cov2, grid, lam, want_var=False, form="wave1"))
    Q = orig(A2, B2, cov2, lam)  # used by profile() through the closure
    q0 = Q(th)

    def variance2():
        W = core._weight(cov2.g(est2.p), lam, "full")
        num, den = core._ratio(A2, B2, W, cov2, True)
        return core.gmm_variance(A2, W, cov2, est2.p, den, True)

    traced("variance", variance2)
    traced("profile", profile)
    tracemalloc.stop()
    se = float(np.sqrt(var))
    return dict(cfg=cfg, Nz=int(z.size), Nt=int(t.size), Kz=int(bank.hz.size), Kt=int(bank.ht.size), M=int(bank.M),
                stage_ms=st, n_Q_cue=n_cue, stage_alloc_peak_MB=mem,
                moment_cov_MB=moment_cov_MB,
                wset_start_MB=wset0 / 2 ** 20, wset_peak_MB=wset_peak / 2 ** 20,
                c_hat=float(-th), ci_sandwich=[float(-th - 1.959964 * se), float(-th + 1.959964 * se)],
                ci_profile=[float(-qci[1]), float(-qci[0])],
                threads=os.environ.get("OPENBLAS_NUM_THREADS"))


def dense_worker(cfg):
    """Kronecker propagation vs a dense-covariance baseline Cov(vec E) = Cz (x) Ct on a small grid."""
    sys.path.insert(0, ROOT)
    import tracemalloc

    import numpy as np

    import core
    import forward as fw

    z, t = fw.export_grid(dz=cfg["dz"], fs_khz=cfg["fs"])
    bank = core.build_bank(z, t, (25.0, 65.0), (0.0, 90.0), (4.0, 7.0, 12.0), (3.0, 6.0, 10.0), step_frac=1.0)
    rng = np.random.default_rng(1)
    E = rng.standard_normal((z.size, t.size))
    Cz, Ct = core.estimate_noise_cov(E[:, t < 0], t.size)
    (azd, atd), (bzd, btd) = core.FORMS["wave1"]

    def dense():
        C = np.kron(Cz, Ct)                                       # N x N, N = Nz * Nt
        # dense M x N moment operators, row m = vec(phi_m weights) (row-major, matching kron(Cz, Ct))
        LA = (bank.Pz[azd][:, None, bank.iz] * bank.Pt[atd][None, :, bank.it]).reshape(-1, bank.M).T
        LB = (bank.Pz[bzd][:, None, bank.iz] * bank.Pt[btd][None, :, bank.it]).reshape(-1, bank.M).T
        CA, CB = LA @ C, LB @ C
        del C
        return CA @ LA.T, CB @ LB.T, CA @ LB.T

    def kron():
        return core.propagate_cov(bank, Cz, Ct, "wave1")

    reps = cfg.get("reps", 3)
    t_k, _, cov = _median_time(kron, reps)
    t_d, _, (SAA, SBB, SAB) = _median_time(dense, reps)
    err = max(float(np.abs(a - b).max() / np.abs(b).max()) for a, b in
              ((cov.S_AA, SAA), (cov.S_BB, SBB), (cov.S_AB, SAB)))
    tracemalloc.start()
    tracemalloc.reset_peak()
    kron()
    mk = tracemalloc.get_traced_memory()[1] / 2 ** 20
    tracemalloc.reset_peak()
    dense()
    md = tracemalloc.get_traced_memory()[1] / 2 ** 20
    tracemalloc.stop()
    N = z.size * t.size
    return dict(cfg=cfg, Nz=int(z.size), Nt=int(t.size), N=int(N), M=int(bank.M), kron_ms=t_k, dense_ms=t_d,
                speedup=t_d / t_k, kron_alloc_peak_MB=mk, dense_alloc_peak_MB=md, max_rel_diff=err,
                threads=os.environ.get("OPENBLAS_NUM_THREADS"))


# ----------------------------------------------------------------------------------------------- driver
def run_sub(kind, cfg, threads):
    import psutil
    env = dict(os.environ, OPENBLAS_NUM_THREADS=str(threads), OMP_NUM_THREADS=str(threads),
               MKL_NUM_THREADS=str(threads), PYTHONPATH=ROOT)
    cpu_before = psutil.cpu_percent(1.0)                # system load just before this configuration
    r = subprocess.run([sys.executable, os.path.abspath(__file__), kind, json.dumps(cfg)], env=env,
                       capture_output=True, text=True, timeout=3600)
    if r.returncode != 0:
        print(r.stderr[-3000:])
        raise RuntimeError(f"{kind} {cfg} failed")
    out = json.loads(r.stdout.strip().splitlines()[-1])
    out["system_cpu_percent_before"] = cpu_before
    return out


def machine_info():
    import numpy as np
    import psutil
    import scipy
    cpu = subprocess.run(["powershell", "-NoProfile", "-Command",
                          "(Get-CimInstance Win32_Processor | Select-Object -First 1).Name"],
                         capture_output=True, text=True).stdout.strip() if os.name == "nt" else platform.processor()
    try:
        cfg = np.show_config(mode="dicts")
        blas = cfg["Build Dependencies"]["blas"]
        blas = f"{blas.get('name')} {blas.get('version')}"
    except Exception:  # noqa: BLE001
        blas = "unknown"
    return dict(cpu=cpu, physical_cores=psutil.cpu_count(logical=False), logical_cpus=psutil.cpu_count(),
                ram_GB=psutil.virtual_memory().total / 2 ** 30, os=platform.platform(),
                python=platform.python_version(), numpy=np.__version__, scipy=scipy.__version__, blas=blas,
                max_blas_threads_used=MAX_THREADS)


def load_snapshot():
    import psutil
    vm = psutil.virtual_memory()
    return dict(time=time.strftime("%Y-%m-%d %H:%M:%S"), cpu_percent_1s=psutil.cpu_percent(1.0),
                ram_available_GB=vm.available / 2 ** 30)


def main():
    os.makedirs(OUT, exist_ok=True)
    fn = os.path.join(OUT, "bench.json")
    res = json.load(open(fn)) if os.path.exists(fn) else {}
    res["machine"] = machine_info()
    res.setdefault("load", []).append(dict(phase="start", **load_snapshot()))

    def save():
        json.dump(res, open(fn, "w"), indent=1)

    # (a) number of moments M (default grid 101 x 601)
    banks = [((12.0,), (10.0,), 1.0), ((7.0,), (6.0,), 1.0), ((7.0, 12.0), (6.0, 10.0), 1.0),
             ((4.0, 7.0, 12.0), (3.0, 6.0, 10.0), 1.5), ((4.0, 7.0, 12.0), (3.0, 6.0, 10.0), 1.0),
             ((4.0, 7.0, 12.0), (3.0, 6.0, 10.0), 0.75), ((4.0, 7.0, 12.0), (3.0, 6.0, 10.0), 0.6),
             ((4.0, 7.0, 12.0), (3.0, 6.0, 10.0), 0.5)]
    for threads in (1, MAX_THREADS):
        key = f"vs_M_threads{threads}"
        done = {json.dumps(r["cfg"]) for r in res.get(key, [])}
        for hz, ht, step in banks:
            cfg = dict(hz=hz, ht=ht, step=step)
            if json.dumps(cfg) in done:
                continue
            r = run_sub("worker", cfg, threads)
            print(key, r["M"], {k: round(v, 1) for k, v in r["stage_ms"].items()}, flush=True)
            res.setdefault(key, []).append(r)
            save()
    # (b) grid size (frozen bank, M = 765)
    key = f"vs_grid_threads{MAX_THREADS}"
    done = {json.dumps(r["cfg"]) for r in res.get(key, [])}
    for dz in (1.0, 0.5, 0.25):
        for fs in (3.0, 6.0, 12.0):
            cfg = dict(dz=dz, fs=fs)
            if json.dumps(cfg) in done:
                continue
            r = run_sub("worker", cfg, MAX_THREADS)
            print(key, r["Nz"], r["Nt"], {k: round(v, 1) for k, v in r["stage_ms"].items()}, flush=True)
            res.setdefault(key, []).append(r)
            save()
    # (c) Kronecker vs dense covariance propagation (small grids; dense Cov(vec E) is N x N)
    key = f"kron_vs_dense_threads{MAX_THREADS}"
    done = {json.dumps(r["cfg"]) for r in res.get(key, [])}
    for dz, fs in ((5.0, 1.0), (2.5, 1.0), (2.5, 2.0), (2.0, 2.0)):
        cfg = dict(dz=dz, fs=fs)
        if json.dumps(cfg) in done:
            continue
        r = run_sub("dense", cfg, MAX_THREADS)
        print(key, r["N"], round(r["kron_ms"], 1), round(r["dense_ms"], 1), f"{r['max_rel_diff']:.1e}", flush=True)
        res.setdefault(key, []).append(r)
        save()
    res["load"].append(dict(phase="end", **load_snapshot()))
    save()
    print("saved", fn)


if __name__ == "__main__":
    if len(sys.argv) > 2 and sys.argv[1] == "worker":
        print(json.dumps(worker(json.loads(sys.argv[2]))))
    elif len(sys.argv) > 2 and sys.argv[1] == "dense":
        print(json.dumps(dense_worker(json.loads(sys.argv[2]))))
    else:
        main()
