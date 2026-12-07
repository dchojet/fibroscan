"""Figures of the software paper (P3), 300 dpi PNG -> papers/p3_software/figures/.

    .venv\\Scripts\\python papers\\p3_software\\figures.py [arch|example|scaling]

fig1_architecture.png  module / data-flow diagram
fig2_example.png       illustrative example (one simulated map, seed fixed in advance: 2026)
fig3_scaling.png       runtime and memory scaling from results/bench.json
The example numbers are also written to results/example.json for the text.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)
os.environ.setdefault("OPENBLAS_NUM_THREADS", "4")

import matplotlib  # noqa: E402

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
import numpy as np  # noqa: E402
from matplotlib.patches import FancyArrowPatch, FancyBboxPatch  # noqa: E402

ORANGE, GREEN, BLUE, INK, GREY = "#f47230", "#00b894", "#257de0", "#191919", "#8a8a8a"
FIG = os.path.join(HERE, "figures")
RES = os.path.join(HERE, "results")
os.makedirs(FIG, exist_ok=True)

plt.rcParams.update({
    "font.family": "DejaVu Sans", "font.size": 8, "axes.linewidth": 0.6, "axes.edgecolor": INK,
    "axes.labelcolor": INK, "xtick.color": INK, "ytick.color": INK, "xtick.major.width": 0.6,
    "ytick.major.width": 0.6, "lines.linewidth": 1.2, "axes.spines.top": False, "axes.spines.right": False,
    "legend.frameon": False, "legend.fontsize": 7, "axes.titlesize": 8.5, "axes.titleweight": "bold",
    "axes.titlelocation": "left",
})


def _tint(hex_, a):
    c = np.array(matplotlib.colors.to_rgb(hex_))
    return tuple(1 - a * (1 - c))


# --------------------------------------------------------------------------------------------- figure 1
def fig_architecture():
    fig = plt.figure(figsize=(7.2, 5.0))
    ax = fig.add_axes((0, 0, 1, 1))
    ax.set_xlim(0, 100)
    ax.set_ylim(0, 70)
    ax.axis("off")

    def box(x, y, w, h, title, lines, color, dashed=False, fs=6.6):
        ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.25,rounding_size=1.2",
                                    fc=_tint(color, 0.10), ec=color, lw=0.9, ls="--" if dashed else "-"))
        ax.text(x + 1.2, y + h - 1.4, title, ha="left", va="top", fontsize=7.2, fontweight="bold", color=INK)
        ax.text(x + 1.2, y + h - 4.6, "\n".join(lines), ha="left", va="top", fontsize=fs, color=INK,
                linespacing=1.35)

    def arrow(x0, y0, x1, y1, label=None, color=INK, lx=0, ly=0, ha="center"):
        ax.add_patch(FancyArrowPatch((x0, y0), (x1, y1), arrowstyle="-|>", mutation_scale=8, lw=0.8,
                                     color=color, shrinkA=0, shrinkB=0))
        if label:
            ax.text((x0 + x1) / 2 + lx, (y0 + y1) / 2 + ly, label, fontsize=5.8, color=INK, ha=ha, va="bottom",
                    style="italic", linespacing=1.1)

    # inputs
    box(1, 52, 24, 16, "forward.py  (simulation)",
        ["plane_elastic, spherical_elastic", "fdtd_1d (Kelvin–Voigt, layered)", "NoiseModel N1–N5",
         "export_grid"], GREEN)
    box(1, 36, 24, 12.5, "Device export  (user data)",
        ["U[z, t]: physical displacement", "calibrated z (mm), t (ms)", "baseline t < 0"], GREY, dashed=True)
    # core pipeline
    x, w = 33, 34
    steps = [
        ("1  build_bank", "bumps ψ = (1 − s²)^q, scales h_z × h_t → P_z, P_t"),
        ("2  moments", "A = sel(P_zᵀ U P_t), B likewise → g(θ) = B − θA"),
        ("3  estimate_noise_cov", "robust variograms of baseline → Matérn C_z, C_t"),
        ("4  propagate_cov", "Kronecker: Σ_AA, Σ_BB, Σ_AB from 1-D Gram matrices"),
        ("5  gmm_cue", "Q(θ) = gᵀ Σ_λ(θ)⁻¹ g: 20-point scan + Brent"),
        ("6  gmm_variance / profile", "many-moment sandwich and {Q − Q_min ≤ 3.84}"),
    ]
    ax.add_patch(FancyBboxPatch((x - 1.5, 10.0), w + 3, 58.5, boxstyle="round,pad=0.25,rounding_size=1.5",
                                fc="white", ec=BLUE, lw=0.9))
    ax.text(x, 67.2, "core.py  (estimator)", fontsize=7.2, fontweight="bold", va="top", color=INK)
    h, gap, y = 6.2, 2.0, 57.3
    ys = []
    for title, desc in steps:
        ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.15,rounding_size=0.8",
                                    fc=_tint(BLUE, 0.10), ec=BLUE, lw=0.6))
        ax.text(x + 1.0, y + h - 1.3, title, fontsize=6.8, fontweight="bold", va="top", color=INK)
        ax.text(x + 1.0, y + 1.9, desc, fontsize=5.9, va="center", color=INK)
        ys.append(y)
        y -= h + gap
    for y0, y1 in zip(ys[:-1], ys[1:]):
        arrow(x + w / 2, y0, x + w / 2, y1 + h)
    ax.text(x + w / 2, 12.6, "→  Est: ĉ, 95 % CI (sandwich, profile), ok flag", fontsize=6.6, ha="center",
            color=INK, fontweight="bold")
    # data arrows into the core
    arrow(25.3, 58, x - 1.6, 58, "U, z, t", ly=0.6)
    arrow(25.3, 42, x - 1.6, 42, "U, z, t", ly=0.6)
    # comparators
    box(75, 46, 24, 22, "comparators.py",
        ["peak_tof", "ransac_tof", "radon_tof", "xcorr_tof", "phase_velocity (50 Hz)", "",
         "→ ĉ, LS slope CI (no CI: Radon)"], ORANGE)
    arrow(x + w + 1.6, 60, 74.6, 60, "same\nU, ROI", ly=0.6)
    # package wrapper
    box(75, 12, 24, 29, "cwmwfe/  (package)",
        ["pipeline.estimate_speed", "pipeline.run_comparators", "pipeline.simulate_map, make_bank",
         "DEFAULTS = frozen protocol", "core / forward / comparators", "  = aliases of root modules"], BLUE)
    arrow(74.6, 26, x + w + 1.6, 26, "calls\n1–6", ly=0.6)
    # drivers
    box(1, 0.8, 98, 6.6, "Drivers", [], GREY, fs=6.2)
    ax.text(12, 4.0, "verify.py · design_study.py · experiment.py · extra.py · analysis.py · sensitivity.py\n"
            "tests/ (pytest)  ·  examples/quickstart.py  ·  papers/p3_software/bench.py, figures.py, build.py",
            fontsize=6.3, va="center", color=INK, linespacing=1.4)
    box(1, 12, 24, 20.5, "Outputs",
        ["results/verification.json", "results/mc_raw.jsonl", "results/summary.json", "figures/, manuscript/",
         "", "papers/p3_software/results/", "  bench.json, pytest.xml"], GREY, fs=6.2)
    fig.savefig(os.path.join(FIG, "fig1_architecture.png"), dpi=300)
    plt.close(fig)


# --------------------------------------------------------------------------------------------- figure 2
def fig_example():
    import cwmwfe
    C_TRUE, SNR, SEED = 2.0, 15.0, 2026          # seed fixed in advance (same as examples/quickstart.py)
    U, z, t = cwmwfe.simulate_map(c=C_TRUE, snr_db=SNR, noise="N3_corr_hetero", seed=SEED)
    r = cwmwfe.estimate_speed(U, z, t, form="wave1")
    comp = cwmwfe.run_comparators(U, z, t)
    cs = np.linspace(1.8, 2.2, 201)
    q = np.array([r.objective(-c) for c in cs])
    qmin = r.objective(r.theta)
    cs_wide = np.exp(np.linspace(np.log(0.5), np.log(6.0), 120))
    q_wide = np.array([r.objective(-c) for c in cs_wide])
    ex = dict(c_true=C_TRUE, snr_db=SNR, seed=SEED, noise="N3_corr_hetero", M=r.M, c=r.c, ci=list(r.ci),
              q_ci=list(r.q_ci), ok=r.ok, Q_min=float(qmin), timings_ms=r.timings_ms,
              comparators={k: dict(c=float(v[0]), ci=[float(v[1][0]), float(v[1][1])], ok=bool(v[2]))
                           for k, v in comp.items()})
    json.dump(ex, open(os.path.join(RES, "example.json"), "w"), indent=1)

    fig, axs = plt.subplots(1, 3, figsize=(7.2, 2.6), gridspec_kw=dict(width_ratios=(1.15, 1, 1)),
                            constrained_layout=True)
    a = axs[0]
    Ub = U - np.median(U[:, t < 0], axis=1, keepdims=True)
    v = np.percentile(np.abs(Ub), 99.5)
    im = a.imshow(Ub, aspect="auto", origin="upper", extent=(t[0], t[-1], z[-1], z[0]), cmap="RdBu_r",
                  vmin=-v, vmax=v, interpolation="nearest")
    roi_z, roi_t = cwmwfe.DEFAULTS["roi_z"], cwmwfe.DEFAULTS["roi_t"]
    a.plot([roi_t[0], roi_t[1], roi_t[1], roi_t[0], roi_t[0]], [roi_z[0], roi_z[0], roi_z[1], roi_z[1], roi_z[0]],
           color=INK, lw=0.8)
    a.set(xlabel="time (ms)", ylabel="depth (mm)", title="(a) displacement map")
    cb = fig.colorbar(im, ax=a, shrink=0.8, pad=0.01)
    cb.set_label("u (a.u.)", fontsize=7)
    cb.ax.tick_params(labelsize=6)

    b = axs[1]
    b.plot(cs, q - qmin, color=BLUE)
    b.axhline(3.841, color=GREY, lw=0.8, ls="--")
    b.text(cs[0] + 0.005, 3.841 + 0.4, "χ²₁,₀.₉₅ = 3.84", fontsize=6.5, color=INK)
    b.axvspan(*r.q_ci, color=BLUE, alpha=0.13, lw=0)
    b.axvline(C_TRUE, color=INK, lw=0.8)
    b.text(C_TRUE + 0.006, 13.2, "true c", fontsize=6.5, color=INK)
    b.text(r.q_ci[0] - 0.006, 11.0, "shaded:\nprofile\n95 % CI", fontsize=6.3, color=INK, ha="right")
    b.set_ylim(0, 14)
    b.set_xlim(1.8, 2.2)
    b.set(xlabel="speed c (m/s)", ylabel="Q(c) − Q(ĉ)", title="(b) CUE objective")

    c_ax = axs[2]
    names = ["W1-CUE"] + list(comp)
    vals = [(r.c, r.ci)] + [(v[0], v[1]) for v in comp.values()]
    for i, (n, (c, ci)) in enumerate(zip(names, vals)):
        col = BLUE if i == 0 else INK
        if np.all(np.isfinite(ci)):
            c_ax.plot(ci, [i, i], color=col if i == 0 else GREY, lw=1.6, solid_capstyle="round")
        c_ax.plot(c, i, "o", ms=4.5, color=col, mec="white", mew=0.8)
    c_ax.axvline(C_TRUE, color=INK, lw=0.8)
    c_ax.set_yticks(range(len(names)))
    c_ax.set_yticklabels(names, fontsize=7)
    c_ax.invert_yaxis()
    c_ax.set(xlabel="speed c (m/s)", title="(c) estimates, 95 % CI")
    k_radon = names.index("Radon-TOF")
    c_ax.text(vals[k_radon][0] - 0.012, k_radon, "no CI", ha="right", va="center", fontsize=6, color=INK)
    fig.savefig(os.path.join(FIG, "fig2_example.png"), dpi=300)
    plt.close(fig)
    print(json.dumps(ex, indent=1))


# --------------------------------------------------------------------------------------------- figure 3
STAGES = [("cue", "CUE solve", BLUE), ("profile", "profile CI", GREEN), ("variance", "variance", ORANGE),
          ("propagate", "covariance propagation", INK), ("other", "bank + moments + noise cov.", GREY)]


def _stage(r, k):
    s = r["stage_ms"]
    if k == "other":
        return s["bank"] + s["moments"] + s["noise_cov"]
    return s[k]


def fig_scaling():
    B = json.load(open(os.path.join(RES, "bench.json")))
    fig, axs = plt.subplots(2, 2, figsize=(7.2, 5.2), constrained_layout=True)
    # (a) stage times vs M, 8 threads
    a = axs[0, 0]
    rows = sorted(B["vs_M_threads8"], key=lambda r: r["M"])
    M = np.array([r["M"] for r in rows])
    for k, lab, col in STAGES:
        y = np.array([_stage(r, k) for r in rows])
        a.plot(M, y / 1e3, marker="o", color=col, ms=3, label=lab, ls="-" if k != "other" else (0, (3, 2)))
    a.set(xscale="log", yscale="log", xlabel="number of moments M", ylabel="time (s)",
          title="(a) stage time vs M (8 threads)")
    a.axvline(765, color=GREY, lw=0.6, ls=":")
    a.text(765 * 1.05, a.get_ylim()[0] * 1.6 if a.get_ylim()[0] > 0 else 1e-3, "frozen M = 765", fontsize=6,
           color=INK, rotation=90, va="bottom")
    a.legend(loc="upper left", fontsize=6.2)
    # (b) total time vs M for 1 and 8 threads
    b = axs[0, 1]
    for th, ls, mk in ((1, (0, (3, 2)), "s"), (8, "-", "o")):
        rr = sorted(B[f"vs_M_threads{th}"], key=lambda r: r["M"])
        Mx = np.array([r["M"] for r in rr])
        tot = np.array([sum(v for k, v in r["stage_ms"].items() if k != "Q_eval") for r in rr])
        b.plot(Mx, tot / 1e3, marker=mk, ls=ls, color=BLUE, ms=3, label=f"total, {th} thread{'s' if th > 1 else ''}")
        q = np.array([r["stage_ms"]["Q_eval"] for r in rr])
        b.plot(Mx, q / 1e3, marker=mk, ls=ls, color=ORANGE, ms=3,
               label=f"one Q(θ) evaluation, {th} thread{'s' if th > 1 else ''}")
    b.set(xscale="log", yscale="log", xlabel="number of moments M", ylabel="time (s)",
          title="(b) pipeline total and single Q(θ)")
    b.legend(loc="upper left", fontsize=6.2)
    # (c) memory vs M
    c = axs[1, 0]
    c.plot(M, [r["moment_cov_MB"] for r in rows], "o-", color=BLUE, ms=3, label="moment covariance arrays")
    c.plot(M, [max(r["stage_alloc_peak_MB"].values()) for r in rows], "o-", color=ORANGE, ms=3,
           label="largest per-stage allocation peak")
    c.plot(M, [r["wset_peak_MB"] for r in rows], "o-", color=INK, ms=3, label="process peak working set")
    c.set(xscale="log", yscale="log", xlabel="number of moments M", ylabel="memory (MB)",
          title="(c) memory vs M (8 threads)")
    c.legend(loc="lower right", fontsize=6.2)
    # (d) Kronecker vs dense propagation vs N
    d = axs[1, 1]
    kd = sorted(B["kron_vs_dense_threads8"], key=lambda r: r["N"])
    N = np.array([r["N"] for r in kd])
    d.plot(N, [r["dense_ms"] / 1e3 for r in kd], "s-", color=ORANGE, ms=3, label="dense Cov(vec E), N × N")
    d.plot(N, [r["kron_ms"] / 1e3 for r in kd], "o-", color=BLUE, ms=3, label="Kronecker (propagate_cov)")
    g = sorted(B["vs_grid_threads8"], key=lambda r: r["Nz"] * r["Nt"])
    Ng = np.array([r["Nz"] * r["Nt"] for r in g])
    d.plot(Ng, [r["stage_ms"]["propagate"] / 1e3 for r in g], "o", color=BLUE, ms=3, mfc="white",
           label="Kronecker, larger grids")
    d.set(xscale="log", yscale="log", xlabel="map size N = N_z · N_t", ylabel="time (s)",
          title="(d) covariance propagation, M = 765")
    d.legend(loc="center right", fontsize=6.2)
    fig.savefig(os.path.join(FIG, "fig3_scaling.png"), dpi=300)
    plt.close(fig)


if __name__ == "__main__":
    which = sys.argv[1:] or ["arch", "example", "scaling"]
    if "arch" in which:
        fig_architecture()
    if "example" in which:
        fig_example()
    if "scaling" in which:
        fig_scaling()
