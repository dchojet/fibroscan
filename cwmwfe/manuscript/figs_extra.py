"""Additional P1 figures: processing pipeline, coverage by noise model (Wilson CIs), sensitivity forest plot.
python manuscript/figs_extra.py   (reads results/summary.json, results/sens_summary.json)"""
import json
import os

import matplotlib
import matplotlib.ticker

matplotlib.use("Agg")
import matplotlib.pyplot as plt                                   # noqa: E402
import numpy as np                                                # noqa: E402
from matplotlib.patches import FancyBboxPatch                     # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.chdir(ROOT)
INK, GREY, ORANGE, GREEN, BLUE = "#191919", "#8a8a8a", "#f47230", "#00b894", "#257de0"
plt.rcParams.update({"font.family": "serif", "font.serif": ["Times New Roman", "DejaVu Serif"], "font.size": 9,
                     "axes.linewidth": 0.6, "axes.spines.top": False, "axes.spines.right": False,
                     "savefig.dpi": 300, "savefig.bbox": "tight", "legend.frameon": False})


def wilson(p_pct, n, z=1.96):
    p = p_pct / 100
    d = 1 + z * z / n
    c = (p + z * z / (2 * n)) / d
    h = z * np.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return 100 * (c - h), 100 * (c + h)


def pipeline():
    fig, ax = plt.subplots(figsize=(7.4, 3.1))
    ax.set_axis_off()
    ax.set_xlim(0, 12.4)
    ax.set_ylim(0, 4.8)
    steps = [
        (0.05, 2.5, "Displacement map", "U (Nz × Nt)\nbaseline t < 0\nROI t ≥ 0"),
        (2.5, 2.5, "Noise covariance", "robust variograms\nMatérn fit (Cz, Ct)\nfrom baseline only"),
        (4.9, 2.5, "Weak-form moments", "test-function bank\n(M = 765)\nA = PzᵀU Pt, B"),
        (7.3, 2.5, "Moment covariance", "Kronecker propagation\nΣ(θ) exact\nshrinkage λ = 0.1"),
        (9.7, 2.5, "CUE estimate", "min g(θ)ᵀΣ(θ)⁻¹g(θ)\ngrid + Brent\nc = −θ (W1)"),
        (9.7, 0.15, "Inference", "many-moment\nsandwich variance\n95 % interval for c"),
        (7.3, 0.15, "Quality control", "Hansen J statistic\ninterval width\nflag unreliable maps"),
    ]
    for x, y, title, body in steps:
        ax.add_patch(FancyBboxPatch((x, y), 2.25, 1.75, boxstyle="round,pad=0.03,rounding_size=0.08",
                                    fc="white", ec=INK if title != "Quality control" else GREY, lw=0.9,
                                    ls="-" if title != "Quality control" else "--"))
        ax.text(x + 1.125, y + 1.52, title, ha="center", va="top", fontsize=7.8, weight="bold", color=INK)
        ax.text(x + 1.125, y + 1.08, body, ha="center", va="top", fontsize=7.2, color=INK, linespacing=1.3)
    arrows = [((2.3, 3.37), (2.5, 3.37)), ((4.75, 3.37), (4.9, 3.37)), ((7.15, 3.37), (7.3, 3.37)),
              ((9.55, 3.37), (9.7, 3.37)), ((10.82, 2.5), (10.82, 1.9)), ((9.7, 1.02), (9.55, 1.02))]
    for a, b in arrows:
        ax.annotate("", b, a, arrowprops=dict(arrowstyle="->", color=INK, lw=0.9))
    # covariance also feeds the moment covariance (curved arrow over the moments box)
    ax.plot([3.6, 3.6, 8.4], [4.27, 4.55, 4.55], color=GREY, lw=0.8)
    ax.annotate("", (8.4, 4.27), (8.4, 4.56), arrowprops=dict(arrowstyle="->", color=GREY, lw=0.8))
    ax.text(6.0, 4.6, "Cz, Ct", ha="center", va="bottom", fontsize=7.2, color=GREY)
    fig.savefig("figures/fig_pipeline.png")
    plt.close(fig)


