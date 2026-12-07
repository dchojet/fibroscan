"""Summaries, tables and figures from results/mc_raw.jsonl (and verification/training outputs)."""
import json
from collections import defaultdict

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

import core
import forward as fw

# validated categorical order (dataviz reference palette, light mode); fixed per method
# Three comparators in colour (validated: CVD and normal-vision separation pass for all pairs);
# the proposed estimator in primary ink, the second-order variant in grey dashed; markers as secondary encoding.
INK, INK2, GRID = "#191919", "#666666", "#e4e4e4"
COL = {"RANSAC-TOF": "#f47230", "XCorr-TOF": "#00b894", "Phase-50Hz": "#257de0",
       "W1-CUE": INK, "W2-CUE": "#8a8a8a", "Radon-TOF": "#00b894", "Peak-TOF": "#f2a600"}
LS = {"W2-CUE": "--"}
MRK = {"RANSAC-TOF": "s", "XCorr-TOF": "^", "Phase-50Hz": "v", "Radon-TOF": "^", "Peak-TOF": "v",
       "W1-CUE": "o", "W2-CUE": "D"}
LAB = {"RANSAC-TOF": "RANSAC-TOF", "Radon-TOF": "Radon-sum TOF", "Peak-TOF": "Peak TOF",
       "XCorr-TOF": "XCorr-TOF", "Phase-50Hz": "Phase gradient 50 Hz",
       "W1-CUE": "CW-MWFE (1st order)", "W2-CUE": "CW-MWFE (2nd order)"}
FIGSET = ("RANSAC-TOF", "XCorr-TOF", "Phase-50Hz", "W2-CUE", "W1-CUE")
plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 8.5, "axes.edgecolor": INK2,
                     "axes.labelcolor": INK, "xtick.color": INK2, "ytick.color": INK2,
                     "axes.spines.top": False, "axes.spines.right": False, "axes.grid": True,
                     "grid.color": GRID, "grid.linewidth": 0.6, "legend.frameon": False,
                     "savefig.dpi": 300, "lines.linewidth": 1.6, "lines.markersize": 5})

rows = [json.loads(l) for l in open("results/mc_raw.jsonl")]
N_MAIN = len(rows)
# post-hoc comparators (same maps, matched by seed) and the 5 m/s extension E5
import os  # noqa: E402
if os.path.exists("results/extra_raw.jsonl"):
    extra = {d["seed"]: d["R"] for d in map(json.loads, open("results/extra_raw.jsonl"))}
    for r in rows:
        r["R"].update(extra[r["seed"]])
if os.path.exists("results/e5_raw.jsonl"):
    rows += [json.loads(l) for l in open("results/e5_raw.jsonl")]
METHODS = list(rows[0]["R"].keys())
for r in rows:
    for m in r["R"]:
        if m not in METHODS:
            METHODS.append(m)


def cell(filter_fn, method):
    e, cov, qcov, fail, widths = [], [], [], 0, []
    n = 0
    for r in rows:
        if not filter_fn(r) or method not in r["R"]:
            continue
        n += 1
        d = r["R"][method]
        c, ref = d["c"], r["c_ref"]
        if c is None or not np.isfinite(c):
            fail += 1
            continue
        if not d["ok"]:
            fail += 1
        e.append(c / ref - 1)
        if d.get("lo") is not None and np.isfinite(d["lo"]) and np.isfinite(d["hi"]):
            cov.append(d["lo"] <= ref <= d["hi"])
            widths.append((d["hi"] - d["lo"]) / ref)
        if d.get("qlo") is not None and np.isfinite(d["qlo"]) and np.isfinite(d["qhi"]):
            qcov.append(d["qlo"] <= ref <= d["qhi"])
    e = np.array(e)
    if e.size == 0:
        return dict(n=n)
    return dict(n=n, bias=100 * e.mean(), sd=100 * e.std(ddof=1), rmse=100 * np.sqrt(np.mean(e ** 2)),
                mae=100 * np.mean(np.abs(e)), fail=100 * fail / max(n, 1),
                cover=100 * np.mean(cov) if cov else np.nan, n_ci=len(cov),
                qcover=100 * np.mean(qcov) if qcov else np.nan,
                width=100 * np.median(widths) if widths else np.nan, e=e)


