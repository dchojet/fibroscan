"""Original figures for the P5 review (all synthetic / schematic; no reproduced material).
Run:  .venv/Scripts/python papers/p5_review/figs.py
Writes 300-dpi PNGs to papers/p5_review/figures/.  Monte Carlo panels use a single process."""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, ROOT)

import numpy as np                                    # noqa: E402
import matplotlib                                     # noqa: E402
matplotlib.use("Agg")
import matplotlib.ticker  # noqa: E402
import matplotlib.pyplot as plt                       # noqa: E402
from matplotlib.patches import FancyBboxPatch, Rectangle, FancyArrowPatch  # noqa: E402
from matplotlib.colors import LinearSegmentedColormap  # noqa: E402

import forward as fw                                  # noqa: E402
import comparators as cmp                             # noqa: E402

OUT = os.path.join(HERE, "figures")
os.makedirs(OUT, exist_ok=True)
OR, GR, BL, INK, GY = "#f47230", "#00b894", "#257de0", "#191919", "#8a8a8a"
plt.rcParams.update({"font.family": "Arial", "font.size": 8.5, "axes.edgecolor": GY, "axes.labelcolor": INK,
                     "xtick.color": INK, "ytick.color": INK, "axes.spines.top": False,
                     "axes.spines.right": False, "axes.linewidth": 0.7, "legend.frameon": False,
                     "savefig.dpi": 300, "savefig.bbox": "tight"})
DIV = LinearSegmentedColormap.from_list("div", [BL, "#f2f2f2", OR])
ROI_Z, ROI_T = (25.0, 65.0), (0.0, 90.0)
NOISE_CORR = dict(sigma_z=2.0, sigma_t=4.0, depth_ratio=3.0)


def noisy_map(c=2.0, snr=15.0, noise=NOISE_CORR, seed=3, field=None):
    z, t = fw.export_grid()
    u = fw.plane_elastic(z, t, c) if field is None else field
    nm = fw.NoiseModel(z, t, **noise)
    zm, tm = (z >= ROI_Z[0]) & (z <= ROI_Z[1]), (t >= ROI_T[0]) & (t <= ROI_T[1])
    peak = float(np.abs(u[np.ix_(zm, tm)]).max())
    lev = fw.level_for_snr(peak, nm.s_shape[zm], snr)
    U = u + nm.sample(np.random.default_rng(seed), lev, peak)
    U = U - np.median(U[:, t < 0], axis=1, keepdims=True)
    return z, t, u, U


def label(ax, s):
    ax.text(-0.13, 1.04, s, transform=ax.transAxes, fontweight="bold", fontsize=10, va="bottom")


