"""P4 analysis: per condition x SNR x speed x estimator summaries -> results/summary.json, and figures."""
import json
import os
from collections import defaultdict

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt                     # noqa: E402
import numpy as np                                  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
RES, FIG = os.path.join(HERE, "results"), os.path.join(HERE, "figures")
os.makedirs(FIG, exist_ok=True)
EST = ["Peak-TOF", "RANSAC-TOF", "Radon-TOF", "XCorr-TOF", "Phase-f0", "W1-CUE"]
WITH_CI = ["Peak-TOF", "RANSAC-TOF", "XCorr-TOF", "Phase-f0", "W1-CUE"]
INK, GREY, ORANGE, GREEN, BLUE = "#191919", "#8a8a8a", "#f47230", "#00b894", "#257de0"
STY = {"Peak-TOF": dict(color=GREY, ls="--", marker="v", lw=1.1),
       "RANSAC-TOF": dict(color=ORANGE, ls="-", marker="s", lw=1.2),
       "Radon-TOF": dict(color=GREY, ls=":", marker="D", lw=1.2),
       "XCorr-TOF": dict(color=GREEN, ls="-", marker="o", lw=1.4),
       "Phase-f0": dict(color=BLUE, ls="-", marker="^", lw=1.2),
       "W1-CUE": dict(color=INK, ls="-", marker="o", lw=2.0)}
LAB = {"Peak-TOF": "Peak TOF", "RANSAC-TOF": "RANSAC TOF", "Radon-TOF": "Radon TOF", "XCorr-TOF": "XCorr TOF",
       "Phase-f0": "Phase gradient", "W1-CUE": "Weak-form GMM"}
plt.rcParams.update({"font.family": "serif", "font.serif": ["Times New Roman", "DejaVu Serif"], "font.size": 8.5,
                     "axes.linewidth": 0.6, "axes.spines.top": False, "axes.spines.right": False,
                     "savefig.dpi": 300, "savefig.bbox": "tight", "legend.frameon": False})
RNG = np.random.default_rng(2026)


def kv_speeds(c0, eta, f):
    """phase and group velocity of u_tt = c0^2 u_zz + eta u_zzt at frequency f (kHz)."""
    if eta == 0:
        return c0, c0
    w = 2 * np.pi * f
    k = lambda w_: (w_ / np.sqrt(c0 ** 2 + 1j * w_ * eta)).real        # noqa: E731
    dw = 1e-6 * w
    return w / k(w), 2 * dw / (k(w + dw) - k(w - dw))


def boot_ci(x, fn, B=1000):
    x = np.asarray(x)
    if x.size < 3:
        return [np.nan, np.nan]
    idx = RNG.integers(0, x.size, (B, x.size))
    v = np.array([fn(x[i]) for i in idx])
    return [float(np.percentile(v, 2.5)), float(np.percentile(v, 97.5))]


def summarise():
    rows = [json.loads(l) for l in open(os.path.join(RES, "bench_raw.jsonl"))]
    conds = {d["cid"]: d for d in json.load(open(os.path.join(RES, "conditions.json")))}
    G = defaultdict(list)
    for r in rows:
        for e in EST:
            G[(r["cid"], r["snr"], r["c0"], e)].append((r, r["R"][e]))
            G[(r["cid"], r["snr"], "all", e)].append((r, r["R"][e]))
    S = {}
    for (cid, snr, c0, e), L in G.items():
        cref = np.array([r["c_ref"] for r, _ in L])
        c = np.array([x["c"] for _, x in L], float)
        ok = np.array([bool(x["ok"]) and np.isfinite(x["c"]) for _, x in L])
        fin = np.isfinite(c)
        rel = 100 * (c[fin] - cref[fin]) / cref[fin]
        d = dict(n=len(L), fail=100 * float(np.mean(~ok)), n_finite=int(fin.sum()),
                 bias=float(np.mean(rel)) if rel.size else np.nan,
                 rmse=float(np.sqrt(np.mean(rel ** 2))) if rel.size else np.nan,
                 mdae=float(np.median(np.abs(rel))) if rel.size else np.nan,
                 ms=float(np.median([x["ms"] for _, x in L])))
        if c0 == "all":
            d["rmse_ci"] = boot_ci(rel, lambda v: np.sqrt(np.mean(v ** 2)), B=600)
        if e in WITH_CI:
            lo = np.array([x["lo"] for _, x in L], float)
            hi = np.array([x["hi"] for _, x in L], float)
            has = np.isfinite(lo) & np.isfinite(hi)
            hit = has & (lo <= cref) & (cref <= hi)
            d["cover"] = 100 * float(np.mean(hit))             # missing interval counts as non-covering
            d["width"] = float(np.median(100 * (hi[has] - lo[has]) / cref[has])) if has.any() else np.nan
        cd = conds[cid]
        if cd["eta"] > 0 and c0 != "all":
            cp, cg = kv_speeds(c0, cd["eta"], cd["f"])
            m = float(np.median(c[fin])) if fin.any() else np.nan
            d.update(c_phase=cp, c_group=cg, c0=c0, median_est=m)
        S[f"{cid}|{snr}|{c0}|{e}"] = d
    json.dump(dict(S=S, conds=conds, n_maps=len(rows)), open(os.path.join(RES, "summary.json"), "w"), indent=0,
              default=float)
    return S, conds, rows