def paired_rmse_ratio(filter_fn, m1, m2, B=2000, seed=0):
    """RMSE(m1)/RMSE(m2) with a percentile bootstrap over realisations (paired)."""
    a, b = [], []
    for r in rows:
        if filter_fn(r) and np.isfinite(r["R"][m1]["c"]) and np.isfinite(r["R"][m2]["c"]):
            a.append(r["R"][m1]["c"] / r["c_ref"] - 1)
            b.append(r["R"][m2]["c"] / r["c_ref"] - 1)
    a, b = np.array(a) ** 2, np.array(b) ** 2
    rng = np.random.default_rng(seed)
    idx = rng.integers(0, a.size, (B, a.size))
    ratios = np.sqrt(a[idx].mean(1) / b[idx].mean(1))
    return float(np.sqrt(a.mean() / b.mean())), float(np.percentile(ratios, 2.5)), float(np.percentile(ratios, 97.5)), int(a.size)


S = {}
SNRS = (5, 10, 15, 20, 30)
SPEEDS = (1.0, 1.5, 2.0, 3.0, 4.0)

# ---------------------------------------------------------------- E1: SNR sweep
E1 = {}
for m in METHODS:
    for snr in SNRS:
        E1[(m, snr, "all")] = cell(lambda r, s=snr: r["exp"] == "E1_snr" and r["snr"] == s, m)
        for c in SPEEDS:
            E1[(m, snr, c)] = cell(lambda r, s=snr, c=c: r["exp"] == "E1_snr" and r["snr"] == s and r["c_true"] == c, m)

# ---------------------------------------------------------------- E2: noise types (15 dB), N3 from E1
NOISES = ("N1_white", "N2_white_hetero", "N3_corr_hetero", "N4_corr_hetero_outliers", "N5_oscillatory")
E2 = {}
for m in METHODS:
    for nk in NOISES:
        if nk == "N3_corr_hetero":
            E2[(m, nk)] = E1[(m, 15, "all")]
        else:
            E2[(m, nk)] = cell(lambda r, nk=nk: r["exp"] == "E2_noise" and r["noise"] == nk, m)

# ---------------------------------------------------------------- E3: model mismatch (15 dB, N3)
MODELS = ("plane", "spherical", "kv", "layered")
E3 = {}
for m in METHODS:
    for md in MODELS:
        for c in SPEEDS:
            if md == "plane":
                E3[(m, md, c)] = E1[(m, 15, c)]
            else:
                E3[(m, md, c)] = cell(lambda r, md=md, c=c: r["exp"] == "E3_mismatch" and r["model"] == md and r["c_true"] == c, m)
        E3[(m, md, "all")] = (E1[(m, 15, "all")] if md == "plane" else
                              cell(lambda r, md=md: r["exp"] == "E3_mismatch" and r["model"] == md, m))

# ---------------------------------------------------------------- paired comparisons
PAIRS = {}
for snr in SNRS:
    for c in SPEEDS:
        PAIRS[("W1-CUE/RANSAC-TOF", snr, c)] = paired_rmse_ratio(
            lambda r, s=snr, c=c: r["exp"] == "E1_snr" and r["snr"] == s and r["c_true"] == c, "W1-CUE", "RANSAC-TOF")
    PAIRS[("W1-CUE/RANSAC-TOF", snr, "all")] = paired_rmse_ratio(
        lambda r, s=snr: r["exp"] == "E1_snr" and r["snr"] == s, "W1-CUE", "RANSAC-TOF")
    PAIRS[("W1-CUE/Radon-TOF", snr, "all")] = paired_rmse_ratio(
        lambda r, s=snr: r["exp"] == "E1_snr" and r["snr"] == s, "W1-CUE", "Radon-TOF")
    PAIRS[("W1-CUE/W1-CUE-diag", snr, "all")] = paired_rmse_ratio(
        lambda r, s=snr: r["exp"] == "E1_snr" and r["snr"] == s, "W1-CUE", "W1-CUE-diag")
    PAIRS[("W1-CUE/W2-CUE", snr, "all")] = paired_rmse_ratio(
        lambda r, s=snr: r["exp"] == "E1_snr" and r["snr"] == s, "W1-CUE", "W2-CUE")
    for m2 in ("XCorr-TOF", "Phase-50Hz"):
        PAIRS[(f"W1-CUE/{m2}", snr, "all")] = paired_rmse_ratio(
            lambda r, s=snr: r["exp"] == "E1_snr" and r["snr"] == s, "W1-CUE", m2)
        for c in SPEEDS:
            PAIRS[(f"W1-CUE/{m2}", snr, c)] = paired_rmse_ratio(
                lambda r, s=snr, c=c: r["exp"] == "E1_snr" and r["snr"] == s and r["c_true"] == c, "W1-CUE", m2)