# ------------------------------------------------------------------ Figure 1: acquisition + maps
def fig_acquisition():
    z, t, u, U = noisy_map()
    fig = plt.figure(figsize=(7.2, 3.0))
    gs = fig.add_gridspec(1, 3, width_ratios=[0.85, 1, 1], wspace=0.42)
    ax = fig.add_subplot(gs[0])
    ax.set_xlim(0, 10); ax.set_ylim(-84, 30); ax.axis("off")
    ax.add_patch(FancyBboxPatch((2.6, 9), 4.8, 17, boxstyle="round,pad=0.2", fc="#e9e9e9", ec=INK, lw=0.8))
    ax.text(5, 17.5, "probe with\nvibrator\n(1 cycle, 50 Hz)", ha="center", va="center", fontsize=6.3)
    ax.add_patch(Rectangle((3.9, 2.0), 2.2, 6.0, fc=BL, ec=INK, lw=0.8))
    ax.annotate("", xy=(8.6, 24), xytext=(8.6, 11), arrowprops=dict(arrowstyle="<->", color=OR, lw=1.2))
    ax.text(8.6, 26, "piston\nmotion", fontsize=6, va="bottom", ha="center")
    ax.annotate("US\ntransducer", xy=(3.9, 5), xytext=(0.4, 5), fontsize=6, va="center",
                arrowprops=dict(arrowstyle="-", color=GY, lw=0.6))
    ax.add_patch(Rectangle((0.3, -12), 9.4, 13, fc="#f6e3d8", ec="none"))
    ax.text(6.6, -6, "skin /\nsubcutis", fontsize=6, color=INK, va="center")
    ax.add_patch(Rectangle((0.3, -84), 9.4, 72, fc="#fbeee6", ec="none"))
    ax.text(0.6, -80, "liver", fontsize=6.5, color=INK)
    ax.add_patch(Rectangle((3.6, -65), 2.8, 40, fc="none", ec=GR, lw=1.3, ls="--"))
    ax.text(6.7, -45, "ROI\n(depth\nwindow)", fontsize=6, color=INK, va="center")
    for k, y in enumerate(np.arange(-17, -75, -9)):
        ax.plot([3.9, 6.1], [y, y], color=OR, lw=0.9, alpha=0.9 - 0.08 * k)
    ax.annotate("", xy=(2.7, -72), xytext=(2.7, -16), arrowprops=dict(arrowstyle="->", color=INK, lw=0.8))
    ax.text(2.4, -44, "shear\nwave", fontsize=6, ha="right", va="center")
    ax.text(5.0, -70, "A-lines", fontsize=6, ha="center", va="top")
    label(ax, "A")

    vmax = np.abs(U).max()
    ax2 = fig.add_subplot(gs[1])
    im = ax2.imshow(U, aspect="auto", origin="upper", extent=[t[0], t[-1], z[-1], z[0]], cmap=DIV,
                    vmin=-vmax, vmax=vmax, interpolation="nearest")
    ax2.axhline(ROI_Z[0], color=GR, lw=0.8, ls="--"); ax2.axhline(ROI_Z[1], color=GR, lw=0.8, ls="--")
    ax2.plot(z / 2.0, z, color=INK, lw=0.6, ls=":")
    ax2.set_xlabel("time (ms)"); ax2.set_ylabel("depth (mm)")
    ax2.set_title("displacement u(z, t)", fontsize=8.5)
    cb = fig.colorbar(im, ax=ax2, fraction=0.05, pad=0.03); cb.set_ticks([]); cb.set_label("a.u.", fontsize=7)
    label(ax2, "B")

    ax3 = fig.add_subplot(gs[2])
    for zz in (30.0, 40.0, 50.0, 60.0):
        i = int(np.argmin(np.abs(z - zz)))
        ax3.plot(t, -U[i] / vmax * 4 + zz, color=BL, lw=0.8)
        ax3.plot(t, -u[i] / np.abs(u).max() * 4 + zz, color=INK, lw=0.6, ls=":")
    ax3.set_ylim(70, 20)
    ax3.set_xlabel("time (ms)"); ax3.set_ylabel("depth (mm)")
    ax3.set_title("traces (dotted: noise-free)", fontsize=8.5)
    label(ax3, "C")
    fig.savefig(os.path.join(OUT, "fig1_acquisition.png"))
    plt.close(fig)


# ------------------------------------------------------------------ Figure 2: taxonomy
def fig_taxonomy():
    fig, ax = plt.subplots(figsize=(7.2, 4.1))
    ax.set_xlim(-2, 102); ax.set_ylim(0, 60); ax.axis("off")

    def box(x, y, w, h, txt, fc, fs=7.2, bold=False):
        ax.add_patch(FancyBboxPatch((x - w / 2, y - h / 2), w, h, boxstyle="round,pad=0.4,rounding_size=1.2",
                                    fc=fc, ec=INK, lw=0.6))
        ax.text(x, y, txt, ha="center", va="center", fontsize=fs, fontweight="bold" if bold else "normal",
                color=INK, linespacing=1.15)

    def link(x0, y0, x1, y1):
        ax.plot([x0, x0, x1, x1], [y0, (y0 + y1) / 2, (y0 + y1) / 2, y1], color=GY, lw=0.7)

    box(50, 55, 66, 5.5, "Shear-wave speed estimation from a depth–time map u(z, t)", "#ffffff", 8, True)
    fam = [
        (9, "Time-of-flight", "#fde3d6",
         "peak / zero-crossing\ncross-correlation\nRadon / trajectory sum\nRANSAC line fit\nFourier shift matching"),
        (29, "Phase velocity /\ndispersion", "#d6eefc",
         "phase gradient at $f_0$\nshear-wave\nspectroscopy\n2-D FFT (k–f)\nlocal phase velocity"),
        (50, "Model fitting /\nlikelihood", "#d4f3ea",
         "parametric waveform\nfit\nmaximum likelihood\n(e.g. VCTE-specific)\nviscoelastic model fit"),
        (71, "Inverse problems /\nweak form", "#ebebeb",
         "algebraic (Helmholtz)\ninversion\nfinite-element /\nvariational\nweak-form moments"),
        (91, "Machine\nlearning", "#fff3c4",
         "trajectory detection\non M-mode images\nsupervised regression\nphysics-informed nets\nlearned uncertainty"),
    ]
    for x, head, fc, items in fam:
        link(50, 52.2, x, 44.5)
        box(x, 41.5, 17, 6.5, head, fc, 7.4, True)
        link(x, 38.2, x, 32)
        box(x, 21.5, 17.5, 20, items, fc, 6.6)
    ax.text(50, 6.0, "Time-of-flight and phase methods reduce the map to arrival times or phases; model-fitting and "
            "inverse methods use the whole map\nwith an explicit wave model; learning-based methods learn the "
            "map-to-speed relation from (usually simulated) training data.", ha="center", va="top", fontsize=6.6,
            color=INK, linespacing=1.3)
    fig.savefig(os.path.join(OUT, "fig2_taxonomy.png"))
    plt.close(fig)