FACTORS = [("freq_elastic", "Excitation frequency (Hz)", "(a) Frequency, elastic"),
           ("viscosity", "Viscosity η (Pa·s)", "(b) Viscosity at 50 Hz"),
           ("frame_rate", "Frame rate (kHz)", "(c) Frame rate"),
           ("roi_length", "ROI length (mm)", "(d) ROI length"),
           ("noise_corr_t", "Noise correlation σt (ms)", "(e) Temporal noise correlation"),
           ("noise_corr_z", "Noise correlation σz (mm)", "(f) Depth noise correlation")]


def levels(conds, factor):
    """(x value, cid) pairs for a factor, including the baseline at its natural level."""
    base = [cd for cd in conds.values() if cd["factor"] == "baseline"][0]
    L = [cd for cd in conds.values() if cd["factor"] == factor]
    if factor == "viscosity":
        L = L + [cd for cd in conds.values() if cd["factor"] == "freq_kv" and abs(cd["f"] - 0.05) < 1e-9]
    L = L + [base]
    xf = {"freq_elastic": lambda d: 1e3 * d["f"], "viscosity": lambda d: d["eta"],
          "frame_rate": lambda d: d["fs"], "roi_length": lambda d: d["roi_z"][1] - d["roi_z"][0],
          "noise_corr_t": lambda d: d["st_ms"], "noise_corr_z": lambda d: 0.5 * d["sz"]}[factor]
    return sorted((xf(d), d["cid"]) for d in L)


def panel_grid(S, conds, snr, metric, fname, ylab, ylim=None, ests=EST, ref=None):
    fig, axs = plt.subplots(2, 3, figsize=(7.2, 4.4))
    for ax, (fac, xl, title) in zip(axs.ravel(), FACTORS):
        lv = levels(conds, fac)
        x = [a for a, _ in lv]
        for e in ests:
            y = [S[f"{cid}|{snr}|all|{e}"][metric] for _, cid in lv]
            ax.plot(x, y, label=LAB[e], ms=3.5, mfc="white" if e != "W1-CUE" else INK, **STY[e])
        if ref is not None:
            ax.axhline(ref, color=GREY, lw=0.7, ls="-", zorder=0)
        ax.set_title(title, fontsize=9)
        ax.set_xlabel(xl)
        if ylim:
            ax.set_ylim(*ylim)
        if fac == "frame_rate":
            ax.set_xscale("log", base=2)
            ax.set_xticks([1.5, 3, 6, 12], ["1.5", "3", "6", "12"])
        ax.grid(axis="y", color="#e6e6e6", lw=0.5)
    for ax in axs[:, 0]:
        ax.set_ylabel(ylab)
    h, lab = axs[0, 0].get_legend_handles_labels()
    fig.legend(h, lab, loc="upper center", ncol=len(ests), bbox_to_anchor=(0.5, 1.03), fontsize=8)
    fig.tight_layout(h_pad=1.0, w_pad=0.6)
    fig.savefig(os.path.join(FIG, fname))
    plt.close(fig)


def clip_note(ax, x, y, top, col):
    """Mark points beyond the axis with an arrow and value."""
    for xi, yi in zip(x, y):
        if np.isfinite(yi) and yi > top:
            ax.annotate(f"{yi:.0f}", (xi, top), xytext=(0, -9), textcoords="offset points", ha="center",
                        fontsize=6.5, color=col)


