"""
P2 — export of the simulated transient-elastography dataset (the P1 frozen-protocol test maps E1-E3 and
the post-hoc E5 maps) with ground truth, noise-model parameters and every estimator output, plus a
technical validation.

  python papers/p2_data/export.py   -> papers/p2_data/dataset/  and  papers/p2_data/results/validation.json
"""
import os

os.environ.setdefault("OPENBLAS_NUM_THREADS", "4")

import csv
import hashlib
import json
import sys
import time

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)
os.chdir(ROOT)

import comparators as cmp            # noqa: E402
import experiment as ex              # noqa: E402
import extra                         # noqa: E402
import forward as fw                 # noqa: E402

DS = os.path.join(HERE, "dataset")
RES = os.path.join(HERE, "results")
EXP_FILE = {"E1_snr": "maps_E1_snr.npz", "E2_noise": "maps_E2_noise.npz",
            "E3_mismatch": "maps_E3_mismatch.npz", "E5_speed5": "maps_E5_speed5.npz"}


def load_rows():
    rows = {}
    for fn in ("results/mc_raw.jsonl", "results/e5_raw.jsonl"):
        for line in open(fn):
            d = json.loads(line)
            rows[d["seed"]] = d
    for line in open("results/extra_raw.jsonl"):
        d = json.loads(line)
        rows[d["seed"]]["R"].update(d["R"])
    return rows


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def nominal_corr(F, lags):
    C = F @ F.T
    n = C.shape[0]
    mid = n // 2
    return [float(C[mid, mid + k] / C[mid, mid]) for k in lags]


def empirical_corr(E, axis, lags):
    """Mean normalised autocorrelation of noise E (maps x Nz x Nt) along an axis, after removing the
    depth-dependent scale."""
    E = E - E.mean(axis=axis, keepdims=True)
    E = E / E.std(axis=2, keepdims=True)                      # remove the depth-dependent scale
    out = []
    v = float(np.mean(E * E))
    for k in lags:
        if axis == 2:
            a, b = E[:, :, :E.shape[2] - k], E[:, :, k:]
        else:
            a, b = E[:, :E.shape[1] - k, :], E[:, k:, :]
        out.append(float(np.mean(a * b)) / v)
    return out