# ------------------------------------------------------------------ Figure 3: how estimators see one map
def fig_tutorial():
    z, t, u, U = noisy_map(c=2.0, snr=12.0, seed=11)
    fig, axs = plt.subplots(2, 2, figsize=(7.2, 5.4))
    plt.subplots_adjust(wspace=0.32, hspace=0.45)
    # (A) arrival times
    ax = axs[0, 0]
    zs, ta = cmp.arrival_times(U, z, t, ROI_Z, ROI_T)
    zi = cmp._roi_idx(z, *ROI_Z); ti = cmp._roi_idx(t, *ROI_T)
    sub = U[np.ix_(zi, ti)] - U[np.ix_(zi, ti)].mean(1, keepdims=True)
    k0 = zi.size // 2
    lagt = []
    for k in range(zi.size):
        xc = np.correlate(sub[k], sub[k0], mode="full")
        lags = np.arange(-(ti.size - 1), ti.size)
        ok = np.abs(lags * (t[1] - t[0]) - (zs[k] - zs[k0]) / 2.0) < 15
        lagt.append(lags[ok][np.argmax(xc[ok])] * (t[1] - t[0]))
    lagt = np.array(lagt)
    ax.plot(zs, ta, "o", ms=2.6, color=OR, label="peak picks")
    ax.plot(zs, lagt + np.median(ta - lagt), "s", ms=2.2, color=BL, label="cross-correlation delays")
    for y, col in ((ta, OR), (lagt + np.median(ta - lagt), BL)):
        p = np.polyfit(zs, y, 1)
        ax.plot(zs, np.polyval(p, zs), color=col, lw=1.2)
    ax.plot(zs, ta.mean() + (zs - zs.mean()) / 2.0, color=INK, lw=0.8, ls=":", label="true slope 1/c")
    ax.set_xlabel("depth (mm)"); ax.set_ylabel("arrival time (ms)")
    ax.set_title("Time-of-flight: arrival time vs depth", fontsize=8.5)
    ax.legend(fontsize=6.5, loc="upper left")
    label(ax, "A")
    # (B) phase
    ax = axs[0, 1]
    X = U[np.ix_(zi, ti)] @ np.exp(-2j * np.pi * 0.05 * t[ti])
    ph = np.unwrap(np.angle(X))
    p = np.polyfit(z[zi], ph, 1)
    ax.plot(z[zi], ph, "o", ms=2.6, color=GR, label="unwrapped phase at 50 Hz")
    ax.plot(z[zi], np.polyval(p, z[zi]), color=GR, lw=1.2, label=f"slope → c = {-2*np.pi*0.05/p[0]:.2f} m/s")
    ax.plot(z[zi], ph.mean() - 2 * np.pi * 0.05 / 2.0 * (z[zi] - z[zi].mean()), color=INK, lw=0.8, ls=":",
            label="true (c = 2.00 m/s)")
    ax.set_xlabel("depth (mm)"); ax.set_ylabel("phase (rad)")
    ax.set_title("Phase velocity: phase vs depth", fontsize=8.5)
    ax.legend(fontsize=6.5, loc="upper right")
    label(ax, "B")
    # (C) Radon score vs speed
    ax = axs[1, 0]
    cgrid = np.exp(np.linspace(np.log(0.6), np.log(5.5), 120))
    zr = z[zi]; dt = t[1] - t[0]
    t0s = np.arange(0, 60, dt)
    best = []
    for c in cgrid:
        T = t0s[:, None] + (zr - zr[0])[None, :] / c
        f = (T - t[0]) / dt
        i0 = np.clip(np.floor(f).astype(int), 0, t.size - 2); w = np.clip(f - i0, 0, 1)
        val = (1 - w) * U[zi][np.arange(zr.size)[None, :], i0] + w * U[zi][np.arange(zr.size)[None, :], i0 + 1]
        val = np.where((T >= ROI_T[0]) & (T <= ROI_T[1]), val, 0.0)
        best.append(val.sum(1).max())
    best = np.array(best) / max(best)
    ax.plot(cgrid, best, color=BL, lw=1.4)
    ax.axvline(cgrid[np.argmax(best)], color=BL, lw=0.8, ls="--")
    ax.axvline(2.0, color=INK, lw=0.8, ls=":")
    ax.text(cgrid[np.argmax(best)] * 1.06, 0.3, f"maximum\n{cgrid[np.argmax(best)]:.2f} m/s", fontsize=6.5)
    ax.set_xscale("log"); ax.xaxis.set_minor_formatter(matplotlib.ticker.NullFormatter()); ax.set_xticks([0.75, 1, 1.5, 2, 3, 4, 5]); ax.set_xticklabels(["0.75", "1", "1.5", "2", "3", "4", "5"])
    ax.set_xlabel("trial speed c (m/s)"); ax.set_ylabel("normalised trajectory sum")
    ax.set_title("Radon / trajectory sum: score vs speed", fontsize=8.5)
    label(ax, "C")
    # (D) Monte Carlo spread
    ax = axs[1, 1]
    est = {"Peak": [], "X-corr": [], "RANSAC": [], "Phase": [], "Radon": []}
    for s in range(150):
        _, _, _, Us = noisy_map(c=2.0, snr=12.0, seed=1000 + s)
        rng = np.random.default_rng(s)
        est["Peak"].append(cmp.peak_tof(Us, z, t, ROI_Z, ROI_T)[0])
        est["X-corr"].append(cmp.xcorr_tof(Us, z, t, ROI_Z, ROI_T)[0])
        est["RANSAC"].append(cmp.ransac_tof(Us, z, t, ROI_Z, ROI_T, rng)[0])
        est["Phase"].append(cmp.phase_velocity(Us, z, t, ROI_Z, ROI_T)[0])
        est["Radon"].append(cmp.radon_tof(Us, z, t, ROI_Z, ROI_T)[0])
    names = list(est)
    cols = [OR, BL, OR, GR, BL]
    for i, n in enumerate(names):
        v = np.array(est[n]); v = v[np.isfinite(v)]
        jit = np.random.default_rng(i).uniform(-0.18, 0.18, v.size)
        ax.plot(np.full(v.size, i) + jit, v, ".", ms=2, color=cols[i], alpha=0.45)
        q = np.percentile(v, [25, 50, 75])
        ax.plot([i - 0.3, i + 0.3], [q[1], q[1]], color=INK, lw=1.4)
        ax.plot([i, i], [q[0], q[2]], color=INK, lw=2.5, solid_capstyle="butt")
    ax.axhline(2.0, color=INK, lw=0.8, ls=":")
    ax.set_xticks(range(len(names))); ax.set_xticklabels(names, fontsize=7)
    ax.set_ylabel("estimated c (m/s)")
    ax.set_title("Spread over 150 noise realisations", fontsize=8.5)
    label(ax, "D")
    fig.text(0.5, -0.01, "Simulated illustration: plane elastic wave, c = 2 m/s, one-cycle 50 Hz source, correlated "
             "depth-dependent noise, ROI 25–65 mm, SNR 12 dB.", ha="center", fontsize=6.8, color=GY)
    fig.savefig(os.path.join(OUT, "fig3_tutorial.png"))
    plt.close(fig)
    return {n: (float(np.nanmedian(v)), float(np.nanpercentile(v, 75) - np.nanpercentile(v, 25))) for n, v in est.items()}


