"""Monte Carlo on simulated RF: accuracy and CI coverage of W1-CUE (with/without overdispersion scaling)
for candidate banks, and XCorr-TOF. Usage: python mc_calib.py [reps]"""
import json
import os
import sys
from multiprocessing import Pool

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import te_ref                       # noqa: E402
import rf_sim                       # noqa: E402
import core                         # noqa: E402

BANKS = {"full": ((4.0, 7.0, 12.0), (3.0, 6.0, 10.0)), "c_7-12x6-10": ((7.0, 12.0), (6.0, 10.0)),
         
         }


def one(task):
    nl, c, rep, probe, snr = task
    cfg = te_ref.cfg_of()
    rng = np.random.default_rng(7_000_000 + rep * 1000 + int(c * 10) * 10 + nl)
    rf = rf_sim.simulate_rf(c, n_lines=nl, rng=rng, probe_um=probe, snr_db=snr,
                            amp_um=float(rng.uniform(15, 40)))
    m = te_ref.strain_map(rf, cfg)
    S, z, t = m["e"], m["z"], m["t"]
    roi_t = (0.0, float(min(cfg["roi_t_max"], t[-1])))
    out = dict(nl=nl, c=c, rep=rep)
    xc, _, okx = te_ref.cmp.xcorr_tof(S, z, t, cfg["roi_z"], roi_t)
    out["xcorr"] = xc
    base = t < 0
    Cz, Ct = core.estimate_noise_cov(S[:, base], t.size, model="separable")
    for name, (hz, ht) in BANKS.items():
        bank = core.build_bank(z, t, cfg["roi_z"], roi_t, hz, ht, 1.0, q=cfg["q"])
        A, B = core.moments(S, bank, "wave1")
        cov = core.propagate_cov(bank, Cz, Ct, "wave1")
        e = core.gmm_cue(A, B, cov, -te_ref.C_GRID, cfg["lam"], form="wave1")
        Q = core.cue_objective(A, B, cov, cfg["lam"])(e.p)
        # delete-one-group jackknife over depth groups of moments (test-function centre)
        zc = bank.zc[bank.iz]
        J = 5
        edges = np.linspace(cfg["roi_z"][0], cfg["roi_z"][1], J + 1)
        grp = np.clip(np.searchsorted(edges, zc, side="right") - 1, 0, J - 1)
        cj = []
        for j in range(J):
            mk = grp != j
            if mk.sum() < 4:
                continue
            ej = core.gmm_cue(A[mk], B[mk], cov.subset(mk), -te_ref.C_GRID, cfg["lam"], want_var=False,
                              form="wave1")
            cj.append(ej.c)
        cj = np.array(cj)
        Jn = cj.size
        se_jk = float(np.sqrt((Jn - 1) / Jn * np.sum((cj - cj.mean()) ** 2))) if Jn >= 3 else np.nan
        out[name] = dict(c=e.c, se=float(np.sqrt(e.var_p)), Q=float(Q), M=int(bank.M), se_jk=se_jk, Jn=int(Jn))
    return out


if __name__ == "__main__":
    reps = int(sys.argv[1]) if len(sys.argv) > 1 else 20
    tasks = [(nl, c, r, float(p), snr) for nl in (160, 120) for c in (1.0, 1.5, 2.0, 3.0, 4.0)
             for r, (p, snr) in enumerate([(np.random.default_rng(r).uniform(0, 2000),
                                             np.random.default_rng(r + 99).uniform(15, 35)) for r in range(reps)])]
    with Pool(int(os.environ.get("NPROC", "12"))) as pool:
        res = pool.map(one, tasks, chunksize=2)
    out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "mc_calib.json")
    json.dump(res, open(out, "w"), indent=0)
    for nl in (160, 120):
        R = [r for r in res if r["nl"] == nl]
        print(f"=== {nl} lines")
        for name in ["xcorr"] + list(BANKS):
            rel = np.array([(r[name] if name == "xcorr" else r[name]["c"]) / r["c"] - 1 for r in R])
            line = f"{name:13s} RMSE {100*np.sqrt(np.nanmean(rel**2)):5.2f}%  bias {100*np.nanmean(rel):+5.2f}%"
            if name != "xcorr":
                M = np.median([r[name]["M"] for r in R])
                cov0 = np.mean([abs(r[name]["c"] - r["c"]) <= 1.96 * r[name]["se"] for r in R])
                k = np.array([max(1.0, r[name]["Q"] / (r[name]["M"] - 1)) for r in R])
                cov1 = np.mean([abs(r[name]["c"] - r["c"]) <= 1.96 * r[name]["se"] * np.sqrt(kk) for r, kk in zip(R, k)])
                line += f"  M~{M:.0f}  cover {100*cov0:4.0f}% -> scaled {100*cov1:4.0f}%  disp med {np.median(k):.1f}"
                from scipy.stats import t as tdist
                cjk = np.mean([abs(r[name]["c"] - r["c"]) <= tdist.ppf(0.975, max(r[name]["Jn"] - 1, 1)) * r[name]["se_jk"]
                               for r in R])
                cmx = np.mean([abs(r[name]["c"] - r["c"]) <= max(tdist.ppf(0.975, max(r[name]["Jn"] - 1, 1)) * r[name]["se_jk"],
                                                                  1.96 * r[name]["se"] * np.sqrt(max(1, r[name]["Q"] / (r[name]["M"] - 1))))
                               for r in R])
                wjk = np.median([2 * tdist.ppf(0.975, max(r[name]["Jn"] - 1, 1)) * r[name]["se_jk"] / r["c"] for r in R])
                line += f"\n               jackknife cover {100*cjk:4.0f}% (median width {100*wjk:.1f}% of c); max(jk, scaled) {100*cmx:4.0f}%"
            print(line)
            per_c = []
            for c in (1.0, 1.5, 2.0, 3.0, 4.0):
                rc = np.array([(r[name] if name == "xcorr" else r[name]["c"]) / r["c"] - 1 for r in R if r["c"] == c])
                per_c.append(f"{c:g}:{100*np.sqrt(np.nanmean(rc**2)):.1f}%")
            print("      RMSE by speed  " + "  ".join(per_c))
