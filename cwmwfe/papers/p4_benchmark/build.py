"""P4 — simulation benchmark of shear-wave-speed estimators (target: Ultrasonics). python papers/p4_benchmark/build.py"""
import json
import os
import sys
from collections import defaultdict

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, "papers"))
sys.path.insert(0, HERE)
import common as C                                     # noqa: E402
import references as R0                                # noqa: E402
from omml import cat, frac, paren, r, sub, sup, t      # noqa: E402
from analyse import kv_speeds                          # noqa: E402

P = C.PENDING
RES, FIG = os.path.join(HERE, "results"), os.path.join(HERE, "figures")
D = json.load(open(os.path.join(RES, "summary.json")))
S, CONDS = D["S"], {int(k): v for k, v in D["conds"].items()}
CID = {(cd["factor"], cd["level"]): cid for cid, cd in CONDS.items()}
EST = ["Peak-TOF", "RANSAC-TOF", "Radon-TOF", "XCorr-TOF", "Phase-f0", "W1-CUE"]
NAME = {"Peak-TOF": "Peak TOF", "RANSAC-TOF": "RANSAC TOF", "Radon-TOF": "Radon-sum TOF", "XCorr-TOF": "XCorr TOF",
        "Phase-f0": "Phase gradient", "W1-CUE": "Weak-form GMM"}
LS = ["Peak-TOF", "RANSAC-TOF", "XCorr-TOF", "Phase-f0"]

# ---------------------------------------------------------------- paired bootstrap from the raw records
RAW = defaultdict(dict)
for line in open(os.path.join(RES, "bench_raw.jsonl")):
    d = json.loads(line)
    RAW[(d["cid"], d["snr"])][d["seed"]] = d
RNG = np.random.default_rng(4)


def paired_ratio(cid, snr, a="W1-CUE", b="XCorr-TOF", B=2000):
    rows = list(RAW[(cid, snr)].values())
    ea = np.array([100 * (x["R"][a]["c"] - x["c_ref"]) / x["c_ref"] for x in rows])
    eb = np.array([100 * (x["R"][b]["c"] - x["c_ref"]) / x["c_ref"] for x in rows])
    ok = np.isfinite(ea) & np.isfinite(eb)
    ea, eb = ea[ok], eb[ok]
    f = lambda i: np.sqrt(np.mean(ea[i] ** 2) / np.mean(eb[i] ** 2))       # noqa: E731
    idx = RNG.integers(0, ea.size, (B, ea.size))
    v = np.array([f(i) for i in idx])
    return f(np.arange(ea.size)), np.percentile(v, 2.5), np.percentile(v, 97.5)


def g(fac, lev, snr, e, m="rmse", c0="all"):
    return S[f"{CID[(fac, lev)]}|{snr}|{c0}|{e}"].get(m, np.nan)


def f1(x, nd=1):
    return "—" if x is None or not np.isfinite(x) else f"{x:.{nd}f}"


def rng(vals, nd=1):
    """'a–b' range of values, or a single value when both ends round to the same number."""
    v = list(vals)
    a, b = f"{min(v):.{nd}f}", f"{max(v):.{nd}f}"
    return a if a == b else f"{a}–{b}"


B0 = ("baseline", "baseline")
N_MAPS = D["n_maps"]
N_COND = len(CONDS)
CORR = [cid for cid, cd in CONDS.items() if cd["factor"] not in ("freq_kv", "viscosity")
        and not (cd["factor"] in ("noise_corr_t", "noise_corr_z") and cd["level"] == "0")]
LSCOV = [S[f"{cid}|{s}|all|{e}"]["cover"] for cid in CORR for s in (10, 20) for e in ["Peak-TOF", "RANSAC-TOF",
                                                                                      "XCorr-TOF", "Phase-f0"]]
LSR = f"{min(LSCOV):.0f}–{max(LSCOV):.0f} %"
XF = {(cid, s): S[f"{cid}|{s}|all|XCorr-TOF"]["fail"] for cid in CONDS for s in (10, 20)}
XF_MAX = max(XF.values())
XF_WHERE = [(CONDS[cid]["level"], s) for (cid, s), v in XF.items() if v > 0]

# reference list
_USE = [1, 2, 3, 36, 35, 6, 7, 8, 31, 9, 32, 33, 27, 34, 11, 10, 41, 30, 40, 42, 28, 17, 19, 4]
REFS = [R0.REFS[i - 1] for i in _USE] + [
    "Chen S, Urban MW, Pislaru C, Kinnick R, Zheng Y, Yao A, et al. Shearwave dispersion ultrasound vibrometry "
    "(SDUV) for measuring tissue elasticity and viscosity. IEEE Trans Ultrason Ferroelectr Freq Control. "
    "2009;56(1):55–62. doi:10.1109/TUFFC.2009.1005.",
    "Rouze NC, Palmeri ML, Nightingale KR. An analytic, Fourier domain description of shear wave propagation "
    "in a viscoelastic medium using asymmetric Gaussian sources. J Acoust Soc Am. 2015;138(2):1012–1022. "
    "doi:10.1121/1.4927492.",
]
K = {old: k + 1 for k, old in enumerate(_USE)}
K["sduv"], K["rouze15"] = len(_USE) + 1, len(_USE) + 2


def c(*keys):
    return "[" + ",".join(str(K[k]) for k in keys) + "]"


OUT = os.path.join(C.OUT_DIR, "P4_Ultrasonics_SWS_estimator_benchmark.docx")