def fig_rmse(S, conds, snr, fname, top):
    fig, axs = plt.subplots(2, 3, figsize=(7.2, 4.4))
    for ax, (fac, xl, title) in zip(axs.ravel(), FACTORS):
        lv = levels(conds, fac)
        x = [a for a, _ in lv]
        for e in EST:
            y = [S[f"{cid}|{snr}|all|{e}"]["rmse"] for _, cid in lv]
            yc = [min(v, top) if np.isfinite(v) else np.nan for v in y]
            ax.plot(x, yc, label=LAB[e], ms=3.5, mfc="white" if e != "W1-CUE" else INK, **STY[e])
            for xi, yi in zip(x, y):
                if np.isfinite(yi) and yi > top:
                    ax.annotate(f"{yi:.0f}", (xi, top), xytext=(4, -10), textcoords="offset points",
                                fontsize=6.5, color=STY[e]["color"])
        ax.set_ylim(0, top * 1.02)
        ax.set_title(title, fontsize=9)
        ax.set_xlabel(xl)
        if fac == "frame_rate":
            ax.set_xscale("log", base=2)
            ax.set_xticks([1.5, 3, 6, 12], ["1.5", "3", "6", "12"])
        ax.grid(axis="y", color="#e6e6e6", lw=0.5)
    for ax in axs[:, 0]:
        ax.set_ylabel("Relative RMSE (%)")
    h, lab = axs[0, 0].get_legend_handles_labels()
    fig.legend(h, lab, loc="upper center", ncol=6, bbox_to_anchor=(0.5, 1.03), fontsize=8)
    fig.tight_layout(h_pad=1.0, w_pad=0.6)
    fig.savefig(os.path.join(FIG, fname))
    plt.close(fig)


def fig_dispersion(S, conds):
    """Median estimate relative to c0 vs frequency, KV eta = 2, with phase and group velocity curves."""
    kv = sorted((cd["f"], cid) for cid, cd in conds.items() if cd["factor"] == "freq_kv")
    fig, axs = plt.subplots(1, 3, figsize=(7.2, 2.6), sharey=False)
    for ax, c0 in zip(axs, (1.0, 2.0, 4.0)):
        f = np.array([a for a, _ in kv])
        ff = np.linspace(0.02, 0.105, 100)
        ax.plot(1e3 * ff, [kv_speeds(c0, 2.0, x)[0] / c0 for x in ff], color=GREY, lw=1.0, label="phase velocity")
        ax.plot(1e3 * ff, [kv_speeds(c0, 2.0, x)[1] / c0 for x in ff], color=GREY, lw=1.0, ls="--",
                label="group velocity")
        for e in ["RANSAC-TOF", "XCorr-TOF", "Phase-f0", "W1-CUE"]:
            y = [S[f"{cid}|20|{c0}|{e}"]["median_est"] / c0 for _, cid in kv]
            ax.plot(1e3 * f, np.minimum(y, {1.0: 1.5, 2.0: 1.16, 4.0: 1.02}[c0]), label=LAB[e], ms=4,
                    mfc="white" if e != "W1-CUE" else INK, clip_on=True, **STY[e])
        lim = {1.0: (0.95, 1.5), 2.0: (0.98, 1.16), 4.0: (0.99, 1.02)}[c0]
        ax.set_ylim(*lim)
        for e in ["Phase-f0", "RANSAC-TOF"]:
            for fx, (_, cid) in zip(f, kv):
                v = S[f"{cid}|20|{c0}|{e}"]["median_est"] / c0
                if v > lim[1]:
                    ax.annotate(f"{v:.2f}", (1e3 * fx, lim[1]), xytext=(-4, -10), textcoords="offset points",
                                ha="right", fontsize=6.5, color=STY[e]["color"])
        ax.set_title(f"c₀ = {c0:g} m/s", fontsize=9)
        ax.set_xlabel("Excitation frequency (Hz)")
        ax.grid(axis="y", color="#e6e6e6", lw=0.5)
    axs[0].set_ylabel("Median estimate / c₀")
    h, lab = axs[0].get_legend_handles_labels()
    fig.legend(h, lab, loc="upper center", ncol=6, bbox_to_anchor=(0.5, 1.07), fontsize=7.5)
    fig.tight_layout(w_pad=0.8)
    fig.savefig(os.path.join(FIG, "fig5_dispersion.png"))
    plt.close(fig)


if __name__ == "__main__":
    S, conds, rows = summarise()
    conds = {int(k): v for k, v in conds.items()}
    fig_rmse(S, conds, 20, "fig2_rmse_20dB.png", 30)
    fig_rmse(S, conds, 10, "fig3_rmse_10dB.png", 60)
    panel_grid(S, conds, 20, "cover", "fig4_coverage_20dB.png", "Coverage of 95 % interval (%)", (0, 102),
               ests=WITH_CI, ref=95)
    fig_dispersion(S, conds)
    print(len(rows), "maps summarised")
