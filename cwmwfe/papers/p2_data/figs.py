"""Figures for the P2 data article (from papers/p2_data/dataset and results/validation.json)."""
import csv
import json
import os

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt                                   # noqa: E402
import numpy as np                                                # noqa: E402
from matplotlib.patches import FancyBboxPatch                     # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
DS, RES, FIG = (os.path.join(HERE, d) for d in ("dataset", "results", "figures"))
os.makedirs(FIG, exist_ok=True)
INK, GREY, ORANGE, GREEN, BLUE = "#191919", "#8a8a8a", "#f47230", "#00b894", "#257de0"
plt.rcParams.update({"font.family": "serif", "font.serif": ["Times New Roman", "DejaVu Serif"], "font.size": 9,
                     "axes.linewidth": 0.6, "axes.edgecolor": INK, "axes.labelcolor": INK, "xtick.color": INK,
                     "ytick.color": INK, "axes.spines.top": False, "axes.spines.right": False,
                     "savefig.dpi": 300, "savefig.bbox": "tight"})
META = list(csv.DictReader(open(os.path.join(DS, "metadata.csv"))))
NPZ = {}


def load(fname):
    if fname not in NPZ:
        NPZ[fname] = np.load(os.path.join(DS, fname))
    return NPZ[fname]


def get_map(**kw):
    for m in META:
        if all(str(m[k]) == str(v) for k, v in kw.items()):
            d = load(m["file"])
            return d["U"][int(m["index"])], d["z_mm"], d["t_ms"], m
    raise KeyError(kw)


def show(ax, U, z, t, title, vmax=None):
    vmax = vmax or np.percentile(np.abs(U), 99.5)
    im = ax.imshow(U, aspect="auto", origin="upper", cmap="RdBu_r", vmin=-vmax, vmax=vmax,
                   extent=(t[0], t[-1], z[-1], z[0]), interpolation="nearest", rasterized=True)
    ax.set_title(title, fontsize=9)
    ax.set_xlabel("Time (ms)")
    return im


def fig_structure():
    fig, ax = plt.subplots(figsize=(7.0, 3.2))
    ax.set_axis_off()
    ax.set_xlim(0, 10)
    ax.set_ylim(0, 4.6)

    def box(x, y, w, h, title, lines, ec=INK):
        ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.04,rounding_size=0.08",
                                    fc="white", ec=ec, lw=0.9))
        ax.text(x + 0.1, y + h - 0.12, title, va="top", ha="left", fontsize=8.5, weight="bold", color=INK)
        ax.text(x + 0.1, y + h - 0.45, "\n".join(lines), va="top", ha="left", fontsize=7.5, color=INK,
                linespacing=1.35)
    n = {e: sum(1 for m in META if m["experiment"] == e) for e in ("E1_snr", "E2_noise", "E3_mismatch", "E5_speed5")}
    box(0.05, 2.5, 2.3, 2.0, "Simulation", ["4 forward models", "6 speeds (1–5 m/s)", "5 noise models",
                                            "SNR 5–30 dB", "seeded generator"])
    exps = [("maps_E1_snr.npz", f"E1 SNR: {n['E1_snr']} maps"), ("maps_E2_noise.npz", f"E2 noise: {n['E2_noise']} maps"),
            ("maps_E3_mismatch.npz", f"E3 model: {n['E3_mismatch']} maps"),
            ("maps_E5_speed5.npz", f"E5 5 m/s: {n['E5_speed5']} maps")]
    box(3.0, 0.9, 3.3, 3.6, "Displacement maps (float32, 101 × 601)",
        [f"{a}\n   {b}" for a, b in exps] + ["clean_fields.npz\n   21 noise-free fields"])
    box(7.0, 2.65, 2.9, 1.85, "Tables (CSV)", ["metadata.csv", "   one row per map (ground truth)",
                                               "estimates.csv", "   one row per map × estimator"])
    box(7.0, 0.1, 2.9, 2.3, "Documentation", ["simulation_parameters.json", "SHA256SUMS.txt", "README.md",
                                              "load_example.py", "generator code (repository)"])
    for (x0, y0, x1, y1) in ((2.35, 3.5, 3.0, 3.5), (6.3, 3.55, 7.0, 3.55), (6.3, 1.6, 7.0, 1.6)):
        ax.annotate("", (x1, y1), (x0, y0), arrowprops=dict(arrowstyle="->", color=GREY, lw=1.0))
    fig.savefig(os.path.join(FIG, "fig1_structure.png"))
    plt.close(fig)


def fig_clean():
    d = load("clean_fields.npz")
    z, t = d["z_mm"], d["t_ms"]
    names = {"plane": "Plane (analytic)", "spherical": "Spherical (analytic)",
             "kv": "Kelvin–Voigt (FDTD)", "layered": "Two layers (FDTD)"}
    fig, axs = plt.subplots(1, 4, figsize=(7.6, 2.3), sharey=True)
    for ax, (k, title) in zip(axs, names.items()):
        i = [j for j in range(len(d["model"])) if d["model"][j] == k and float(d["c_true"][j]) == 2.0][0]
        im = show(ax, d["u"][i], z, t, title, vmax=1.0)
        ax.set_xlim(-10, 60)
    axs[0].set_ylabel("Depth (mm)")
    cb = fig.colorbar(im, ax=axs, shrink=0.85, pad=0.015)
    cb.set_label("Normalised displacement")
    fig.savefig(os.path.join(FIG, "fig2_clean_fields.png"))
    plt.close(fig)