# ------------------------------------------------------------------ Figure 4: timeline
TIMELINE = [  # (year, lane, label, dy, dx) -- years of verified references only; dy>0 above the lane, dy<0 below
    (1995, 4, "Delay-estimation limit\nin partially correlated speckle", 0.18, 0),
    (2013, 4, "IQR/M reliability\ncriteria (VCTE)", 0.18, 0),
    (2021, 4, "QIBA phantom\nbias study", 0.18, -0.8),
    (2026, 4, "SWS uncertainty\nbudget", -0.18, -0.5),
    (2024, 3, "DL trajectory detection\non M-mode (TE); PINN SWE", 0.18, -1.5),
    (2025, 3, "hybrid DL + physics;\nDL inversion with UQ", -0.18, 0.2),
    (2003, 2, "interior inverse\nproblem (TE)", 0.18, -1.2),
    (2006, 2, "front / level-set\narrival-time inversion", -0.18, 0.8),
    (2009, 2, "finite-element\nreconstruction (TE)", 0.18, 1.5),
    (1998, 1, "SWEI\nconcept", 0.18, 0),
    (2004, 1, "supersonic imaging;\ndispersion (SDUV)", 0.18, -0.3),
    (2008, 1, "ARFI liver\nTOF regression", -0.18, -0.6),
    (2009, 1, "shear-wave\nspectroscopy", 0.18, 0.6),
    (2010, 1, "Radon sum;\nRANSAC", -0.18, 1.6),
    (2018, 1, "Fourier shift\nmatching", 0.18, -0.6),
    (2019, 1, "local phase\nvelocity", -0.18, 0.6),
    (2002, 0, "1-D TE\nprobe", 0.18, -1.0),
    (2003, 0, "clinical TE\n(liver)", -0.18, 0.0),
    (2004, 0, "viscoelastic\ninverse fit", 0.18, 1.6),
    (2012, 0, "arrival-time\nidentification", 0.18, -0.6),
    (2014, 0, "maximum\nlikelihood", -0.18, 0.6),
]
LANES = ["VCTE / 1-D TE", "SWEI / ARFI\n(transferable)", "Inverse /\nvariational", "Machine\nlearning",
         "Quality, UQ,\nstandardisation"]