for m2 in ("RANSAC-TOF", "XCorr-TOF", "Phase-50Hz"):
    for nk in NOISES:
        if nk != "N3_corr_hetero":
            PAIRS[(f"W1-CUE/{m2}", nk, "all")] = paired_rmse_ratio(
                lambda r, nk=nk: r["exp"] == "E2_noise" and r["noise"] == nk, "W1-CUE", m2)
    for md in MODELS[1:]:
        PAIRS[(f"W1-CUE/{m2}", md, "all")] = paired_rmse_ratio(
            lambda r, md=md: r["exp"] == "E3_mismatch" and r["model"] == md, "W1-CUE", m2)

# ---------------------------------------------------------------- E5: 5 m/s extension (post hoc)
E5 = {}
for m in METHODS:
    for snr in (10, 15, 20):
        E5[(m, snr)] = cell(lambda r, s=snr: r["exp"] == "E5_speed5" and r["snr"] == s, m)
for m2 in ("RANSAC-TOF", "XCorr-TOF", "Phase-50Hz"):
    for snr in (10, 15, 20):
        PAIRS[(f"W1-CUE/{m2}", f"E5_{snr}", "all")] = paired_rmse_ratio(
            lambda r, s=snr: r["exp"] == "E5_speed5" and r["snr"] == s, "W1-CUE", m2)

# runtime
RT = {k: float(np.median([r[k] for r in rows if k in r])) for k in
      ("rt_peak_ms", "rt_ransac_ms", "rt_radon_ms", "rt_W1_cue_ms", "rt_W2_cue_ms")}
for m in ("XCorr-TOF", "Phase-50Hz"):
    RT[f"rt_{m}_ms"] = float(np.median([r["R"][m]["ms"] for r in rows if m in r["R"]]))


def strip(d):
    return {k: v for k, v in d.items() if k != "e"}


summary = dict(
    E1={f"{m}|{s}|{c}": strip(v) for (m, s, c), v in E1.items()},
    E2={f"{m}|{nk}": strip(v) for (m, nk), v in E2.items()},
    E3={f"{m}|{md}|{c}": strip(v) for (m, md, c), v in E3.items()},
    E5={f"{m}|{s}": strip(v) for (m, s), v in E5.items()},
    pairs={f"{k[0]}|{k[1]}|{k[2]}": v for k, v in PAIRS.items()},
    runtime_ms=RT, n_rows=N_MAIN)
json.dump(summary, open("results/summary.json", "w"), indent=1, default=float)

# ================================================================= FIGURES
def save(fig, name):
    fig.savefig(f"figures/{name}.png", bbox_inches="tight")
    fig.savefig(f"figures/{name}.pdf", bbox_inches="tight")
    plt.close(fig)


# Fig 1: example map + test functions
z, t = fw.export_grid()
rng = np.random.default_rng(7)
nm = fw.NoiseModel(z, t, sigma_z=2.0, sigma_t=4.0, depth_ratio=3.0)
u = fw.plane_elastic(z, t, 2.0)
zm, tm = (z >= 25) & (z <= 65), (t >= 0) & (t <= 90)
peak = np.abs(u[np.ix_(zm, tm)]).max()
U = u + nm.sample(rng, fw.level_for_snr(peak, nm.s_shape[zm], 15), peak)
fig, ax = plt.subplots(1, 2, figsize=(7.1, 2.8), gridspec_kw=dict(width_ratios=[1.5, 1], wspace=0.45))
im = ax[0].imshow(U, aspect="auto", origin="upper", extent=[t[0], t[-1], z[-1], z[0]],
                  cmap="RdBu_r", vmin=-1.2, vmax=1.2, interpolation="nearest")
ax[0].grid(False)
ax[0].plot([25 / 2.0, 65 / 2.0], [25, 65], color=INK, lw=0.8, ls="--")
ax[0].text(34, 47, "arrival t = z/c", color=INK, fontsize=7.5, rotation=-34)
ax[0].add_patch(plt.Rectangle((0, 25), 90, 40, fill=False, ec=INK, lw=1.0))
for (zc, tc, hz, ht) in ((37.0, 15.0, 7.0, 6.0), (53.0, 30.0, 12.0, 10.0), (45.0, 70.0, 4.0, 3.0)):
    ax[0].add_patch(plt.Rectangle((tc - ht, zc - hz), 2 * ht, 2 * hz, fill=False, ec=INK, lw=0.8, ls=":"))