def fig_noise():
    keys = [("N1_white", "N1 white"), ("N2_white_hetero", "N2 white, hetero."),
            ("N3_corr_hetero", "N3 correlated"), ("N4_corr_hetero_outliers", "N4 + outliers"),
            ("N5_oscillatory", "N5 oscillatory")]
    fig, axs = plt.subplots(1, 5, figsize=(7.4, 2.3), sharey=True)
    for ax, (k, title) in zip(axs, keys):
        U, z, t, m = get_map(forward_model="plane", noise_model=k, snr_db=15, c_true_m_s="2.0", replicate=0)
        im = show(ax, U, z, t, title, vmax=1.2)
        ax.set_xlim(-10, 60)
    axs[0].set_ylabel("Depth (mm)")
    cb = fig.colorbar(im, ax=axs, shrink=0.85, pad=0.015)
    cb.set_label("Displacement")
    fig.savefig(os.path.join(FIG, "fig3_noise_examples.png"))
    plt.close(fig)


def fig_validation():
    V = json.load(open(os.path.join(RES, "validation.json")))
    fig, axs = plt.subplots(1, 3, figsize=(7.2, 2.4))
    ax = axs[0]
    snr = V["snr"]
    xs = [5, 10, 15, 20, 30]
    for tag, col, mk, lab in (("raw", INK, "o", "generator output"), ("stored", ORANGE, "s", "stored map")):
        m = [snr[f"{tag}|N3_corr_hetero|{s}"]["mean"] for s in xs]
        lo = [snr[f"{tag}|N3_corr_hetero|{s}"]["p05"] for s in xs]
        hi = [snr[f"{tag}|N3_corr_hetero|{s}"]["p95"] for s in xs]
        ax.errorbar(xs, m, yerr=[np.subtract(m, lo), np.subtract(hi, m)], fmt=mk, color=col, ms=4, lw=1,
                    capsize=2, label=lab, mfc="white" if tag == "stored" else col)
    ax.plot([0, 32], [0, 32], color=GREY, lw=0.8, ls="--", zorder=0)
    ax.set_xlim(2, 32)
    ax.set_ylim(2, 32)
    ax.set_xlabel("Nominal SNR (dB)")
    ax.set_ylabel("Empirical SNR (dB)")
    ax.set_title("(a) SNR, noise N3", fontsize=9)
    ax.legend(frameon=False, fontsize=7.5, loc="upper left")
    for ax, ax_key, title, unit, scale in ((axs[1], "t", "(b) Time autocorrelation", "Lag (ms)", 1 / 6),
                                           (axs[2], "z", "(c) Depth autocorrelation", "Lag (mm)", 0.5)):
        for nk, col, lab in (("N1_white", BLUE, "N1"), ("N3_corr_hetero", ORANGE, "N3"),
                             ("N5_oscillatory", GREEN, "N5")):
            c = V["corr"][nk]
            lag = np.array(c[f"lags_{ax_key}"]) * scale
            ax.plot(lag, c[f"nom_{ax_key}"], color=col, lw=1.4, label=f"{lab} nominal")
            ax.plot(lag, c[f"emp_{ax_key}"], color=col, lw=0, marker="o", ms=3.2, mfc="white", mew=1,
                    label=f"{lab} empirical")
        ax.axhline(0, color=GREY, lw=0.6)
        ax.set_xlabel(unit)
        ax.set_title(title, fontsize=9)
    axs[1].set_ylabel("Correlation")
    axs[2].legend(frameon=False, fontsize=7, loc="upper right", ncol=1)
    fig.tight_layout(w_pad=1.2)
    fig.savefig(os.path.join(FIG, "fig4_validation.png"))
    plt.close(fig)


def fig_records():
    est = {}
    for r in csv.DictReader(open(os.path.join(DS, "estimates.csv"))):
        est[(int(r["map_id"]), r["estimator"])] = r
    ids = [int(m["map_id"]) for m in META if m["experiment"] == "E2_noise" and m["noise_model"] ==
           "N4_corr_hetero_outliers" and m["c_true_m_s"] == "2.0"]
    ids = sorted(ids, key=lambda i: int([m for m in META if int(m["map_id"]) == i][0]["replicate"]))
    fig, axs = plt.subplots(1, 3, figsize=(7.2, 2.6), sharey=True)
    for ax, (name, col, lab) in zip(axs, (("RANSAC-TOF", ORANGE, "RANSAC-TOF"), ("XCorr-TOF", GREEN, "XCorr-TOF"),
                                          ("W1-CUE", INK, "W1-CUE"))):
        cov = 0
        for k, i in enumerate(ids):
            r = est[(i, name)]
            c, lo, hi = (float(r[x]) if r[x] else np.nan for x in ("c_hat", "ci_lo", "ci_hi"))
            hit = lo <= 2.0 <= hi
            cov += hit
            ax.plot([lo, hi], [k, k], color=col if hit else GREY, lw=1.2)
            ax.plot(c, k, "o", color=col if hit else GREY, ms=3, mfc="white" if not hit else col)
        ax.axvline(2.0, color=INK, lw=0.7, ls="--")
        ax.set_title(f"{lab}: {cov}/{len(ids)} cover", fontsize=9)
        ax.set_xlabel("Speed (m/s)")
        ax.set_xlim(1.65, 2.55)
    axs[0].set_ylabel("Replicate")
    fig.tight_layout(w_pad=0.8)
    fig.savefig(os.path.join(FIG, "fig5_records.png"))
    plt.close(fig)


if __name__ == "__main__":
    fig_structure()
    fig_clean()
    fig_noise()
    fig_validation()
    fig_records()
    print("figures written to", FIG)