if __name__ == "__main__":
    t0 = time.time()
    os.makedirs(DS, exist_ok=True)
    os.makedirs(RES, exist_ok=True)
    rows = load_rows()
    fields = ex.make_fields()
    z, t = fw.export_grid()
    fields[("plane", extra.C5)] = (fw.plane_elastic(z, t, extra.C5), extra.C5)
    ex._init(fields)
    print(f"{len(rows)} maps; fields ready {time.time() - t0:.0f}s", flush=True)

    # noise-free reference fields
    keys = sorted(fields)
    np.savez_compressed(os.path.join(DS, "clean_fields.npz"), z_mm=z, t_ms=t,
                        u=np.stack([fields[k][0] for k in keys]).astype(np.float32),
                        model=np.array([k[0] for k in keys]), c_true=np.array([k[1] for k in keys]),
                        c_ref=np.array([fields[k][1] for k in keys]))

    meta, est = [], []
    regen = {"Peak-TOF": [], "XCorr-TOF": []}
    snr_emp = {}
    noise_samples = {k: [] for k in ex.NOISE}
    for exp, fname in EXP_FILE.items():
        sel = sorted((d for d in rows.values() if d["exp"] == exp),
                     key=lambda d: (d["model"], d["noise"], d["snr"], d["c_true"], d["rep"]))
        maps = np.empty((len(sel), z.size, t.size), np.float32)
        for i, d in enumerate(sel):
            task = (d["exp"], d["model"], d["noise"], d["snr"], d["c_true"], d["rep"], d["seed"])
            U, c_ref = extra.regen_map(task)
            maps[i] = U
            u = fields[(d["model"], d["c_true"])][0]
            zm, tm = ex.G["roi_zmask"], ex.G["roi_tmask"]
            peak = float(np.abs(u[np.ix_(zm, tm)]).max())
            nm = ex.G["noise"][d["noise"]]
            lev = fw.level_for_snr(peak, nm.s_shape[zm], d["snr"])
            E = nm.sample(np.random.default_rng(d["seed"]), lev, peak)        # raw generator output
            Es = U.astype(np.float64) - u                                      # as stored (baseline removed)
            for tag, X in (("raw", E), ("stored", Es)):
                s_emp = 20 * np.log10(peak / np.sqrt(np.mean(X[np.ix_(zm, tm)] ** 2)))
                snr_emp.setdefault(f"{tag}|{d['noise']}|{d['snr']}", []).append(s_emp)
            if d["model"] == "plane" and d["snr"] == 15 and len(noise_samples[d["noise"]]) < 60:
                noise_samples[d["noise"]].append(E[zm][:, tm].astype(np.float32))
            U32 = maps[i].astype(np.float64)
            for name, fn in (("Peak-TOF", cmp.peak_tof), ("XCorr-TOF", cmp.xcorr_tof)):
                c32 = fn(U32, z, t, ex.ROI_Z, ex.ROI_T)[0]
                c0 = d["R"][name]["c"]
                regen[name].append(abs(c32 - c0) / c0 if np.isfinite(c0) and np.isfinite(c32) else
                                   (0.0 if np.isfinite(c0) == np.isfinite(c32) else np.inf))
            meta.append(dict(map_id=d["seed"], experiment=exp, file=fname, index=i, forward_model=d["model"],
                             noise_model=d["noise"], snr_db=d["snr"], c_true_m_s=d["c_true"],
                             c_ref_m_s=round(d["c_ref"], 6), replicate=d["rep"], seed=d["seed"]))
            for m, r in sorted(d["R"].items()):
                ms_ = r.get("ms")
                if ms_ is None:
                    ms_ = {"Peak-TOF": d.get("rt_peak_ms"), "RANSAC-TOF": d.get("rt_ransac_ms"),
                           "Radon-TOF": d.get("rt_radon_ms"), "W1-CUE": d.get("rt_W1_cue_ms"),
                           "W2-CUE": d.get("rt_W2_cue_ms")}.get(m)
                est.append(dict(map_id=d["seed"], estimator=m, c_hat=r["c"], ci_lo=r.get("lo"),
                                ci_hi=r.get("hi"), ok=int(bool(r.get("ok"))),
                                runtime_ms=None if ms_ is None else round(ms_, 3)))
        np.savez(os.path.join(DS, fname), U=maps, z_mm=z, t_ms=t, map_id=np.array([d["seed"] for d in sel]))
        print(f"{exp}: {len(sel)} maps written {time.time() - t0:.0f}s", flush=True)

    with open(os.path.join(DS, "metadata.csv"), "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(meta[0]))
        w.writeheader()
        w.writerows(meta)

    def fmt(v):
        if v is None or (isinstance(v, float) and not np.isfinite(v)):
            return ""
        return f"{v:.6g}" if isinstance(v, float) else v
    with open(os.path.join(DS, "estimates.csv"), "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(est[0]))
        w.writeheader()
        for r in est:
            w.writerow({k: fmt(v) for k, v in r.items()})

    json.dump(dict(grid=dict(z_mm=[float(z[0]), float(z[-1]), 0.5], t_ms=[float(t[0]), float(t[-1]), 1 / 6],
                             Nz=int(z.size), Nt=int(t.size)),
                   roi=dict(z_mm=ex.ROI_Z, t_ms=ex.ROI_T), source=dict(type="single-period sine", f_hz=50),
                   noise_models=ex.NOISE, kv_eta_mm2_per_ms=ex.ETA_KV, layered=dict(ratio=ex.LAYER_RATIO,
                                                                                     z_interface_mm=ex.Z_IF),
                   speeds_m_s=list(ex.SPEEDS) + [extra.C5],
                   seeds="E1-E3: 1,000,000 + k (experiment.tasks_main); E5: 3,000,000 + 100*SNR + rep",
                   frozen_params=json.load(open("results/frozen_params.json"))),
              open(os.path.join(DS, "simulation_parameters.json"), "w"), indent=1, default=list)

    # technical validation
    lags_t, lags_z = list(range(0, 31, 2)), list(range(0, 11))
    corr = {}
    for nk, L in noise_samples.items():
        if not L:
            continue
        E = np.stack(L).astype(np.float64)
        nm = ex.G["noise"][nk]
        corr[nk] = dict(lags_t=lags_t, emp_t=empirical_corr(E, 2, lags_t), nom_t=nominal_corr(nm.Ft, lags_t),
                        lags_z=lags_z, emp_z=empirical_corr(E, 1, lags_z), nom_z=nominal_corr(nm.Fz, lags_z),
                        n_maps=len(L))
    V = dict(n_maps=len(meta), n_estimates=len(est),
             regen={k: dict(n=len(v), frac_rel_diff_lt_1e6=float(np.mean(np.array(v) < 1e-6)),
                            frac_rel_diff_lt_1e3=float(np.mean(np.array(v) < 1e-3)),
                            max_rel_diff=float(np.max(np.array(v)[np.isfinite(v)])),
                            n_inf=int(np.sum(~np.isfinite(v)))) for k, v in regen.items()},
             snr={k: dict(n=len(v), nominal=float(k.split("|")[2]), mean=float(np.mean(v)),
                          sd=float(np.std(v, ddof=1)), p05=float(np.percentile(v, 5)),
                          p95=float(np.percentile(v, 95))) for k, v in sorted(snr_emp.items())},
             corr=corr)
    json.dump(V, open(os.path.join(RES, "validation.json"), "w"), indent=1)

    with open(os.path.join(DS, "SHA256SUMS.txt"), "w") as f:
        for fn in sorted(os.listdir(DS)):
            if fn != "SHA256SUMS.txt":
                f.write(f"{sha256(os.path.join(DS, fn))}  {fn}\n")
    print(f"done {time.time() - t0:.0f}s", flush=True)