ax[0].text(1.5, 23.5, "ROI", fontsize=7.5, color=INK)
ax[0].set_xlabel("Time (ms)")
ax[0].set_ylabel("Depth (mm)")
ax[0].set_title("(a) Synthetic depth–time map, c = 2 m/s, 15 dB", fontsize=8.5, loc="left", color=INK)
cb = fig.colorbar(im, ax=ax[0], fraction=0.04, pad=0.02)
cb.set_label("Displacement (a.u.)", fontsize=7.5)
s = np.linspace(-1.2, 1.2, 600)
for q, ls, colr in ((6, "-", "#257de0"), (3, ":", INK2)):
    ax[1].plot(s, core.bump(s, 0, q), ls=ls, color=colr, lw=1.6)
ax[1].plot(s, core.bump(s, 1, 6) / 4, ls="--", color="#257de0", lw=1.2)
ax[1].set_xlabel("Normalised coordinate s")
ax[1].set_title("(b) Test-function profiles", fontsize=8.5, loc="left", color=INK)
ax[1].text(0.05, 0.93, "ψ(s) = (1−s²)⁶", color=INK, fontsize=7.5)
ax[1].text(0.38, 0.55, "(1−s²)³ (C², drafts)", color=INK2, fontsize=7.5)
ax[1].text(0.25, -0.28, "ψ′ (×¼)", color=INK, fontsize=7.5)
ax[1].set_ylim(-0.45, 1.1)
save(fig, "fig1_map_testfunctions")

# Fig 2: RMSE vs SNR, small multiples by speed
def line(ax, x, y, m):
    ax.plot(x, y, marker=MRK[m], color=COL[m], ls=LS.get(m, "-"), label=LAB[m],
            lw=2.2 if m == "W1-CUE" else 1.5, zorder=3 if m == "W1-CUE" else 2,
            markeredgecolor="white", markeredgewidth=0.6)


fig, axs = plt.subplots(1, 3, figsize=(7.1, 2.6), sharey=True)
for ax, c in zip(axs, (1.0, 2.0, 4.0)):
    for m in FIGSET:
        line(ax, SNRS, [E1[(m, s, c)]["rmse"] for s in SNRS], m)
    ax.set_yscale("log")
    ax.set_title(f"c = {c:g} m/s", fontsize=8.5, color=INK)
    ax.set_xlabel("SNR (dB)")
    ax.set_xticks(SNRS)
axs[0].set_ylabel("Relative RMSE (%)")
h, l = axs[0].get_legend_handles_labels()
fig.legend(h, l, loc="upper center", ncol=5, bbox_to_anchor=(0.5, 1.08), fontsize=7.5)
save(fig, "fig2_rmse_vs_snr")

# Fig 3: ablation (15 dB, N3, pooled over speeds)
ABL = [("W1-UW", "Unweighted LS"), ("W1-CW2S", "Two-step GMM"), ("W1-CUE-diag", "CUE, diagonal Σ"),
       ("W1-CUE-whiteCov", "CUE, white-noise Σ"), ("W1-CUE-nonparCov", "CUE, non-parametric Σ"),
       ("W1-CUE", "CUE, Matérn Σ (proposed)"), ("W1-CUE-oracle", "CUE, true Σ (oracle)")]
fig, axs = plt.subplots(1, 2, figsize=(7.1, 2.7), sharey=True)
for ax, snr in zip(axs, (10, 20)):
    vals = [E1[(m, snr, "all")]["rmse"] for m, _ in ABL]
    yy = np.arange(len(ABL))[::-1]
    ax.barh(yy, vals, color=["#9fb9d9"] * 5 + ["#257de0", "#9fb9d9"], height=0.6)
    for yv, v in zip(yy, vals):
        ax.text(v * 1.08, yv, f"{v:.1f}", va="center", fontsize=7.5, color=INK)
    ax.set_xscale("log")
    ax.set_xlim(right=max(vals) * 4)
    ax.set_yticks(yy)
    ax.set_yticklabels([n for _, n in ABL])
    ax.set_xlabel("Relative RMSE (%), log scale")
    ax.set_title(f"{snr} dB, correlated heteroscedastic noise", fontsize=8.5, color=INK, loc="left")
    ax.grid(axis="y", visible=False)
save(fig, "fig3_ablation")

# Fig 4: interval coverage vs SNR
COVS = [("W1-CUE", "cover", "Proposed: many-moment sandwich", INK, "o", "-"),
        ("W1-CUE", "qcover", "Proposed: CUE distance interval", INK, "o", "--"),
        ("W1-CUE-diag", "cover", "CUE, independence assumption", "#257de0", "v", "-"),
        ("W1-CUE-whiteCov", "cover", "CUE, white-noise covariance", "#00b894", "^", "-"),
        ("RANSAC-TOF", "cover", "RANSAC-TOF (OLS slope)", "#f47230", "s", "-")]
