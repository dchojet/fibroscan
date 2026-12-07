"""CW-MWFE quickstart: simulate one transient-elastography map, estimate the shear-wave speed with W1-CUE
and the five comparators, print the results and save a figure.

    .venv\\Scripts\\python examples\\quickstart.py [output.png]

Units: depth mm, time ms, speed m/s.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))  # source checkout

import numpy as np  # noqa: E402

import cwmwfe  # noqa: E402

C_TRUE, SNR_DB, SEED = 2.0, 15.0, 2026


def main(out_png):
    # 1. a synthetic map: plane wave (50 Hz single-period source) + correlated, depth-dependent noise (N3)
    U, z, t = cwmwfe.simulate_map(c=C_TRUE, snr_db=SNR_DB, noise="N3_corr_hetero", seed=SEED)
    print(f"map: {z.size} depths x {t.size} times, true speed {C_TRUE} m/s, SNR {SNR_DB} dB")

    # 2. CW-MWFE, first-order weak form, continuous-updating GMM (frozen protocol settings)
    r = cwmwfe.estimate_speed(U, z, t, form="wave1")
    print(f"W1-CUE      c = {r.c:.3f} m/s   95% CI (sandwich) {r.ci[0]:.3f}-{r.ci[1]:.3f}"
          f"   95% CI (profile) {r.q_ci[0]:.3f}-{r.q_ci[1]:.3f}   M = {r.M} moments   ok = {r.ok}")
    print("            stage times (ms): " + ", ".join(f"{k} {v:.0f}" for k, v in r.timings_ms.items()))

    # 3. comparators on the same map and ROI
    for name, (c, ci, ok) in cwmwfe.run_comparators(U, z, t).items():
        ci_txt = f"{ci[0]:.3f}-{ci[1]:.3f}" if np.all(np.isfinite(ci)) else "n/a"
        print(f"{name:<11} c = {c:.3f} m/s   95% CI {ci_txt}   ok = {bool(ok)}")

    # 4. figure: map and CUE objective
    try:
        import matplotlib
        matplotlib.use("Agg")
        import matplotlib.pyplot as plt
    except ImportError:
        print("matplotlib not installed; skipping the figure")
        return
    fig, ax = plt.subplots(1, 2, figsize=(9, 3.6), constrained_layout=True)
    Ub = U - np.median(U[:, t < 0], axis=1, keepdims=True)
    v = np.percentile(np.abs(Ub), 99)
    ax[0].imshow(Ub, aspect="auto", origin="upper", extent=(t[0], t[-1], z[-1], z[0]), cmap="RdBu_r",
                 vmin=-v, vmax=v)
    ax[0].set(xlabel="time (ms)", ylabel="depth (mm)", title="displacement map")
    cs = np.linspace(0.8 * r.c, 1.2 * r.c, 161)
    q = np.array([r.objective(-c) for c in cs])
    ax[1].plot(cs, q - q.min(), color="#257de0", lw=1.2)
    ax[1].axhline(3.841, color="#8a8a8a", lw=0.8, ls="--")
    ax[1].axvspan(*r.q_ci, color="#257de0", alpha=0.12, lw=0)
    ax[1].axvline(C_TRUE, color="#191919", lw=0.8)
    ax[1].set(xlabel="speed c (m/s)", ylabel="Q(c) - min Q", title="CUE objective and 95% interval")
    fig.savefig(out_png, dpi=150)
    print("saved", out_png)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                                             "quickstart.png"))