def body(cite):
    ms = C.new_ms(cite)
    C.front(ms, "Which shear-wave speed estimator for transient elastography? A simulation benchmark of six "
                "estimators across excitation frequency, viscosity, frame rate, region of interest and noise "
                "correlation", "Benchmark of transient-elastography speed estimators", "Research Article",
            ["Transient elastography", "Shear-wave speed", "Time of flight", "Cross-correlation", "Dispersion",
             "Confidence interval", "Simulation"])
    # ------------------------------------------------------------ abstract
    bx = {e: g(*B0, 20, e) for e in EST}
    bcov = {e: g(*B0, 20, e, "cover") for e in LS + ["W1-CUE"]}
    rr = paired_ratio(CID[B0], 20)
    kv50 = CID[("freq_kv", "50 Hz")]
    ph_fail = max(g(fa, lv, s, "Phase-f0", "fail") for (fa, lv) in [("freq_kv", "50 Hz"), ("freq_kv", "75 Hz"),
                                                                    ("freq_kv", "100 Hz"), ("viscosity", "4")]
                  for s in (10, 20))
    fr = [g("frame_rate", lv, 20, "XCorr-TOF") for lv in ("1.5 kHz", "3 kHz", "12 kHz")] + [bx["XCorr-TOF"]]
    roi10 = {e: g("roi_length", "10 mm", 20, e) for e in EST}
    ms.heading("Abstract", 1)
    ms.para(
        "The shear-wave speed reported by transient elastography depends on the estimator applied to the "
        "depth–time displacement map. However, estimators have rarely been compared across acquisition settings "
        "on maps with known ground truth. We simulated " + f"{N_MAPS:,}" + " maps under " + f"{N_COND}" +
        " conditions, varying one factor at a time from a 50 Hz, 6 kHz, 25–65 mm baseline. Excitation "
        "frequency (25–100 Hz) was varied in elastic and Kelvin–Voigt media. The other factors were viscosity "
        "(0–4 Pa·s), frame rate (1.5–12 kHz), region-of-interest (ROI) length (10–40 mm) and the temporal and "
        "depth correlation of the noise. Every condition was run at 10 and 20 dB and at 1, 2 and 4 m/s. Six "
        "estimators were compared: peak, RANSAC, Radon-sum "
        "and cross-correlation time of flight (TOF), the phase gradient at the excitation frequency, and a "
        "weak-form generalised-method-of-moments (GMM) estimator. Cross-correlation TOF was the most accurate "
        f"estimator in most conditions and failed only with a 10-mm ROI at 10 dB ({XF_MAX:.0f} %). Its "
        f"baseline relative RMSE at 20 dB was {bx['XCorr-TOF']:.1f} %, versus "
        f"{bx['W1-CUE']:.1f} % for weak-form GMM, {bx['Phase-f0']:.1f} % for the phase gradient and "
        f"{bx['RANSAC-TOF']:.1f}–{bx['Radon-TOF']:.1f} % for RANSAC and Radon-sum TOF. ROI "
        f"length dominated accuracy (10-mm ROI: {min(roi10.values()):.1f}–{max(roi10.values()):.1f} %), "
        f"whereas frame rate had almost no effect ({min(fr):.1f}–{max(fr):.1f} % for cross-correlation TOF). "
        "The phase gradient failed in viscoelastic media (up to " + f"{ph_fail:.0f}" + " % failures). In "
        "dispersive media all TOF-type and weak-form estimates stayed close to the low-frequency speed rather "
        "than the phase velocity at the excitation frequency. Least-squares 95 % intervals of all TOF and phase "
        f"estimators under-covered whenever the noise was correlated (baseline {min(bcov[e] for e in LS):.0f}–"
        f"{max(bcov[e] for e in LS):.0f} %), whereas the weak-form GMM interval covered "
        f"{bcov['W1-CUE']:.0f} %. Cross-correlation TOF is therefore the preferred point estimator, but its "
        "standard interval should not be used for single-acquisition quality control.", indent=False)
    ms.heading("Highlights", 1)
    ms.bullets([
        f"{N_MAPS:,} simulated transient-elastography maps with known speed, 24 conditions",
        "Cross-correlation time of flight was the most accurate and most robust estimator",
        "ROI length dominated accuracy; frame rate between 1.5 and 12 kHz hardly mattered",
        f"Least-squares 95 % intervals covered only {LSR} under correlated noise",
        "In viscoelastic media the phase gradient failed and ‘speed’ was estimator-dependent",
    ])
    # ------------------------------------------------------------ introduction
    ms.heading("1. Introduction", 1)
    ms.para(
        f"Vibration-controlled transient elastography (VCTE) estimates liver stiffness from the propagation "
        f"speed of a low-frequency shear pulse tracked along an ultrasound beam {c(1, 36)} and is part of "
        f"guideline-based assessment of liver fibrosis {c(2, 3, 4)}. The tracked axial displacement forms a "
        f"depth–time map from which an effective speed is extracted. Many estimators are available. "
        f"Time-of-flight (TOF) methods use the arrival of a waveform feature {c(6, 7)}. Their variants include "
        f"robust line fitting by RANSAC {c(8, 31)}, trajectory summation (Radon-sum TOF) {c(9)}, refined "
        f"arrival-time searches {c(33)} and Fourier-domain shift matching {c(32)}. Phase-velocity methods track "
        f"the phase of one frequency along depth {c(27, 34, 'sduv')}. Model-fitting and inverse approaches have "
        f"been developed specifically for transient elastography {c(35, 11, 10)}. Finally, weak-form estimators "
        f"integrate the wave equation against test functions {c(17)}.")
    ms.para(
        f"How the choice of estimator interacts with the acquisition is less well documented. In viscoelastic "
        f"media, TOF speeds depend on the waveform feature and on the ROI because the pulse disperses "
        f"{c(7, 'rouze15')}, and system-dependent factors cause bias and variance between platforms {c(41)}. "
        f"Clinical reliability is judged from the spread of repeated measurements {c(40)} rather than from an "
        "uncertainty attached to each acquisition. Comparisons of VCTE estimators have mostly used a single "
        "acquisition setting and have rarely evaluated the confidence intervals that the estimators can report. "
        "Ground truth is unavailable in vivo and limited in phantoms "
        f"{c(42)}, so simulation with forward models independent of the estimators {c(28)} is the natural "
        "setting for such a comparison.")
    ms.para(
        "This study compares six estimators on new simulated maps, varying one factor at a time. The factors "
        "are the excitation frequency (in elastic and viscoelastic media), the viscosity, the frame rate, the "
        "ROI length and the temporal and depth correlation of the noise. We report accuracy, failure rate, "
        "computational cost and the calibration of 95 % intervals. In dispersive media we also ask which "
        "speed each estimator actually measures. The weak-form GMM estimator included here was introduced "
        "in a companion methods article ", ("[companion article P1, in preparation]", P),
". There it was compared with TOF estimators across signal-to-noise ratio, noise model and "
        "model mismatch at a single acquisition setting. The present maps, factors and analyses are new and "
        "do not overlap with that study, and its estimator settings were used unchanged.")
    # ------------------------------------------------------------ methods
    ms.heading("2. Materials and methods", 1)
    ms.heading("2.1. Simulated displacement maps", 2)
    ms.para(
        "Maps were simulated on a depth grid of 20–70 mm (0.5 mm steps). The time grid started 10 ms before "
        "excitation and was sampled at the frame rate of the condition (6 kHz at baseline). The source was a single-period "
        "sinusoid of frequency f (50 Hz at baseline). In elastic media the field is the exact plane wave "
        "u(z, t) = s(t − z/c", ("0", "sub"), "). Viscoelastic fields were computed with a one-dimensional "
        "finite-difference time-domain solver of the Kelvin–Voigt wave equation", keep_next=True)
    ms.equation(cat(sub(r("u"), r("tt")), t(" = "), sup(sub(r("c"), t("0")), t("2")), sub(r("u"), r("zz")),
                    t(" + "), r("η"), sub(r("u"), r("zzt")), t(",")))
    ms.para(
        "with η expressed as a kinematic viscosity (1 mm", ("2", "sup"), "/ms corresponds to 1 Pa·s at a density "
        "of 1000 kg/m", ("3", "sup"), "), and resampled onto the export grid. For this medium the phase and "
        "group velocities at angular frequency ω are", keep_next=True)
    ms.equation(cat(sub(r("c"), r("p")), t(" = "), frac(r("ω"), cat(t("Re "), r("k"), paren(r("ω")))), t(",   "),
                    sub(r("c"), r("g")), t(" = "), sup(paren(frac(cat(t("d Re "), r("k")), cat(t("d"), r("ω")))),
                                                       t("−1")), t(",   "),
                    r("k"), paren(r("ω")), t(" = "), frac(r("ω"), cat(t("√"), paren(cat(sup(sub(r("c"), t("0")), t("2")),
                                                                                       t(" + i"), r("ωη"))))), t(".")))
    ms.para(
        "Noise was drawn from a separable Gaussian model with depth-increasing level (factor 3 over the map)"
        ". Its correlation was Gaussian, with width σ", ("z", "sub"), " in depth and σ", ("t", "sub"),
        " in time (baseline 1 mm and 0.67 ms). It was scaled so that the ratio of the peak displacement in the "
        "ROI to the root-mean-square noise level over the ROI equalled 10 or 20 dB. The temporal correlation was "
        "defined in milliseconds, so that changing the frame rate did not change the physical noise. The "
        "per-depth median of the pre-excitation baseline was subtracted from each map before estimation.")
    ms.heading("2.2. Factors and design", 2)
    ms.para(
        "Starting from the baseline, one factor was changed at a time (Table 1). Each condition was simulated "
        "for true speeds c", ("0", "sub"), " = 1, 2 and 4 m/s (apparent Young’s moduli of about 3, 12 and "
        "48 kPa) at 10 and 20 dB. With 50 independent noise realisations per cell, this gave "
        f"{N_COND} × 3 × 2 × 50 = {N_MAPS:,} maps (Fig. 1). The time window was extended to 130 ms at 25 Hz so "
        "that the longer pulse remained inside it. Seeds (5,000,000 + offset) are disjoint from those of the "
        "companion study.")
    ms.table(["Factor", "Levels (baseline in bold)", "Medium"], [
        ["Excitation frequency f", ["25, ", ("50", "b"), ", 75, 100 Hz"], "Elastic and Kelvin–Voigt (η = 2 Pa·s)"],
        ["Viscosity η", [("0", "b"), ", 0.5, 1, 2, 4 Pa·s"], "Kelvin–Voigt, f = 50 Hz"],
        ["Frame rate", ["1.5, 3, ", ("6", "b"), ", 12 kHz"], "Elastic"],
        ["ROI length (centred at 45 mm)", ["10, 20, 30, ", ("40", "b"), " mm"], "Elastic"],
        ["Temporal noise correlation σt", ["0, 0.17, 0.33, ", ("0.67", "b"), ", 1.33 ms"], "Elastic"],
        ["Depth noise correlation σz", ["0, 0.5, ", ("1", "b"), ", 2 mm"], "Elastic"],
    ], "Factors varied one at a time from the baseline. Every condition was simulated at 1, 2 and 4 m/s and at "
       "10 and 20 dB with 50 realisations.", col_widths_cm=[4.6, 5.4, 6.0], left_cols=(0, 1, 2))
    ms.figure(os.path.join(FIG, "fig1_examples.png"),
              "Example maps (c₀ = 2 m/s, 20 dB) at the baseline and at extreme levels of five factors; rectangles "
              "mark the ROI used for estimation.", width_cm=15.5)
    ms.heading("2.3. Estimators", 2)
    ms.para(
        "All six estimators used the same ROI and a common speed range of 0.5–6 m/s (Table 2). The ROI "
        "spanned the depth range of the condition and the time window from excitation to the end of the "
        "record. The four TOF and phase "
        "estimators fit a straight line by ordinary least squares and report the conventional 95 % interval "
        "from the slope standard error; Radon-sum TOF provides no interval. The phase gradient used the "
        "Fourier component at the excitation frequency of the condition. The weak-form GMM estimator used the "
        "settings frozen in the companion study, without any re-tuning. These were 765 test functions at "
        "baseline, smoothness 6, shrinkage 0.1 and a Matérn noise covariance estimated from the baseline. Its "
        "test-function time scales were not adapted to the excitation frequency.")
    ms.table(["Estimator", "Principle", "Interval", "Ref."], [
        ["Peak TOF", "Arrival = displacement peak at each depth; straight-line fit", "OLS slope", c(6, 7)],
        ["RANSAC TOF", "Peak arrival times; consensus line fit (300 iterations, 1.5 ms threshold)", "OLS slope (inliers)", c(8, 31)],
        ["Radon-sum TOF", "Maximum of displacement summed along straight trajectories", "None", c(9)],
        ["XCorr TOF", "Normalised cross-correlation delay to the ROI-centre trace, parabolic refinement; OLS line", "OLS slope", c(6, 30)],
        ["Phase gradient", "Unwrapped phase of the component at f versus depth; OLS line", "OLS slope", c(27, 34)],
        ["Weak-form GMM", "First-order weak-form moments, Kronecker noise-covariance propagation, continuous-updating GMM",
         "Many-moment sandwich", c(17, 19)],
    ], "Estimators. OLS, ordinary least squares.", col_widths_cm=[2.8, 8.4, 3.2, 1.6], left_cols=(0, 1, 2),
        font_pt=9)
    ms.heading("2.4. Performance measures", 2)
    ms.para(
        "For each condition, SNR and estimator we computed the relative bias and the relative root-mean-square "
        "error (RMSE) of the estimate with respect to a reference speed. Both were expressed in percent and "
        "pooled over the three speeds (150 maps), and a percentile bootstrap 95 % confidence interval of the "
        "RMSE was added. We also report the failure rate (estimator-reported failure or non-finite estimate), "
        "the empirical coverage of the nominal 95 % intervals, the median relative interval width and the "
        "median runtime. Non-finite estimates are excluded from the RMSE, and a missing interval counts as "
        "non-covering. Paired "
        "comparisons used the bootstrap distribution of the RMSE ratio over the same maps. The reference speed "
        "was c", ("0", "sub"), " for elastic media and the phase velocity at the excitation frequency for "
        "Kelvin–Voigt media. Because the latter choice is not unique, Section 3.2 compares the estimates with "
        "c", ("0", "sub"), ", the phase velocity and the group velocity.")
    # ------------------------------------------------------------ results
    ms.heading("3. Results", 1)
    ms.heading("3.1. Baseline", 2)

    def brow(e):
        out = [NAME[e]]
        for s in (10, 20):
            dd = S[f"{CID[B0]}|{s}|all|{e}"]
            ci = dd["rmse_ci"]
            out += [f"{dd['bias']:+.1f}", f"{dd['rmse']:.1f} ({ci[0]:.1f}–{ci[1]:.1f})",
                    "—" if e == "Radon-TOF" else f"{dd['cover']:.0f}", f"{dd['fail']:.0f}"]
        out.append(f"{S[f'{CID[B0]}|20|all|{e}']['ms']:.0f}")
        return out
    ms.table(["Estimator", "Bias 10 dB", "RMSE 10 dB (95 % CI)", "Cov.", "Fail", "Bias 20 dB",
              "RMSE 20 dB (95 % CI)", "Cov.", "Fail", "Time (ms)"], [brow(e) for e in EST],
             "Baseline condition (50 Hz, elastic, 6 kHz, 40-mm ROI, σt = 0.67 ms, σz = 1 mm). Columns give the "
             "relative bias and RMSE (%), coverage of nominal 95 % intervals (%), failure rate (%) and median "
             "runtime per map "
             "(150 maps per SNR).",
             col_widths_cm=[2.5, 1.2, 2.3, 0.9, 0.8, 1.2, 2.3, 0.9, 0.8, 1.2], font_pt=8)
    tb = ms.tab_no
    ms.para(
        f"At baseline (Table {tb}) cross-correlation TOF had the lowest RMSE at both SNRs. At 20 dB its RMSE "
        f"was {bx['XCorr-TOF']:.1f} %, against {bx['W1-CUE']:.1f} % for weak-form GMM (paired RMSE ratio "
        f"{rr[0]:.2f}, 95 % CI {rr[1]:.2f}–{rr[2]:.2f}). The phase gradient reached {bx['Phase-f0']:.1f} %, "
        f"and peak, RANSAC and Radon-sum TOF reached {bx['Peak-TOF']:.1f}, {bx['RANSAC-TOF']:.1f} and "
        f"{bx['Radon-TOF']:.1f} %. At 10 dB, peak TOF deteriorated sharply ({g(*B0, 10, 'Peak-TOF'):.1f} %), whereas "
        f"cross-correlation TOF ({g(*B0, 10, 'XCorr-TOF'):.1f} %) and weak-form GMM "
        f"({g(*B0, 10, 'W1-CUE'):.1f} %) remained comparable. Coverage separated the estimators more clearly "
        f"than accuracy. The least-squares intervals covered {min(bcov[e] for e in LS):.0f}–"
        f"{max(bcov[e] for e in LS):.0f} % at 20 dB, and the narrow cross-correlation interval (median width "
        f"{g(*B0, 20, 'XCorr-TOF', 'width'):.1f} %) covered only {bcov['XCorr-TOF']:.0f} %. The weak-form "
        f"interval (median width {g(*B0, 20, 'W1-CUE', 'width'):.1f} %) covered {bcov['W1-CUE']:.0f} %.")
    ms.figure(os.path.join(FIG, "fig2_rmse_20dB.png"),
              "Relative RMSE at 20 dB as a function of each factor (150 maps per point, pooled over 1, 2 and "
              "4 m/s). Values above the axis limit are printed next to the clipped points.", width_cm=16)
    # 3.2 frequency and dispersion
    ms.heading("3.2. Excitation frequency and dispersion", 2)
    fe = {lv: {e: g("freq_elastic" if lv != "50 Hz" else "baseline", lv if lv != "50 Hz" else "baseline", 20, e)
               for e in EST} for lv in ("25 Hz", "50 Hz", "75 Hz", "100 Hz")}
    ms.para(
        f"In elastic media (Fig. 2a) peak, RANSAC and Radon-sum TOF benefited strongly from a higher excitation "
        f"frequency. Their RMSE fell from {rng(fe['25 Hz'][e] for e in ('Peak-TOF', 'RANSAC-TOF', 'Radon-TOF'))} "
        f"% at 25 Hz to {rng(fe['100 Hz'][e] for e in ('Peak-TOF', 'RANSAC-TOF', 'Radon-TOF'))} % at 100 Hz, "
        "because a "
        "shorter pulse gives a sharper arrival feature. Cross-correlation TOF, the phase gradient and weak-form "
        f"GMM were much less sensitive ({min(fe[l]['XCorr-TOF'] for l in fe):.1f}–"
        f"{max(fe[l]['XCorr-TOF'] for l in fe):.1f} %, {min(fe[l]['Phase-f0'] for l in fe):.1f}–"
        f"{max(fe[l]['Phase-f0'] for l in fe):.1f} % and {min(fe[l]['W1-CUE'] for l in fe):.1f}–"
        f"{max(fe[l]['W1-CUE'] for l in fe):.1f} %), because they use the whole waveform.")

    def drow(c0):
        cp, cg = kv_speeds(c0, 2.0, 0.05)
        return [f"{c0:g}", f"{cp:.3f}", f"{cg:.3f}"] + \
               [f"{S[f'{kv50}|20|{c0}|{e}']['median_est']:.3f}" for e in EST]
    ms.table(["c₀ (m/s)", "c_p(50 Hz)", "c_g(50 Hz)"] + [NAME[e] for e in EST], [drow(x) for x in (1.0, 2.0, 4.0)],
             "Kelvin–Voigt medium (η = 2 Pa·s, f = 50 Hz, 20 dB). Columns give the low-frequency speed c₀, phase "
             "velocity c_p and group velocity c_g at 50 Hz, and the median estimate of each estimator (m/s; 50 "
             "maps per cell).",
             col_widths_cm=[1.4, 1.6, 1.6, 1.5, 1.7, 1.7, 1.6, 1.6, 1.7], font_pt=8.5)
    td = ms.tab_no
    m1 = {e: S[f'{kv50}|20|1.0|{e}']['median_est'] for e in EST}
    cp1, cg1 = kv_speeds(1.0, 2.0, 0.05)
    ms.para(
        f"In the Kelvin–Voigt medium the estimators measured different quantities (Table {td}, Fig. 3). At "
        f"c₀ = 1 m/s the phase velocity at 50 Hz is {cp1:.3f} m/s and the group velocity {cg1:.3f} m/s. Yet "
        f"the median estimates of cross-correlation TOF ({m1['XCorr-TOF']:.3f} m/s) and weak-form GMM "
        f"({m1['W1-CUE']:.3f} m/s) were within {100 * max(m1['XCorr-TOF'], m1['W1-CUE']) - 100:.0f} % of c₀. "
        f"Peak and RANSAC TOF gave {m1['Peak-TOF']:.3f} and {m1['RANSAC-TOF']:.3f} m/s, and the phase gradient "
        f"{m1['Phase-f0']:.2f} m/s, which indicates phase-unwrapping failure. Viscous attenuation removes the "
        "high-frequency content of the transient as it travels, so the waveform reaching depth is dominated "
        "by lower frequencies, whose speed is close to c₀. This pattern held at all frequencies (Fig. 3), and "
        "the dispersion became negligible at 4 m/s. Measured against the 50 Hz phase velocity, all TOF-type "
        "and weak-form estimates are therefore biased low in strongly dispersive media. This bias explains the "
        "lower coverage of the weak-form interval in these conditions (Fig. 4b), since that interval is "
        "centred on what the estimator measures.")
    ms.figure(os.path.join(FIG, "fig5_dispersion.png"),
              "Median estimate relative to c₀ versus excitation frequency in the Kelvin–Voigt medium (η = 2 Pa·s, "
              "20 dB), with the theoretical phase (solid grey) and group (dashed grey) velocities. Values beyond "
              "the axis are printed (phase-gradient failures).", width_cm=16)
    # 3.3 viscosity
    ms.heading("3.3. Viscosity", 2)
    vi = {lv: {e: g(*k, 20, e) for e in EST} for lv, k in
          (("0", B0), ("0.5", ("viscosity", "0.5")), ("1", ("viscosity", "1")), ("2", ("freq_kv", "50 Hz")),
           ("4", ("viscosity", "4")))}
    vf = {lv: g(*k, s, "Phase-f0", "fail") for lv, k in (("2", ("freq_kv", "50 Hz")), ("4", ("viscosity", "4")))
          for s in (10,)}
    ms.para(
        f"With increasing viscosity, the RMSE of all estimators increased (Fig. 2b) with respect to the "
        f"phase-velocity reference. At η = 4 Pa·s and 20 dB it was {vi['4']['XCorr-TOF']:.1f} % for "
        f"cross-correlation TOF and {vi['4']['W1-CUE']:.1f} % for weak-form GMM, mostly as the bias described "
        f"above. The phase gradient broke down from η = 1 Pa·s onwards (RMSE {vi['1']['Phase-f0']:.0f} % at "
        f"20 dB). At 10 dB its failure rate was {vf['2']:.0f} % at η = 2 and {vf['4']:.0f} % at η = 4 Pa·s. "
        "The 50 Hz component is strongly attenuated at depth for slow waves, and its phase can no longer be "
        "unwrapped reliably.")
    # 3.4 frame rate
    ms.heading("3.4. Frame rate", 2)
    frr = {e: [g("frame_rate", lv, 20, e) for lv in ("1.5 kHz", "3 kHz", "12 kHz")] + [g(*B0, 20, e)] for e in EST}
    ms.para(
        "Frame rates between 1.5 and 12 kHz changed accuracy very little (Fig. 2c). At 20 dB, the RMSE ranged "
        + ", ".join(f"{min(v):.1f}–{max(v):.1f} % for {NAME[e]}" for e, v in frr.items() if e in
                    ("XCorr-TOF", "W1-CUE", "RANSAC-TOF")) +
        ". Interval coverage was also unaffected (Fig. 4c). At the noise level and pulse length considered, "
        "the 50 Hz pulse is oversampled even at 1.5 kHz, and parabolic sub-sample interpolation recovers "
        "the arrival times.")
    # 3.5 ROI
    ms.heading("3.5. ROI length", 2)
    rl = {lv: {e: g("roi_length", lv, 20, e) for e in EST} for lv in ("10 mm", "20 mm", "30 mm")}
    rl["40 mm"] = {e: g(*B0, 20, e) for e in EST}
    wf10 = g("roi_length", "10 mm", 10, "W1-CUE", "fail")
    ms.para(
        "ROI length had the largest effect of all factors (Fig. 2d). Shortening the ROI from 40 to 10 mm "
        f"increased the 20-dB RMSE of cross-correlation TOF from {rl['40 mm']['XCorr-TOF']:.1f} to "
        f"{rl['10 mm']['XCorr-TOF']:.1f} % and that of weak-form GMM from {rl['40 mm']['W1-CUE']:.1f} to "
        f"{rl['10 mm']['W1-CUE']:.1f} %. For RANSAC TOF it rose from {rl['40 mm']['RANSAC-TOF']:.1f} to "
        f"{rl['10 mm']['RANSAC-TOF']:.1f} %. The weak-form estimator was the most affected by short ROIs, "
        f"with {wf10:.0f} % failures at 10 dB for the 10-mm ROI. This is because its frozen test-function bank (depth "
        "half-widths up to 12 mm) leaves only a few moments in a 10-mm window. Coverage of the weak-form "
        "interval nevertheless remained near 90 % (Fig. 4d).")
    # 3.6 noise correlation
    ms.heading("3.6. Noise correlation", 2)
    nt = {lv: g("noise_corr_t", lv, 20, "XCorr-TOF", "cover") for lv in ("0", "1", "2", "8")}
    nz = {lv: g("noise_corr_z", lv, 20, "XCorr-TOF", "cover") for lv in ("0", "1", "4")}
    wcov = [g(fa, lv, 20, "W1-CUE", "cover") for fa, lv in
            [("noise_corr_t", x) for x in ("0", "1", "2", "8")] + [("noise_corr_z", x) for x in ("0", "1", "4")] + [B0]]
    ms.para(
        f"Noise correlation affected accuracy moderately (Fig. 2e,f) but coverage strongly (Fig. 4e,f). With "
        f"white noise in time and the baseline depth correlation, the cross-correlation interval covered "
        f"{nt['0']:.0f} %, close to nominal. Its coverage fell to {nt['2']:.0f} % at σt = 0.33 ms and "
        f"{nt['8']:.0f} % at σt = 1.33 ms. With white noise in depth (σz = 0) it covered {nz['0']:.0f} %, "
        f"which fell to {nz['4']:.0f} % at σz = 2 mm. The other least-squares intervals behaved similarly. They "
        "assume independent residuals around the fitted line, and correlated noise makes neighbouring "
        "arrival-time errors correlated, so the slope standard error is underestimated. The weak-form interval, "
        "which propagates an estimated noise covariance, covered "
        f"{min(wcov):.0f}–{max(wcov):.0f} % over all noise-correlation conditions.")
    ms.figure(os.path.join(FIG, "fig4_coverage_20dB.png"),
              "Coverage of nominal 95 % intervals at 20 dB (grey line, 95 %). Radon-sum TOF provides no "
              "interval. Under correlated noise all least-squares intervals under-cover.", width_cm=16)
    # 3.7 10 dB
    ms.heading("3.7. Low signal-to-noise ratio", 2)
    best10 = defaultdict(int)
    for cid in CONDS:
        best10[min(EST, key=lambda e: S[f"{cid}|10|all|{e}"]["rmse"])] += 1
    best20 = defaultdict(int)
    for cid in CONDS:
        best20[min(EST, key=lambda e: S[f"{cid}|20|all|{e}"]["rmse"])] += 1
    ms.para(
        "At 10 dB (Fig. 5) the ranking was largely preserved. Cross-correlation TOF had the lowest RMSE in "
        f"{best10['XCorr-TOF']} of {N_COND} conditions (at 20 dB: {best20['XCorr-TOF']} of {N_COND}). "
        + "; ".join(f"{NAME[e]} in {n}" for e, n in sorted(best10.items(), key=lambda x: -x[1]) if e != "XCorr-TOF")
        + " at 10 dB. Peak TOF was unreliable at 10 dB in all conditions, and the phase gradient failed "
        f"frequently whenever viscosity was present. Full results are given in Tables {td + 1} and {td + 2}.")
    ms.figure(os.path.join(FIG, "fig3_rmse_10dB.png"),
              "Relative RMSE at 10 dB as a function of each factor (axis clipped at 60 %; clipped values "
              "printed).", width_cm=16)
    # 3.8 cost
    ms.heading("3.8. Computational cost", 2)
    ms.para(
        "Median runtimes per map were measured at baseline on one workstation (single thread, 20 maps "
        "processed in parallel). For the four TOF estimators they were "
        + " and ".join(", ".join(f"{S[f'{CID[B0]}|20|all|{e}']['ms']:.0f} ms for {NAME[e]}" for e in grp)
                      for grp in (EST[:3], EST[3:4]))
        + f". The phase gradient took {S[f'{CID[B0]}|20|all|Phase-f0']['ms']:.0f} ms and weak-form GMM "
        f"{S[f'{CID[B0]}|20|all|W1-CUE']['ms']:.0f} ms. Cross-correlation TOF thus combines the highest accuracy with millisecond-scale cost. The "
        "weak-form estimator is about two orders of magnitude slower but still runs in seconds per acquisition.")
    # ------------------------------------------------------------ discussion
    ms.heading("4. Discussion", 1)
    ms.para(
        "This benchmark has three main findings. First, among estimators that return only a speed, "
        "cross-correlation TOF was the most accurate and the most robust across frequency, viscosity, frame "
        f"rate, ROI length and noise correlation. It failed only with a 10-mm ROI at 10 dB ({XF_MAX:.0f} % of maps) "
        "and was inexpensive. Its advantage over "
        "feature-based TOF (peak, RANSAC) comes from using the whole waveform at each depth. Its advantage "
        "over trajectory summation and the phase gradient comes from estimating a delay at every depth "
        "separately, which makes it insensitive to amplitude decay and to phase wrapping. This agrees with "
        f"evidence from shear-wave imaging that correlation-based delays are more robust than feature-based "
        f"ones {c(7, 32, 33)}.")
    ms.para(
        "Second, the conventional least-squares intervals reported with TOF and phase estimators were "
        f"mis-calibrated whenever the displacement noise was correlated in time or depth. Such correlation is "
        f"expected for displacements obtained by speckle tracking {c(30)}. In elastic media with correlated noise their "
        f"coverage ranged from {LSR}: an interval labelled 95 % excluded the true speed in up to "
        f"{100 - min(LSCOV):.0f} % of acquisitions. Such intervals "
        "should not be used to judge the reliability of an individual acquisition. The weak-form GMM "
        "estimator was the only one whose interval stayed near nominal under correlated noise in elastic "
        "media. This supports the conclusion of the companion study that its value lies in calibrated "
        "uncertainty rather than in point accuracy. A natural next step is to combine cross-correlation "
        "delays with a generalised least-squares fit that uses the estimated noise covariance. Such a fit "
        "could combine the accuracy of cross-correlation TOF with a calibrated interval.")
    ms.para(
        "Third, in viscoelastic media the ‘shear-wave speed’ is estimator-dependent. TOF-type and weak-form "
        "estimates of a dispersed transient stayed close to the low-frequency speed c₀ rather than to the "
        "phase or group velocity at the excitation frequency. The phase gradient measures the phase velocity "
        "in principle but failed for slow, attenuated waves. Differences between systems and estimators "
        f"in viscous tissue {c(41, 7)} can therefore arise from the estimator definition alone, and validation "
        "studies should state which speed is taken as the reference.")
    r20 = [g("roi_length", "20 mm", 20, e) / g(*B0, 20, e) for e in EST]
    ms.para(
        f"The factor analysis also gives practical guidance (Table {td + 3}). The ROI should be as long as the "
        f"anatomy allows, since shortening it from 40 to 20 mm multiplied the 20-dB RMSE of every estimator by "
        f"{min(r20):.1f}–{max(r20):.1f}. A higher excitation frequency mainly benefits feature-based TOF. Frame rates above "
        "about 1.5 kHz buy little accuracy for a 50 Hz pulse at these noise levels. Higher rates nevertheless "
        "remain useful for displacement tracking itself, which was not simulated here.")
    ms.para(
        "The study has limitations. The maps are one-dimensional: diffraction, the near field of the piston "
        "source and beam misalignment were not modelled. Noise was added to the displacement rather than "
        "generated by simulated speckle tracking. The weak-form estimator used settings frozen for the "
        "50 Hz, 40-mm baseline and was not adapted to other frequencies or ROI lengths. This disadvantages "
        f"it at 25 Hz and with short ROIs. Pulse-spreading-aware TOF {c(10)}, maximum-likelihood fitting "
        f"{c(11)} and Fourier-domain shift matching {c(32)} were not included. ",
        ("Results on calibrated phantoms and FT100 exports are needed to confirm the rankings [to be "
         "completed].", P))
    ms.heading("5. Conclusions", 1)
    ms.para(
        "Across 24 simulated acquisition conditions, cross-correlation time of flight was the most accurate "
        "and most robust point estimator of shear-wave speed for transient elastography. ROI length was the "
        "most influential acquisition factor, and frame rate the least. The phase gradient was unreliable in "
        "viscoelastic media. In those media all estimators returned speeds close to the low-frequency speed "
        "rather than the phase velocity at the excitation frequency. The standard least-squares confidence "
        "intervals of TOF and phase estimators under-covered whenever noise was correlated. Only the "
        "weak-form GMM interval remained close to nominal in elastic media, which makes interval calibration, "
        "rather than accuracy, the main open problem for single-acquisition quality control.")
    C.elsevier_declarations(ms, [
        "The simulation and analysis code (bench.py, analyse.py), the raw per-map results "
        f"({N_MAPS:,} maps × 6 estimators) and the condition definitions are available at ",
        ("[repository and DOI — to be completed]", P), ". Every map can be regenerated from its seed."])
    # ------------------------------------------------------------ appendix tables
    ms.heading("Appendix A. Full results", 1)
    order = [B0] + [(cd["factor"], cd["level"]) for cid, cd in sorted(CONDS.items()) if cd["factor"] != "baseline"]
    lab = {"baseline": "Baseline", "freq_elastic": "f, elastic", "freq_kv": "f, KV η = 2", "viscosity": "η (Pa·s)",
           "frame_rate": "Frame rate", "roi_length": "ROI length", "noise_corr_t": "σt (samples)",
           "noise_corr_z": "σz (samples)"}
    for s, tag in ((20, "A.1"), (10, "A.2")):
        rows = []
        for fac, lev in order:
            cid = CID[(fac, lev)]
            rq = paired_ratio(cid, s)
            rows.append([f"{lab[fac]}: {lev}" if fac != "baseline" else "Baseline"] +
                        [f"{S[f'{cid}|{s}|all|{e}']['rmse']:.1f}" + ("*" if S[f'{cid}|{s}|all|{e}']['fail'] >= 5 else "")
                         for e in EST] + [f"{rq[0]:.2f} ({rq[1]:.2f}–{rq[2]:.2f})"])
        ms.table(["Condition"] + [NAME[e] for e in EST] + ["Ratio WF/XC"], rows,
                 f"Relative RMSE (%) at {s} dB for all conditions (150 maps each). * failure rate ≥ 5 %. Last "
                 "column: paired RMSE ratio weak-form GMM / cross-correlation TOF (95 % bootstrap CI). σ in "
                 "6-kHz samples (1 sample = 0.167 ms in time, 0.5 mm in depth).",
                 col_widths_cm=[3.4, 1.3, 1.5, 1.5, 1.4, 1.5, 1.6, 2.6], font_pt=8, left_cols=(0,))
    ms.table(["Situation", "Recommendation", "Evidence"], [
        ["Point estimate, any setting", "Cross-correlation TOF", f"Lowest RMSE in most conditions; failures only with a 10-mm ROI at 10 dB"],
        ["Per-acquisition interval / quality control", "Do not use least-squares TOF or phase intervals; use a "
         "covariance-aware interval (e.g. weak-form GMM) or repeated acquisitions", f"Coverage {LSR} under correlated noise"],
        ["Viscoelastic tissue", "Avoid single-frequency phase gradient; state the reference speed",
         "Phase-unwrapping failures; estimates track c₀"],
        ["Acquisition design", "Maximise ROI length; frame rate ≥ 1.5 kHz suffices for a 50 Hz pulse",
         "Fig. 2d, 2c"],
        ["Feature-based TOF (peak, RANSAC)", "Prefer higher excitation frequency; avoid at low SNR", f"Fig. 2a; Table {td + 2}"],
    ], "Practical recommendations derived from the benchmark (simulation evidence only).",
        col_widths_cm=[4.0, 7.0, 5.0], left_cols=(0, 1, 2), font_pt=8.5)
    return ms


if __name__ == "__main__":
    C.build_numbered(body, REFS, OUT)
    C.to_pdf(OUT)