def fig_timeline():
    fig, ax = plt.subplots(figsize=(7.2, 4.2))
    lane_col = [OR, BL, INK, GR, GY]
    for yr, ln, txt, dy, dx in TIMELINE:
        ax.plot(yr, ln, "o", ms=5, color=lane_col[ln], mec="white", mew=0.8, zorder=3)
        ax.text(yr + dx, ln + dy, txt, fontsize=5.8, ha="center", va="bottom" if dy > 0 else "top", color=INK,
                linespacing=1.0)
        if dx:
            ax.plot([yr, yr + dx], [ln, ln + dy * 0.9], color=GY, lw=0.4, zorder=2)
    for i in range(len(LANES)):
        ax.axhline(i, color="#e4e4e4", lw=0.7, zorder=0)
    ax.set_yticks(range(len(LANES))); ax.set_yticklabels(LANES, fontsize=7)
    ax.set_ylim(-0.6, len(LANES) - 0.35); ax.set_xlim(1992, 2029)
    ax.set_xticks(range(1995, 2030, 5)); ax.set_xlabel("year of publication")
    ax.spines["left"].set_visible(False); ax.tick_params(axis="y", length=0)
    fig.savefig(os.path.join(OUT, "fig4_timeline.png"))
    plt.close(fig)


# ------------------------------------------------------------------ Figure 5: reliability vs per-acquisition uncertainty
def fig_uncertainty():
    z, t = fw.export_grid()
    fig, axs = plt.subplots(1, 2, figsize=(7.2, 2.9), gridspec_kw=dict(width_ratios=[1.15, 1]))
    plt.subplots_adjust(wspace=0.35)
    # (A) ten acquisitions in one examination: per-acquisition estimate with naive 95% CI, and median/IQR
    ax = axs[0]
    rng = np.random.default_rng(5)
    cs, los, his = [], [], []
    for k in range(10):
        _, _, _, U = noisy_map(c=1.6, snr=10.0, seed=200 + k)
        c, ci, ok = cmp.peak_tof(U, z, t, ROI_Z, ROI_T)
        cs.append(c); los.append(ci[0]); his.append(min(ci[1], 4))
    cs = np.array(cs); E = 3 * 1.0 * cs ** 2        # E = 3 rho c^2 (kPa, rho = 1000 kg/m3)
    q1, med, q3 = np.percentile(E, [25, 50, 75])
    for k in range(10):
        ax.plot([k + 1, k + 1], [3 * los[k] ** 2, 3 * his[k] ** 2], color=BL, lw=1.2)
        ax.plot(k + 1, E[k], "o", ms=4, color=BL)
    ax.axhspan(q1, q3, color=OR, alpha=0.18, lw=0)
    ax.axhline(med, color=OR, lw=1.3)
    ax.axhline(3 * 1.6 ** 2, color=INK, lw=0.8, ls=":")
    ax.text(0.03, 0.97, f"orange line: median {med:.1f} kPa; band: IQR\nIQR/M = {(q3 - q1) / med:.2f}; dotted: true value\nbars: naive 95% interval per acquisition", transform=ax.transAxes, fontsize=6.3, va="top")
    ax.set_xlim(0.3, 10.7); ax.set_xticks(range(1, 11))
    ax.set_xlabel("acquisition"); ax.set_ylabel(r"$E = 3\rho c^2$ (kPa)")
    ax.set_title("One examination: spread vs per-acquisition interval", fontsize=8.3)
    label(ax, "A")
    # (B) empirical coverage of naive OLS intervals
    ax = axs[1]
    settings = [("white", dict(sigma_z=0.0, sigma_t=0.0, depth_ratio=1.0)), ("correlated", NOISE_CORR)]
    res = {}
    for name, nz in settings:
        for est in ("Peak-TOF", "Phase"):
            hit = 0; n = 0
            for s in range(300):
                _, _, _, U = noisy_map(c=2.0, snr=15.0, noise=nz, seed=5000 + s)
                f = cmp.peak_tof if est == "Peak-TOF" else cmp.phase_velocity
                c, ci, ok = f(U, z, t, ROI_Z, ROI_T)
                if np.isfinite(ci[0]):
                    n += 1; hit += ci[0] <= 2.0 <= ci[1]
            res[(name, est)] = hit / max(n, 1)
    xs = np.arange(2)
    for j, (est, col) in enumerate((("Peak-TOF", OR), ("Phase", GR))):
        v = [res[(nm, est)] for nm, _ in settings]
        ax.bar(xs + (j - 0.5) * 0.34, v, width=0.3, color=col, label=est, edgecolor="white", linewidth=1)
        for x, vv in zip(xs + (j - 0.5) * 0.34, v):
            ax.text(x, vv + 0.02, f"{vv:.2f}", ha="center", fontsize=6.5)
    ax.axhline(0.95, color=INK, lw=0.8, ls="--"); ax.text(1.85, 0.965, "nominal 0.95", fontsize=6.3, va="bottom", ha="right")
    ax.set_xticks(xs); ax.set_xticklabels(["white noise", "correlated,\ndepth-dependent noise"], fontsize=7)
    ax.set_ylim(0, 1.12); ax.set_xlim(-0.5, 1.85); ax.set_ylabel("empirical coverage")
    ax.set_title("Naive regression intervals: coverage", fontsize=8.3)
    ax.legend(fontsize=6.5, loc="upper right", ncol=2, bbox_to_anchor=(1.0, 0.74))
    label(ax, "B")
    fig.text(0.5, -0.04, "Simulated illustration. (A) ten acquisitions, c = 1.6 m/s, SNR 10 dB; (B) 300 realisations "
             "per bar, c = 2 m/s, SNR 15 dB; intervals from ordinary least squares on arrival times or phases.",
             ha="center", fontsize=6.6, color=GY)
    fig.savefig(os.path.join(OUT, "fig5_uncertainty.png"))
    plt.close(fig)
    return res


if __name__ == "__main__":
    which = sys.argv[1:] or ["1", "2", "3", "4", "5"]
    if "1" in which: fig_acquisition()
    if "2" in which: fig_taxonomy()
    if "4" in which: fig_timeline()
    if "3" in which: print("tutorial", fig_tutorial())
    if "5" in which: print("coverage", fig_uncertainty())