def coverage_by_noise():
    S = json.load(open("results/summary.json"))
    conds = [("N1", "E2", "N1_white"), ("N2", "E2", "N2_white_hetero"), ("N3", "E1", None),
             ("N4", "E2", "N4_corr_hetero_outliers"), ("N5", "E2", "N5_oscillatory")]
    ests = [("Peak-TOF", "Peak TOF", GREY, "v"), ("RANSAC-TOF", "RANSAC TOF", ORANGE, "s"),
            ("XCorr-TOF", "XCorr TOF †", GREEN, "o"), ("Phase-50Hz", "Phase gradient †", BLUE, "^"),
            ("W1-CUE", "CW-MWFE (1st order)", INK, "o")]
    fig, ax = plt.subplots(figsize=(6.6, 2.8))
    off = np.linspace(-0.28, 0.28, len(ests))
    for k, (m, lab, col, mk) in enumerate(ests):
        for i, (_, ex, nk) in enumerate(conds):
            d = S["E2"][f"{m}|{nk}"] if ex == "E2" else S["E1"][f"{m}|15|all"]
            p, n = d["cover"], d.get("n", 150)
            lo, hi = wilson(p, n)
            ax.plot([i + off[k]] * 2, [lo, hi], color=col, lw=1.1)
            ax.plot(i + off[k], p, mk, color=col, ms=4.5 if m == "W1-CUE" else 4,
                    mfc=col if m == "W1-CUE" else "white", mew=1.1, label=lab if i == 0 else None)
    ax.axhline(95, color=GREY, lw=0.8, ls="--", zorder=0)
    ax.text(-0.45, 95.8, "nominal 95 %", fontsize=7, color=GREY, ha="left", va="bottom")
    ax.set_xticks(range(len(conds)), ["N1 white", "N2 white,\nheteroscedastic", "N3 correlated",
                                      "N4 correlated\n+ outliers", "N5 oscillatory"])
    ax.set_ylabel("Coverage of 95 % interval (%)")
    ax.set_ylim(30, 102)
    ax.grid(axis="y", color="#ececec", lw=0.5)
    ax.legend(loc="upper center", bbox_to_anchor=(0.5, 1.2), ncol=5, fontsize=7.5, handletextpad=0.3,
              columnspacing=1.0)
    fig.savefig("figures/fig_coverage_noise.png")
    plt.close(fig)


def sensitivity():
    SS = json.load(open("results/sens_summary.json"))
    LAB = [("lam0.03", "Shrinkage λ = 0.03"), ("lam0.3", "Shrinkage λ = 0.3"), ("q4", "Smoothness q = 4"),
           ("q8", "Smoothness q = 8"), ("step1.5", "Centre spacing 1.5 h"), ("noSmallScale", "No smallest scale"),
           ("roiZ30-60", "Depth ROI 30–60 mm"), ("roiT0-60", "Time window 0–60 ms"), ("baseline5ms", "Baseline 5 ms")]
    fig, ax = plt.subplots(figsize=(6.2, 3.2))
    cols = {10: ORANGE, 15: BLUE, 20: INK}
    mk = {10: "s", 15: "^", 20: "o"}
    off = {10: -0.22, 15: 0.0, 20: 0.22}
    for i, (v, lab) in enumerate(LAB):
        for s in (10, 15, 20):
            r, lo, hi = SS[f"{v}|{s}"]["ratio"]
            y = len(LAB) - 1 - i + off[s]
            ax.plot([lo, hi], [y, y], color=cols[s], lw=1.1)
            ax.plot(r, y, mk[s], color=cols[s], ms=4, mfc="white" if s != 20 else INK, mew=1.0,
                    label=f"{s} dB" if i == 0 else None)
    ax.axvline(1.0, color=GREY, lw=0.8, ls="--")
    ax.set_xscale("log")
    ax.set_xticks([0.5, 0.7, 1, 1.5, 2, 3], ["0.5", "0.7", "1", "1.5", "2", "3"])
    ax.set_yticks(range(len(LAB)), [lab for _, lab in LAB][::-1])
    ax.set_xlabel("RMSE ratio to the frozen configuration (log scale)")
    ax.text(0.99, -0.2, "worse →", ha="right", fontsize=7.5, color=GREY, transform=ax.transAxes)
    ax.text(0.01, -0.2, "← better", ha="left", fontsize=7.5, color=GREY, transform=ax.transAxes)
    ax.xaxis.set_minor_formatter(matplotlib.ticker.NullFormatter())
    ax.legend(loc="lower right", fontsize=7.5)
    ax.grid(axis="x", color="#ececec", lw=0.5)
    fig.savefig("figures/fig_sensitivity.png")
    plt.close(fig)


if __name__ == "__main__":
    pipeline()
    coverage_by_noise()
    sensitivity()
    print("ok")