fig, ax = plt.subplots(figsize=(6.2, 2.8))
for m, key, lab, colr, mk, ls in COVS:
    xs = (10, 20) if m == "W1-CUE-whiteCov" else SNRS          # ablation computed at 10 and 20 dB only
    y = [E1[(m, s, "all")][key] for s in xs]
    ax.plot(xs, y, marker=mk, color=colr, ls=ls, label=lab, markeredgecolor="white", markeredgewidth=0.6)
ax.axhline(95, color=INK, lw=0.8)
ax.text(5, 97, "nominal 95%", va="bottom", fontsize=7.5, color=INK)
ax.set_xlabel("SNR (dB)")
ax.set_ylabel("Empirical coverage (%)")
ax.set_xticks(SNRS)
ax.set_ylim(0, 105)
ax.legend(fontsize=7, loc="center left", bbox_to_anchor=(1.02, 0.5), frameon=False)
save(fig, "fig4_coverage")

# Fig 5: model mismatch bias vs speed
TTL = {"plane": "(a) Plane (reference)", "spherical": "(b) Spreading",
       "kv": "(c) Kelvin–Voigt", "layered": "(d) Two-layer"}
fig, axs = plt.subplots(1, 4, figsize=(7.1, 2.4), sharey=True)
for ax, md in zip(axs, MODELS):
    YMAX = 35
    n_clip = 0
    for m in FIGSET:
        y = np.array([E3[(m, md, c)]["bias"] for c in SPEEDS])
        line(ax, SPEEDS, np.minimum(y, YMAX), m)
        for cx, yv in zip(SPEEDS, y):                 # annotate clipped (off-scale) points, stacked
            if yv > YMAX:
                short = {"Phase-50Hz": "Phase", "W2-CUE": "2nd order", "W1-CUE": "1st order"}.get(m, LAB[m])
                ax.annotate(f"{short}: {yv:.0f}%",
                            (cx, YMAX), xytext=(6, -3 - 9 * n_clip), textcoords="offset points",
                            fontsize=6, color=COL[m] if m != "W2-CUE" else INK2, va="top")
                n_clip += 1
    ax.set_ylim(-15, YMAX + 3)
    ax.axhline(0, color=INK2, lw=0.7)
    ax.set_title(TTL[md], fontsize=8, color=INK)
    ax.set_xlabel("Speed (m/s)")
axs[0].set_ylabel("Relative bias (%)")
h, l = axs[0].get_legend_handles_labels()
fig.legend(h, l, loc="upper center", ncol=5, bbox_to_anchor=(0.5, 1.1), fontsize=7.5)
save(fig, "fig5_mismatch_bias")

# console report
def fmt(d, k):
    v = d.get(k, np.nan)
    return f"{v:6.1f}" if v == v else "   nan"

print("E1 pooled RMSE% / bias% / coverage% by SNR")
for m in METHODS:
    print(f"{m:18s}", " ".join(f"{fmt(E1[(m, s, 'all')], 'rmse')}/{fmt(E1[(m, s, 'all')], 'bias')}/{fmt(E1[(m, s, 'all')], 'cover')}" for s in SNRS))
print("E2 RMSE% by noise (15 dB)")
for m in METHODS:
    print(f"{m:18s}", " ".join(fmt(E2[(m, nk)], "rmse") for nk in NOISES), " fail%:", " ".join(fmt(E2[(m, nk)], "fail") for nk in NOISES))
print("E3 bias% / RMSE% by model (pooled)")
for m in METHODS:
    print(f"{m:18s}", " ".join(f"{fmt(E3[(m, md, 'all')], 'bias')}/{fmt(E3[(m, md, 'all')], 'rmse')}" for md in MODELS))
print("paired RMSE ratios:")
for k, v in PAIRS.items():
    if k[2] == "all" or k[1] in (10, 20):
        print(k, np.round(v[:3], 3), v[3])
print("runtime ms", RT)
print("E5 (5 m/s) RMSE% / bias% / coverage% at 10/15/20 dB")
for m in ("Peak-TOF", "RANSAC-TOF", "Radon-TOF", "XCorr-TOF", "Phase-50Hz", "W2-CUE", "W1-CUE"):
    print(f"{m:18s}", " ".join(f"{fmt(E5[(m, s)], 'rmse')}/{fmt(E5[(m, s)], 'bias')}/{fmt(E5[(m, s)], 'cover')}" for s in (10, 15, 20)))
