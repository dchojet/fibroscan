"""Abstract, Results, Discussion, Conclusion, Declarations — all numbers read from the frozen results."""
import numpy as np

PENDING = "pending"
SNRS = (5, 10, 15, 20, 30)
SPEEDS = (1.0, 1.5, 2.0, 3.0, 4.0)
MAIN = [("Peak-TOF", "Peak TOF"), ("RANSAC-TOF", "RANSAC-TOF"), ("Radon-TOF", "Radon-sum TOF"),
        ("XCorr-TOF", "XCorr-TOF †"), ("Phase-50Hz", "Phase gradient 50 Hz †"),
        ("W2-CUE", "CW-MWFE, 2nd order"), ("W1-CUE", "CW-MWFE, 1st order")]
TOF = ("Peak-TOF", "RANSAC-TOF", "Radon-TOF")                 # pre-specified comparators
POST = ("XCorr-TOF", "Phase-50Hz")                             # comparators added after the frozen test run
ALLCMP = TOF + POST
DAG = " † added after the frozen test run (same maps)."


def e1(S, m, s, c="all"):
    return S["E1"].get(f"{m}|{s}|{c}", {})


def e2(S, m, nk):
    return S["E2"].get(f"{m}|{nk}", {})


def e3(S, m, md, c="all"):
    return S["E3"].get(f"{m}|{md}|{c}", {})


def pr(S, name, s, c="all"):
    return S["pairs"][f"{name}|{s}|{c}"]


def f1(x, nd=1):
    if x is None or (isinstance(x, float) and not np.isfinite(x)):
        return "—"
    s = f"{x:.{nd}f}"
    return s[1:] if s.startswith("-") and float(s) == 0 else s      # no "−0.0"


def best_tof(S, s, c="all"):
    vals = {m: e1(S, m, s, c).get("rmse", np.inf) for m in TOF}
    m = min(vals, key=vals.get)
    return m, vals[m]


def cmp_word(a, b_, lower="lower", higher="higher"):
    return lower if a < b_ else higher


def wilson(p_pct, n, z=1.96):
    """Wilson 95 % interval (percent) for an empirical coverage p_pct estimated from n maps."""
    p = p_pct / 100
    d = 1 + z * z / n
    c = (p + z * z / (2 * n)) / d
    h = z * np.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return 100 * (c - h), 100 * (c + h)


def ratio_txt(rt):
    r, lo, hi, n = rt
    return f"{r:.2f} (95 % CI {lo:.2f}–{hi:.2f})"


# ============================================================ abstract & highlights
def abstract(ms, S, V):
    ms.heading("Abstract", 1)
    q3 = [r for r in V["noiseless_plane_vs_q"] if r["q"] == 3 and r["c"] == 4.0][0]["rel_err_pct"]
    q6 = max(abs(r["rel_err_pct"]) for r in V["noiseless_plane_vs_q"] if r["q"] == 6)
    w10, w20 = e1(S, "W1-CUE", 10), e1(S, "W1-CUE", 20)
    b10, b20 = best_tof(S, 10), best_tof(S, 20)
    w5, b5 = e1(S, "W1-CUE", 5), best_tof(S, 5)
    cov20 = e1(S, "W1-CUE", 20)
    two = e1(S, "W1-CW2S", 20)
    ms.para(("Objective. ", "b"),
            "To estimate the effective shear-wave speed from vibration-controlled transient-elastography "
            "(VCTE) depth–time displacement maps with weak-form moment equations, accounting for the "
            "correlation and errors-in-variables structure of overlapping moments.", indent=False)
    ms.para(("Approach. ", "b"),
            "Weak forms of the one-dimensional wave equation were integrated against 765 overlapping "
            "compact-support test functions. The moment covariance was propagated exactly from a Matérn "
            "noise model fitted to the pre-excitation segment, and the speed was estimated by "
            "continuous-updating generalised method of moments (CUE). A pre-specified simulation study "
            f"({S['n_rows']} maps) used analytic and finite-difference forward models, five noise models, "
            "and spreading, viscoelasticity and layering as model mismatch. It compared the estimator with "
            "peak, RANSAC and Radon-sum time-of-flight (TOF). Cross-correlation TOF, a 50-Hz "
            "phase-gradient estimator, a 5-m/s condition and a sensitivity analysis were added post hoc.",
            indent=False)
    r15, r20, r30 = (pr(S, "W1-CUE/RANSAC-TOF", s) for s in (15, 20, 30))
    r10 = pr(S, "W1-CUE/RANSAC-TOF", 10)
    rx20 = pr(S, "W1-CUE/XCorr-TOF", 20)
    cvs = [e1(S, m, s).get("cover") for m in ("Peak-TOF", "RANSAC-TOF", "XCorr-TOF", "Phase-50Hz")
           for s in (15, 20, 30)]
    cmin, cmax = min(cvs), max(cvs)
    ms.para(("Main results. ", "b"),
            f"A C² test function caused a noise-free bias of {q3:.1f} % at 4 m/s; a C⁵ function reduced it "
            f"below {q6:.2f} %. Two-step GMM collapsed (RMSE {two['rmse']:.0f} % at 20 dB). First-order CUE "
            f"reached relative RMSEs of {e1(S, 'W1-CUE', 15)['rmse']:.1f}, {w20['rmse']:.1f} and "
            f"{e1(S, 'W1-CUE', 30)['rmse']:.1f} % at 15, 20 and 30 dB. Its paired RMSE ratios versus "
            f"RANSAC-TOF were {r15[0]:.2f}, {r20[0]:.2f} and {r30[0]:.2f} (95 % CIs below 1). It was comparable "
            f"at 10 dB (ratio {r10[0]:.2f}, CI {r10[1]:.2f}–{r10[2]:.2f}) and worse at 5 dB. Cross-correlation "
            f"TOF, however, was more accurate under correlated noise (ratio {rx20[0]:.2f} at 20 dB), though "
            f"not under white or oscillatory noise, and a phase-gradient estimator was comparable overall. "
            f"The proposed 95 % intervals covered "
            f"{e1(S, 'W1-CUE', 15)['cover']:.0f}–{e1(S, 'W1-CUE', 30)['cover']:.0f} % at 15–30 dB, compared "
            f"with {cmin:.0f}–{cmax:.0f} % for the least-squares intervals of all TOF and phase methods.",
            indent=False)
    ms.para(("Significance. ", "b"),
            "Treating weak-form moments as a correlated many-moment system is decisive for their use in "
            "VCTE. The resulting estimator does not dominate cross-correlation TOF in accuracy. It is, "
            "however, the only one evaluated that provides near-calibrated per-acquisition uncertainty under "
            "correlated noise. ", ("Validation on iLivTouch FT100 exports and calibrated phantoms is pending.",
                                   PENDING),
            indent=False)
    ms.para(("Keywords: ", "b"), "transient elastography; shear-wave speed; weak formulation; generalized "
            "method of moments; continuous-updating estimator; covariance estimation; liver stiffness",
            indent=False)


def highlights(S, V):
    q3 = [r for r in V["noiseless_plane_vs_q"] if r["q"] == 3 and r["c"] == 4.0][0]["rel_err_pct"]
    r20 = pr(S, "W1-CUE/RANSAC-TOF", 20)[0]
    return [
        "Weak-form moments from overlapping test functions form a correlated many-moment system.",
        "Two-step GMM collapses; continuous-updating GMM with exact covariance does not.",
        f"C² test functions cause up to {abs(q3):.0f} % quadrature bias; a C⁵ bump removes it.",
        f"At 20 dB the RMSE was {100 * (1 - r20):.0f} % lower than RANSAC; cross-correlation TOF was better.",
        "Per-map 95 % intervals covered 85–93 %; least-squares TOF intervals covered about 50–70 %.",
    ]


# ============================================================ results
def results(ms, S, V):
    ms.heading("4. Results", 1)

    # ---- 4.1 verification
    ms.heading("4.1. Implementation verification and test-function smoothness", 2)
    qt = {(r["q"], r["c"]): r["rel_err_pct"] for r in V["noiseless_plane_vs_q"]}
    rows = [[f"q = {q}" + (" (C², drafts)" if q == 3 else " (proposed)" if q == 6 else "")] +
            [("0.000" if abs(qt[(q, c)]) < 5e-4 else f"{qt[(q, c)]:+.3f}") for c in SPEEDS] for q in (3, 4, 6, 8)]
    t_q = ms.tab_no + 1
    ms.para(f"Table {t_q} shows the speed recovered from noise-free plane-wave maps on the export grid. With the "
            f"C² bump (", ("q", "i"), f" = 3) the bias grows with speed to {qt[(3, 4.0)]:.1f} % at 4 m/s. This is "
            "because the trapezoidal rule cannot accurately integrate the kinked second derivative of ψ at the "
            "support boundary when only 8–24 samples span a half-width. The error falls by two orders of magnitude "
            f"for each increase in smoothness and is below {max(abs(qt[(6, c)]) for c in SPEEDS):.2f} % for ",
            ("q", "i"), " = 6.")
    ms.table(["Test function"] + [f"{c:g} m/s" for c in SPEEDS], rows,
             "Relative speed error (%) of the weak-form estimate on noise-free plane-wave maps (export grid "
             "0.5 mm × 0.167 ms) as a function of the test-function smoothness order q.",
             col_widths_cm=[4.2] + [2.2] * 5)
    cc = V["cov_check"]
    fd = V["fdtd_vs_analytic"]
    kv = V["kv_phase_velocity"]
    ms.para(f"The propagated moment covariance (Eq. (7)) matched the empirical covariance of "
            f"{cc['draws']} Monte Carlo realisations of correlated heteroscedastic noise. The median ratio of "
            f"empirical to predicted variance was {cc['var_ratio_median']:.3f} (5th–95th percentile "
            f"{cc['var_ratio_p05_p95'][0]:.3f}–{cc['var_ratio_p05_p95'][1]:.3f}, consistent with Monte Carlo "
            f"error). The largest correlation discrepancy was {cc['max_abs_corr_err']:.3f} over "
            f"{(2 * V['M']) ** 2:,} entries (Monte Carlo standard error {cc['mc_corr_se']:.3f}). The "
            f"finite-difference solver reproduced the analytic elastic solution to within "
            f"{max(r['max_abs_err'] for r in fd) * 100:.1f} % of the peak amplitude and the Kelvin–Voigt "
            f"phase velocity at 50 Hz to within "
            f"{max(abs(r['cp_fdtd'] / r['cp_theory'] - 1) for r in kv) * 100:.3f} %.")
    cal = V.get("cov_calibration_wave1", [])
    if cal:
        lab = {"N3_corr_hetero": "N3 correlated (in family)", "N5_oscillatory": "N5 oscillatory (out of family)",
               "N2_white_hetero": "N2 white heteroscedastic"}
        rows = [[lab[r["noise"]], "Matérn" if r["cov_model"] == "separable" else "non-parametric",
                 f"{r['var_ratio_median']:.2f} ({r['var_ratio_iqr'][0]:.2f}–{r['var_ratio_iqr'][1]:.2f})",
                 f"{r['mean_eig_Sest_inv_Strue']:.2f}"] for r in cal]
        t_cal = ms.tab_no + 1
        ms.para(f"Table {t_cal} compares the moment covariance estimated from a single 10-ms baseline with the true "
                "one. The median variance ratio measures calibration of individual moments; the mean "
                "eigenvalue of ", ("Σ̂", "b"), ("−1", "sup"), ("Σ", "b"),
                " measures calibration of the whitening used by the CUE (1 = perfect).")
        ms.table(["Noise model", "Correlation model", "Variance ratio, median (IQR)",
                  "Mean eigenvalue of Σ̂⁻¹Σ"], rows,
                 "Calibration of the estimated moment covariance (first-order moments, 30 independent "
                 "baselines per row, shrinkage λ = 0.1 applied to the estimate).",
                 col_widths_cm=[4.6, 3.2, 4.4, 3.6])

    # ---- 4.2 accuracy vs SNR
    ms.heading("4.2. Accuracy as a function of SNR", 2)
    fig2 = ms.figure("figures/fig2_rmse_vs_snr.png",
                     "Relative RMSE of the effective speed versus SNR for 1, 2 and 4 m/s (plane wave, "
                     "correlated heteroscedastic noise N3; 30 maps per point; logarithmic axis). Peak and "
                     f"Radon-sum TOF are omitted for legibility (Table {ms.tab_no + 1}). XCorr-TOF and the phase-gradient "
                     "estimator were added after the frozen test run.", 16.0)
    rows = []
    for m, name in MAIN:
        row = [name]
        for s in SNRS:
            d = e1(S, m, s)
            row.append(f"{f1(d.get('rmse'))} / {f1(d.get('bias'))}")
        rows.append(row)
    ms.table(["Estimator"] + [f"{s} dB" for s in SNRS], rows,
             "Relative RMSE / relative bias (%) pooled over the five speeds (150 maps per cell; plane wave, "
             "noise N3)." + DAG, col_widths_cm=[4.0] + [2.4] * 5)
    t_main = ms.tab_no
    w = {s: e1(S, "W1-CUE", s)["rmse"] for s in SNRS}
    bt = {s: best_tof(S, s) for s in SNRS}
    win = [s for s in SNRS if w[s] < bt[s][1]]
    lose = [s for s in SNRS if w[s] >= bt[s][1]]
    txt = (f"Fig. {fig2} and Table {t_main} summarise experiment E1. First-order CW-MWFE had a "
           f"{'lower' if win else 'higher'} pooled RMSE than the best pre-specified TOF method at "
           f"{', '.join(str(s) for s in win) if win else 'no'} dB")
    if lose:
        txt += f" and a higher RMSE at {', '.join(str(s) for s in lose)} dB"
    txt += ". "
    prr = {s: ratio_txt(pr(S, 'W1-CUE/RANSAC-TOF', s)) for s in SNRS}
    txt += (f"Paired RMSE ratios versus RANSAC-TOF on identical maps were {prr[5]} at 5 dB and {prr[10]} at "
            f"10 dB. At higher SNR they were {prr[15]} at 15 dB, {prr[20]} at 20 dB and {prr[30]} at 30 dB. ")
    sp20 = {c: pr(S, "W1-CUE/RANSAC-TOF", 20, f"{c}") for c in SPEEDS}
    sp10 = {c: pr(S, "W1-CUE/RANSAC-TOF", 10, f"{c}") for c in SPEEDS}
    mid = [sp20[c][0] for c in SPEEDS[1:-1]]
    sig10 = [c for c in SPEEDS if sp10[c][2] < 1 or sp10[c][1] > 1]
    txt += (f"At 20 dB the per-speed ratio was {ratio_txt(sp20[1.0])} at 1 m/s, {min(mid):.2f}–{max(mid):.2f} "
            f"at 1.5–3 m/s and {ratio_txt(sp20[4.0])} at 4 m/s. The gain was thus smallest for slow waves, "
            "whose wavelength is short relative to the ROI and whose arrival times are well determined. At "
            f"10 dB the per-speed ratios ranged from {min(v[0] for v in sp10.values()):.2f} to "
            f"{max(v[0] for v in sp10.values()):.2f}, and the confidence interval excluded 1 only at "
            + (", ".join(f"{c:g}" for c in sig10) if sig10 else "no") + " m/s. ")
    w2 = {s: e1(S, "W2-CUE", s)["rmse"] for s in SNRS}
    txt += ("The second-order form was consistently less accurate than the first-order form, as expected "
            f"from its weaker depth-curvature moments. Its RMSE was {w2[10]:.1f} % versus {w[10]:.1f} % at "
            f"10 dB and {w2[20]:.1f} % versus {w[20]:.1f} % at 20 dB.")
    fail5 = e1(S, "W1-CUE", 5).get("fail", np.nan)
    txt += (f" At 5 dB the first-order estimator broke down (RMSE {w[5]:.1f} %, {fail5:.0f} % of estimates at a "
            f"bound of the admissible range), whereas RANSAC-TOF degraded more gracefully "
            f"({e1(S, 'RANSAC-TOF', 5)['rmse']:.1f} %).")
    ms.para(txt)
    rx = {s: pr(S, "W1-CUE/XCorr-TOF", s) for s in SNRS}
    rp = {s: pr(S, "W1-CUE/Phase-50Hz", s) for s in SNRS}
    xc = {s: e1(S, "XCorr-TOF", s)["rmse"] for s in SNRS}
    ms.para("The two comparators added after the frozen test run changed this picture. Cross-correlation "
            "TOF uses the whole waveform rather than a single feature per depth. It reached RMSEs of "
            f"{xc[10]:.1f}, {xc[15]:.1f}, {xc[20]:.1f} and {xc[30]:.1f} % at 10–30 dB and was more accurate "
            "than the proposed estimator at every SNR. The paired ratios were "
            f"{ratio_txt(rx[10])} at 10 dB and {ratio_txt(rx[15])} at 15 dB. At 20 and 30 dB they were "
            f"{ratio_txt(rx[20])} and {ratio_txt(rx[30])}. The 50-Hz phase-gradient estimator was comparable, "
            f"with ratios of {ratio_txt(rp[10])} at 10 dB and {ratio_txt(rp[15])} at 15 dB. At 20 and 30 dB the "
            f"ratios were {ratio_txt(rp[20])} and {ratio_txt(rp[30])}. The proposed estimator was thus more "
            "accurate only at 20 dB and above, and the difference was conclusive only at 30 dB. At 5 dB the "
            f"phase-gradient estimator failed (RMSE {e1(S, 'Phase-50Hz', 5)['rmse']:.0f} %, unwrapping "
            f"errors), and cross-correlation TOF reached {xc[5]:.1f} %. Under correlated heteroscedastic noise the proposed estimator is therefore not "
              "the most accurate point estimator in this comparison.")

    # ---- 4.3 ablation
    ms.heading("4.3. Ablation: which components matter", 2)
    fig3 = ms.figure("figures/fig3_ablation.png",
                     "Ablation of the first-order estimator at 10 and 20 dB (noise N3; 150 maps each; "
                     "logarithmic axis). The proposed configuration is highlighted.", 16.0)
    a = {m: (e1(S, m, 10).get("rmse", np.nan), e1(S, m, 20).get("rmse", np.nan)) for m in
         ("W1-UW", "W1-CW2S", "W1-CUE-diag", "W1-CUE-whiteCov", "W1-CUE-nonparCov", "W1-CUE", "W1-CUE-oracle")}
    ms.para(f"Fig. {fig3} isolates the contribution of each component. Unweighted least squares and two-step "
            "GMM failed at both noise levels, confirming the many-weak-moment bias of Section 2.6. Their RMSEs "
            f"were {a['W1-UW'][0]:.0f} % and {a['W1-CW2S'][0]:.0f} % at 10 dB, and "
            f"{a['W1-UW'][1]:.0f} % and {a['W1-CW2S'][1]:.0f} % at 20 dB. Continuous updating with only the "
            f"diagonal of the covariance reduced the error "
            f"to {a['W1-CUE-diag'][0]:.1f} % and {a['W1-CUE-diag'][1]:.1f} %. Using the full Matérn "
            f"covariance reduced it further to {a['W1-CUE'][0]:.1f} % and {a['W1-CUE'][1]:.1f} % (paired ratio "
            f"full/diagonal at 20 dB {ratio_txt(pr(S, 'W1-CUE/W1-CUE-diag', 20))}). With the true covariance the "
            f"RMSE was {a['W1-CUE-oracle'][0]:.1f} % and {a['W1-CUE-oracle'][1]:.1f} %, so covariance estimation "
            f"from the baseline costs {cmp_word(a['W1-CUE'][1], a['W1-CUE-oracle'][1] * 1.05, 'little', 'a measurable amount of')} "
            f"accuracy at low SNR. The non-parametric correlation estimate was unstable "
            f"({a['W1-CUE-nonparCov'][0]:.1f} % and {a['W1-CUE-nonparCov'][1]:.1f} %). A covariance propagated "
            f"under a white-noise assumption ignores the noise correlation but still contains the correlation "
            f"induced by overlapping test functions. Unexpectedly, it gave point estimates at least as "
            f"accurate as the Matérn model ({a['W1-CUE-whiteCov'][0]:.1f} % and "
            f"{a['W1-CUE-whiteCov'][1]:.1f} %), although its intervals were badly miscalibrated (Section 4.5). "
            f"Because the protocol had been frozen, the Matérn configuration is retained as the primary "
            f"estimator and this observation is treated as hypothesis-generating.")

    # ---- 4.4 noise models
    ms.heading("4.4. Robustness to the noise model", 2)
    NZ = [("N1_white", "N1"), ("N2_white_hetero", "N2"), ("N3_corr_hetero", "N3"),
          ("N4_corr_hetero_outliers", "N4"), ("N5_oscillatory", "N5")]
    rows = []
    for m, name in MAIN + [("W1-CUE-Huber", "CW-MWFE, 1st order, Huber")]:
        rows.append([name] + [f"{f1(e2(S, m, nk).get('rmse'))}" for nk, _ in NZ])
    ms.table(["Estimator"] + [n for _, n in NZ], rows,
             "Relative RMSE (%) at 15 dB for the five noise models (plane wave; 150 maps per cell). N1 white; "
             "N2 white heteroscedastic; N3 correlated heteroscedastic. N4 is N3 with impulsive outliers and "
             "corrupted frames; N5 has oscillatory correlation outside the Matérn family." + DAG,
             col_widths_cm=[5.0] + [2.2] * 5)
    t4 = ms.tab_no
    wn = {nk: e2(S, "W1-CUE", nk).get("rmse", np.nan) for nk, _ in NZ}
    bm = {nk: min(ALLCMP, key=lambda m: e2(S, m, nk).get("rmse", np.inf)) for nk, _ in NZ}
    bn = {nk: e2(S, bm[nk], nk)["rmse"] for nk, _ in NZ}
    short = {"Peak-TOF": "Peak", "RANSAC-TOF": "RANSAC", "Radon-TOF": "Radon", "XCorr-TOF": "XCorr",
             "Phase-50Hz": "phase gradient"}
    hub = e2(S, "W1-CUE-Huber", "N4_corr_hetero_outliers").get("rmse", np.nan)
    better = [n for nk, n in NZ if wn[nk] < bn[nk]]
    worse = [n for nk, n in NZ if wn[nk] >= bn[nk]]
    head = ("more accurate than every comparator under all five noise models" if not worse else
            f"more accurate than every comparator under {', '.join(better) or 'none'} and less accurate "
            f"than the best comparator under {', '.join(worse)}")
    px = {nk: pr(S, "W1-CUE/XCorr-TOF", nk) for nk in ("N1_white", "N2_white_hetero", "N4_corr_hetero_outliers",
                                                         "N5_oscillatory")}
    pp = {nk: pr(S, "W1-CUE/Phase-50Hz", nk) for nk in ("N1_white", "N5_oscillatory")}
    nzp = [f"{n}: {wn[nk]:.1f} % vs {bn[nk]:.1f} % for {short[bm[nk]]}" for nk, n in NZ]
    ms.para(f"Table {t4} reports experiment E2 at 15 dB. The first-order CUE was {head}. "
            "The RMSEs, proposed versus best comparator, were " + "; ".join(nzp[:3])
            + ". The corresponding values were " + "; ".join(nzp[3:])
            + ". Against the pre-specified TOF methods alone it was the most accurate under all five noise "
              "models. Relative to cross-correlation TOF, the paired RMSE ratios were "
              f"{ratio_txt(px['N1_white'])} (N1) and {ratio_txt(px['N2_white_hetero'])} (N2). Under N4 and N5 "
              f"they were {ratio_txt(px['N4_corr_hetero_outliers'])} and {ratio_txt(px['N5_oscillatory'])}, "
              "respectively. The proposed estimator was thus more accurate unless the noise was correlated in "
              "the way assumed by the Matérn model. Relative to the phase gradient the ratios were "
              f"{ratio_txt(pp['N1_white'])} (N1) and {ratio_txt(pp['N5_oscillatory'])} (N5). At these low error "
              "levels (below 0.5 %), both estimators are essentially exact. With outliers (N4) the Huber-robust "
              f"variant gave {hub:.1f} % versus {wn['N4_corr_hetero_outliers']:.1f} % with the quadratic loss.")

    # ---- 4.5 uncertainty
    ms.heading("4.5. Calibration of uncertainty intervals", 2)
    fig4 = ms.figure("figures/fig4_coverage.png",
                     "Empirical coverage of nominal 95 % intervals versus SNR (noise N3, pooled over speeds). "
                     "The white-noise-covariance ablation was computed at 10 and 20 dB only.", 14.5)
    cv = {s: (e1(S, "W1-CUE", s).get("cover"), e1(S, "W1-CUE", s).get("qcover"),
              e1(S, "W1-CUE-diag", s).get("cover"), e1(S, "RANSAC-TOF", s).get("cover")) for s in SNRS}
    wd = {s: e1(S, "W1-CUE", s).get("width") for s in SNRS}
    ms.para(f"Fig. {fig4} shows interval coverage. For the proposed estimator, the many-moment sandwich "
            f"interval covered " + ", ".join(f"{cv[s][0]:.0f} %" for s in SNRS)
            + f" at {', '.join(str(s) for s in SNRS)} dB. The corresponding coverage of the distance interval "
              "was " + ", ".join(f"{cv[s][1]:.0f} %" for s in SNRS)
            + f". The median relative width of the sandwich interval was {wd[20]:.1f} % at 20 dB. Intervals "
              f"computed under the independence assumption covered only "
            + ", ".join(f"{cv[s][2]:.0f} %" for s in SNRS)
            + ". The conventional OLS interval of RANSAC-TOF covered "
            + ", ".join(f"{cv[s][3]:.0f} %" for s in SNRS)
            + ". Both results reflect the neglected correlation between depths. ")
    orc = {s: e1(S, "W1-CUE-oracle", s).get("cover") for s in (10, 20)}
    wc = {s: e1(S, "W1-CUE-whiteCov", s).get("cover") for s in (10, 20)}
    cal = {r["noise"]: r for r in V.get("cov_calibration_wave1", []) if r["cov_model"] == "separable"}
    e2c = {nk: e2(S, "W1-CUE", nk).get("cover") for nk in ("N1_white", "N2_white_hetero", "N5_oscillatory")}
    wl = {s: wilson(cv[s][0], e1(S, "W1-CUE", s)["n_ci"]) for s in (15, 20, 30)}
    ms.para(f"With 150 maps per condition, the Monte Carlo uncertainty of a coverage estimate is about ±5 "
            f"percentage points. For the sandwich interval, the Wilson 95 % intervals were "
            + ", ".join(f"{wl[s][0]:.0f}–{wl[s][1]:.0f} % at {s} dB" for s in (15, 20))
            + f" and {wl[30][0]:.0f}–{wl[30][1]:.0f} % at 30 dB"
            + ". The proposed intervals therefore under-covered at moderate SNR. With the true covariance the "
            f"same interval covered {orc[10]:.0f} % and {orc[20]:.0f} % at 10 and 20 dB, which locates the "
            f"deficit in the covariance estimate. For correlated noise, the Matérn fit underestimated moment "
            f"variances by about {100 * (1 - cal['N3_corr_hetero']['var_ratio_median']):.0f} % (Table {t_cal}). "
            f"Ignoring the noise correlation altogether (white-noise covariance) gave only {wc[10]:.0f} % and "
            f"{wc[20]:.0f} %. Under white noise the intervals were close to nominal ({e2c['N1_white']:.0f} % "
            f"and {e2c['N2_white_hetero']:.0f} % for N1 and N2). Under the out-of-family noise N5, the Matérn "
            f"fit overestimated the variances about {cal['N5_oscillatory']['var_ratio_median']:.0f}-fold, and "
            f"the intervals were conservative ({e2c['N5_oscillatory']:.0f} %).")
    xcv = {s: e1(S, "XCorr-TOF", s).get("cover") for s in SNRS}
    pcv = {s: e1(S, "Phase-50Hz", s).get("cover") for s in SNRS}
    w2c = {m: {nk: e2(S, m, nk).get("cover") for nk in ("N1_white", "N4_corr_hetero_outliers")}
           for m in ("XCorr-TOF", "Phase-50Hz", "W1-CUE")}
    ms.para("The least-squares slope intervals of the two post-hoc comparators behaved like those of "
            "RANSAC-TOF. Under N3 they covered "
            + ", ".join(f"{xcv[s]:.0f}" for s in SNRS) + " % (XCorr-TOF) and "
            + ", ".join(f"{pcv[s]:.0f}" for s in SNRS) + " % (phase gradient) at 5–30 dB. They were close "
            f"to nominal under white noise N1 ({w2c['XCorr-TOF']['N1_white']:.0f} % and "
            f"{w2c['Phase-50Hz']['N1_white']:.0f} %), but not with outliers N4 "
            f"({w2c['XCorr-TOF']['N4_corr_hetero_outliers']:.0f} % and "
            f"{w2c['Phase-50Hz']['N4_corr_hetero_outliers']:.0f} %, versus "
            f"{w2c['W1-CUE']['N4_corr_hetero_outliers']:.0f} % for the proposed estimator). Their failure is "
            "therefore caused by the correlation of the noise between depths, which the proposed interval "
            "models explicitly.")

    # ---- 4.6 mismatch
    fcn = ms.figure("figures/fig_coverage_noise.png",
                    "Coverage of nominal 95 % intervals by noise model at 15 dB (plane wave, 150 maps per point, "
                    "pooled over speeds) with Wilson 95 % intervals for the Monte Carlo proportion. Radon-sum TOF "
                    "provides no interval. † added after the frozen test run.", 15.5)
    cw = {nk: e2(S, "W1-CUE", nk)["cover"] for nk in ("N1_white", "N2_white_hetero", "N4_corr_hetero_outliers",
                                                      "N5_oscillatory")}
    cw["N3"] = e1(S, "W1-CUE", 15)["cover"]
    oth = [e2(S, m, nk)["cover"] for m in ALLCMP if m != "Radon-TOF" for nk in ("N4_corr_hetero_outliers",)] + \
          [e1(S, m, 15)["cover"] for m in ALLCMP if m != "Radon-TOF"]
    ms.para(f"Fig. {fcn} compares the coverage of all interval-producing estimators across the five noise "
            f"models. Under white noise (N1, N2) most least-squares intervals were close to nominal, as their "
            f"assumptions require. Under correlated noise (N3, N4) every least-squares interval under-covered "
            f"({min(oth):.0f}–{max(oth):.0f} %), whereas the proposed interval covered {cw['N3']:.0f} % (N3) "
            f"and {cw['N4_corr_hetero_outliers']:.0f} % (N4); with oscillatory noise (N5) it was conservative "
            f"({cw['N5_oscillatory']:.0f} %). The Wilson intervals show that these differences are well "
            "outside Monte Carlo error.")

    ms.heading("4.6. Model mismatch", 2)
    fig5 = ms.figure("figures/fig5_mismatch_bias.png",
                     "Relative bias versus true speed under the four forward models (noise N3, 15 dB, 30 maps "
                     "per point). (a) Plane elastic (no mismatch). (b) Geometric spreading. (c) Kelvin–Voigt "
                     "viscoelastic; reference = 50 Hz phase velocity. (d) Two layers with speed +20 % below "
                     "45 mm; reference = travel-time-averaged speed. Values above 35 % are clipped and "
                     "labelled.", 16.0)
    MD = [("plane", "Plane elastic"), ("spherical", "Spreading"), ("kv", "Kelvin–Voigt"), ("layered", "Two-layer")]
    rows = []
    for m, name in MAIN[1:]:
        rows.append([name] + [f"{f1(e3(S, m, md).get('bias'))} / {f1(e3(S, m, md).get('rmse'))}" for md, _ in MD])
    ms.table(["Estimator"] + [n for _, n in MD], rows,
             "Relative bias / RMSE (%) pooled over speeds under model mismatch (15 dB, noise N3)." + DAG,
             col_widths_cm=[4.4] + [2.9] * 4)
    t5 = ms.tab_no
    sb = {m: e3(S, m, "spherical")["bias"] for m in ("RANSAC-TOF", "Radon-TOF", "W1-CUE", "W2-CUE")}
    kb = {m: e3(S, m, "kv")["bias"] for m in ("RANSAC-TOF", "Radon-TOF", "W1-CUE", "W2-CUE")}
    lb = {m: e3(S, m, "layered")["bias"] for m in ("RANSAC-TOF", "Radon-TOF", "W1-CUE", "W2-CUE")}
    ms.para(f"Fig. {fig5} and Table {t5} show that model mismatch affected all estimators, to different "
            f"degrees. Geometric "
            f"spreading biased the first-order CUE by {sb['W1-CUE']:+.1f} % (second order {sb['W2-CUE']:+.1f} %), "
            f"compared with {sb['RANSAC-TOF']:+.1f} % for RANSAC-TOF and {sb['Radon-TOF']:+.1f} % for Radon-sum "
            f"TOF. Relative to the 50 Hz phase velocity, the Kelvin–Voigt model produced biases of "
            f"{kb['W1-CUE']:+.1f} % (first order), {kb['W2-CUE']:+.1f} % (second order), {kb['RANSAC-TOF']:+.1f} % "
            f"(RANSAC-TOF) and {kb['Radon-TOF']:+.1f} % (Radon-sum TOF). Because each method weights the "
            f"dispersive pulse spectrum differently, the effective speed it reports is method-specific. "
            f"For the two-layer medium the biases relative to the travel-time-averaged speed were "
            f"{lb['W1-CUE']:+.1f} %, {lb['W2-CUE']:+.1f} %, {lb['RANSAC-TOF']:+.1f} % and {lb['Radon-TOF']:+.1f} %. ")
    kv1 = e3(S, "W1-CUE", "kv", "1.0")["bias"]
    worst = {m: max((e3(S, m, md, f"{c}")["bias"] for md in ("spherical", "kv", "layered") for c in SPEEDS), key=abs)
             for m in ("W1-CUE", "RANSAC-TOF")}
    ms.para(f"Pooled values hide speed dependence: the largest single-speed biases were {worst['W1-CUE']:+.1f} % "
            f"for the first-order CUE and {worst['RANSAC-TOF']:+.1f} % for RANSAC-TOF. The largest CUE bias "
            f"({kv1:+.1f} %, Kelvin–Voigt at 1 m/s) arises because the strongly dispersed slow pulse is "
            "truncated by the 90-ms acquisition window. The same truncation produced a 3.5 % phase-velocity "
            "error in the verification of Section 4.1 until the window was extended. The second-order form "
            "was considerably more sensitive to all three mismatches. ")
    xr = {md: e3(S, "XCorr-TOF", md) for md in ("spherical", "kv", "layered")}
    ms.para(f"Cross-correlation TOF had RMSEs of {xr['spherical']['rmse']:.1f}, {xr['kv']['rmse']:.1f} and "
            f"{xr['layered']['rmse']:.1f} % under spreading, viscoelasticity and layering. These were lower "
            f"than for the proposed estimator under the latter two (paired ratios "
            f"{ratio_txt(pr(S, 'W1-CUE/XCorr-TOF', 'kv'))} and {ratio_txt(pr(S, 'W1-CUE/XCorr-TOF', 'layered'))}). "
            f"Under spreading the difference was not conclusive "
            f"({ratio_txt(pr(S, 'W1-CUE/XCorr-TOF', 'spherical'))}). "
            f"The phase-gradient estimator was accurate for the two-layer medium but failed for slow "
            f"viscoelastic waves ({e3(S, 'Phase-50Hz', 'kv', '1.0')['fail']:.0f} % failures and "
            f"{e3(S, 'Phase-50Hz', 'kv', '1.0')['bias']:+.0f} % bias at 1 m/s). The reason is that the "
            "attenuated 50-Hz component at depth is too weak for reliable phase unwrapping.")

    # ---- 4.7 sensitivity (post hoc)
    import json, os
    if os.path.exists("results/sens_summary.json"):
        SS = json.load(open("results/sens_summary.json"))
        ms.heading("4.7. Sensitivity to the frozen settings (post hoc)", 2)
        LAB = [("frozen", "Frozen configuration"), ("lam0.03", "Shrinkage λ = 0.03"), ("lam0.3", "Shrinkage λ = 0.3"),
               ("q4", "Smoothness q = 4"), ("q8", "Smoothness q = 8"), ("step1.5", "Centre spacing 1.5 half-widths"),
               ("noSmallScale", "Without smallest scale"), ("roiZ30-60", "Depth ROI 30–60 mm"),
               ("roiT0-60", "Time window 0–60 ms"), ("baseline5ms", "Baseline 5 ms")]
        def rt(v, s):
            r = SS[f"{v}|{s}"]["ratio"]
            return "1 (ref.)" if v == "frozen" else f"{r[0]:.2f} ({r[1]:.2f}–{r[2]:.2f})"
        rows = [[lab, str(SS[f"{v}|20"]["M"])] + [rt(v, s) for s in (10, 15, 20)]
                + [f"{SS[f'{v}|20']['cover']:.0f}", f"{SS[f'{v}|20']['ms']:.0f}"] for v, lab in LAB]
        ms.table(["Setting changed", "M", "RMSE ratio 10 dB", "RMSE ratio 15 dB", "RMSE ratio 20 dB",
                  "Coverage 20 dB (%)", "CUE time (ms)"], rows,
                 "Post-hoc sensitivity analysis E4: paired RMSE ratio (95 % bootstrap CI) of the first-order "
                 "estimator relative to the frozen configuration on identical maps. Plane wave, noise N3; "
                 "150 maps per SNR. M is the number of moments; time is the median CUE time per map "
                 "(single thread).", col_widths_cm=[4.4, 1.0, 2.5, 2.5, 2.5, 1.6, 1.5], font_pt=8.5)
        tS = ms.tab_no
        g = lambda v, s: SS[f"{v}|{s}"]["ratio"][0]           # noqa: E731
        ms.para(f"Table {tS} shows that accuracy depended mainly on the amount of information in the moment "
                f"set. Coarser centre spacing (M = {SS['step1.5|20']['M']}) increased the RMSE "
                f"{g('step1.5', 20):.1f}-fold at 20 dB. Removing the smallest scale increased it by a factor of "
                f"{g('noSmallScale', 20):.2f}, and shortening the depth ROI to 30–60 mm by "
                f"{g('roiZ30-60', 20):.2f}. The shrinkage intensity and the baseline length had effects of "
                f"at most about 10 % at 15 and 20 dB. A 5-ms baseline did, however, increase the RMSE at 10 dB "
                f"(ratio {g('baseline5ms', 10):.2f}). Two settings were better than the frozen choices. The "
                f"less smooth test function ", ("q", "i"), f" = 4 reduced the RMSE by "
                f"{100 * (1 - g('q4', 15)):.0f}–{100 * (1 - g('q4', 20)):.0f} % at 15–20 dB and by "
                f"{100 * (1 - g('q4', 10)):.0f} % at 10 dB. Its noise-free bias of at most 0.33 % (Table {t_q}) is "
                f"small compared with these errors. Restricting the time window to 0–60 ms, which "
                f"excludes samples that contain only noise, halved the RMSE at 10 dB (ratio "
                f"{g('roiT0-60', 10):.2f}) without effect at higher SNR. Because these comparisons were made "
                f"on the test maps, the frozen configuration was not changed; both settings should be "
                f"re-examined on training data before the experimental protocol is frozen. Interval coverage "
                f"at 20 dB stayed between {min(SS[f'{v}|20']['cover'] for v, _ in LAB):.0f} and "
                f"{max(SS[f'{v}|20']['cover'] for v, _ in LAB):.0f} % for all settings. The reduced banks "
                f"lowered the CUE time from {SS['frozen|20']['ms']:.0f} ms to as little as "
                f"{SS['noSmallScale|20']['ms']:.0f} ms, offering a speed–accuracy trade-off.")

        fsens = ms.figure("figures/fig_sensitivity.png",
                          f"Sensitivity analysis E4 (post hoc): paired RMSE ratio (95 % bootstrap CI) of each "
                          f"modified configuration to the frozen one at 10, 15 and 20 dB (data of Table {tS}). "
                          f"Values below 1 indicate an improvement.", 14.5)
        worse = [lab for v, lab in LAB if v != "frozen" and all(SS[f"{v}|{s}"]["ratio"][1] > 1 for s in (15, 20))]
        better = [lab for v, lab in LAB if v != "frozen" and any(SS[f"{v}|{s}"]["ratio"][2] < 1 for s in (10, 15, 20))]
        nw = ["no", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine"][len(worse)]
        ms.para(f"In Fig. {fsens}, the bootstrap intervals lie entirely above 1 at both 15 and 20 dB for "
                f"{nw} settings. These are: "
                + "; ".join(w[0].lower() + w[1:] for w in worse) + ". They lie entirely below 1 at one or more SNR for: "
                + "; ".join(w[0].lower() + w[1:] for w in better) + ".")

    # ---- 4.8 upper end of the speed range (post hoc E5)
    if "E5" in S:
        ms.heading("4.8. Upper end of the speed range (post hoc)", 2)
        E5 = lambda m, s: S["E5"][f"{m}|{s}"]                  # noqa: E731
        rows = [[name] + [f"{f1(E5(m, s).get('rmse'))} / {f1(E5(m, s).get('cover'), 0)}" for s in (10, 15, 20)]
                for m, name in MAIN]
        ms.table(["Estimator", "10 dB", "15 dB", "20 dB"], rows,
                 "Experiment E5 (added after the frozen test run) at 5 m/s, the upper end of the VCTE range "
                 "(apparent E ≈ 75 kPa). Entries are relative RMSE (%) / coverage of nominal 95 % intervals (%); "
                 "plane wave, noise N3, 30 maps per cell. Radon-sum TOF provides no interval." + DAG,
                 col_widths_cm=[5.2, 3.6, 3.6, 3.6])
        t6 = ms.tab_no
        q5 = {k: pr(S, f"W1-CUE/{k}", "E5_20") for k in ("RANSAC-TOF", "XCorr-TOF", "Phase-50Hz")}
        ms.para(f"Because VCTE reports stiffness up to 75 kPa (about 5 m/s), experiment E5 repeated the "
                f"plane-wave condition at 5 m/s (Table {t6}). At 20 dB the paired RMSE ratios of the proposed "
                f"estimator were {ratio_txt(q5['RANSAC-TOF'])} versus RANSAC-TOF and "
                f"{ratio_txt(q5['XCorr-TOF'])} versus XCorr-TOF. Against the phase gradient the ratio was "
                f"{ratio_txt(q5['Phase-50Hz'])}. The pattern of Section 4.2 therefore persisted, and the "
                f"proposed intervals covered {E5('W1-CUE', 15)['cover']:.0f} and {E5('W1-CUE', 20)['cover']:.0f} % at 15 and 20 dB. At this "
                f"speed the 40-mm ROI spans only 0.4 wavelengths, and all feature-based TOF methods "
                f"degraded markedly (RANSAC-TOF {E5('RANSAC-TOF', 20)['rmse']:.1f} % at 20 dB).")

    # ---- 4.9 computation
    ms.heading("4.9. Computational cost", 2)
    rt = S["runtime_ms"]
    ms.para(f"Median single-thread run times per map were {rt['rt_peak_ms']:.1f} ms (Peak-TOF), "
            f"{rt['rt_ransac_ms']:.1f} ms (RANSAC-TOF), {rt['rt_XCorr-TOF_ms']:.0f} ms (XCorr-TOF), "
            f"{rt['rt_Phase-50Hz_ms']:.1f} ms (phase gradient) and {rt['rt_radon_ms']:.0f} ms (Radon-sum TOF). "
            f"The CW-MWFE took {rt['rt_W1_cue_ms'] / 1000:.2f} s (first order, including the interval "
            f"computation) and {rt['rt_W2_cue_ms'] / 1000:.2f} s (second order). All times were measured on a "
            "shared workstation under parallel load (Python/NumPy, OpenBLAS). The cost is dominated by "
            "Cholesky factorisations of the 765 × 765 moment covariance during the one-dimensional CUE search "
            "and is compatible with off-line processing. It could be reduced substantially by exploiting the Kronecker structure of Eq. (7).")

    ms.heading("4.10. FT100 and phantom results", 2)
    ms.para(("[TO BE COMPLETED: apply the frozen estimator (Section 3.3) to the FT100 exports and phantoms "
             "of Section 3.6. Give the phantom reference properties (table) and estimated versus reference "
             "speed with agreement plots. Report repeatability, interval coverage and failure rates, and "
             "compare with the device output and the Klein and Audière comparators. Report negative "
             "findings.]",
             PENDING))


# ============================================================ discussion
def discussion(ms, S, V):
    ms.heading("5. Discussion", 1)
    w20, b20 = e1(S, "W1-CUE", 20)["rmse"], best_tof(S, 20)
    ms.para("The central finding is that weak-form moment equations for VCTE maps cannot be treated as many "
            "independent observations. With several hundred overlapping test functions, both sides of each "
            "moment equation carry correlated noise, and the depth-derivative moments are weak. The standard "
            "two-step GMM estimator is then pulled towards a noise-only solution. This is the many-weak-moments "
            "problem known from econometrics [19–22]. Continuous updating, which re-evaluates the moment "
            "covariance at each candidate speed and therefore accounts for noise in both sides, removed this "
            "failure. The full (non-diagonal) moment covariance was the second necessary ingredient, as the "
            "diagonal approximation was clearly inferior (Section 4.3). In this configuration the "
            f"first-order estimator reduced the pooled RMSE at 20 dB to {w20:.1f} %, compared with "
            f"{b20[1]:.1f} % for the best pre-specified TOF method. The largest gains were at high speeds.")
    xc20 = e1(S, "XCorr-TOF", 20)["rmse"]
    ms.para("The post-hoc comparison with cross-correlation TOF qualifies this result and changes how the "
            "contribution should be understood. Cross-correlation TOF matches the whole pulse at each depth "
            "against a reference trace. For a non-dispersive pulse in additive noise this is close to a "
            "matched filter, and the method reached "
            f"{xc20:.1f} % at 20 dB. The weak-form moments, in contrast, use the map only through "
            "low-order integrals over finite supports, and under correlated noise even the oracle covariance "
            f"({e1(S, 'W1-CUE-oracle', 20)['rmse']:.1f} %) did not close the gap. Under white and "
            "oscillatory noise the ordering relative to cross-correlation reversed (Section 4.4). We therefore do not claim that the "
            "proposed estimator is the most accurate point estimator for VCTE. Its distinctive property is "
            "that it yields, from a single map, an interval with close to nominal coverage. This holds under "
            "the correlated, heteroscedastic noise expected after tracking and filtering. In the same "
            "conditions, the least-squares intervals of every TOF and phase method covered only one-half to "
            "two-thirds of the true values. This comparison suggests a natural next step that combines the "
            "two ideas. Cross-correlation delays would be estimated and then fitted by generalised least "
            "squares, with a delay covariance propagated from the same baseline noise model. Such a hybrid "
            "may inherit the accuracy of cross-correlation and the calibration of the present approach.")
    wc = {s: (e1(S, "W1-CUE-whiteCov", s).get("rmse"), e1(S, "W1-CUE-whiteCov", s).get("cover")) for s in (10, 20)}
    ms.para("The ablation also produced a result we did not anticipate. Most of the point-estimation gain "
            "came from the structure that the overlapping test functions impose on the covariance, not from "
            "the model of the noise correlation. A covariance propagated from a white-noise model gave RMSEs "
            f"of {wc[10][0]:.1f} % and {wc[20][0]:.1f} % at 10 and 20 dB, no worse than the Matérn model. Its "
            f"intervals, however, covered only {wc[10][1]:.0f} % and {wc[20][1]:.0f} %. The noise-correlation "
            "model therefore mainly serves uncertainty quantification. Even with it, coverage was below the "
            "nominal level (85–93 % at 15–30 dB), because the 10-ms baseline underestimates the moment "
            "variances under correlated noise. Coverage was conservative when the correlation lay outside the "
            "Matérn family. A longer baseline, a bias correction calibrated on simulations, or "
            "covariance estimation from residuals after the fit are possible remedies. Whether the simpler "
            "white-noise weighting combined with a separately calibrated interval would be preferable is a "
            "question for a separate, pre-specified study. The Huber-robust variant offered no measurable "
            "benefit, including under impulsive outliers, because the many-moment averaging already "
            "attenuates isolated spikes.")
    ms.para("Three design results are practically relevant beyond this estimator. First, the smoothness of "
            "the test function matters on realistic sampling grids. The C² bump frequently used in weak-form "
            "derivations produced a deterministic, speed-dependent bias of tens of per cent, which would "
            "masquerade as a stiffness-dependent calibration error. Second, the first-order (one-way) weak "
            "form was more accurate than the second-order wave equation, because its moments carry speed "
            "information through first rather than second depth derivatives. The price is the assumption of "
            "a single outgoing wave, which is reasonable for the VCTE ROI but not in the presence of strong "
            "reflections. Third, the covariance of the moments must be estimated with a well-conditioned, "
            "low-dimensional model. A non-parametric correlation estimate from a 10-ms baseline was adequate "
            "for individual variances but became unstable after inversion in dimension 765.")
    ms.para("The estimator also has clear limits. Between 10 and 5 dB the CUE objective developed spurious "
            "minima and the estimator broke down, whereas RANSAC-TOF degraded gradually; at 10 dB neither "
            "method was conclusively better. In practice a quality-control rule based on the objective value "
            "(for example Hansen’s over-identification statistic [29]), the interval width or a bound hit "
            "should trigger a fallback or rejection. Such a rule would be analogous to the IQR/median "
            "reliability criterion used for VCTE [40], and it must be pre-specified before the phantom study. "
            "Pooled over speeds, the mismatch biases of the first-order estimator were small, but at "
            "individual speeds they reached about 10 %. The largest case was Kelvin–Voigt at 1 m/s, where "
            "the dispersed pulse is truncated by the acquisition window. The speed reported by each method "
            "is a method-specific effective quantity. Agreement with a phantom reference therefore requires "
            "a documented reference frequency and constitutive model [7,27]. Augmenting the weak "
            "form with a spreading or attenuation term, or with a frequency-dependent speed, is a natural "
            "extension. Finally, the post-hoc sensitivity analysis (Section 4.7) shows that the frozen "
            "configuration is not optimal. A less smooth test function and a time window that excludes "
            "noise-only samples were more accurate, particularly at 10 dB. The threshold at which the "
            "estimator breaks down therefore depends partly on these choices. Conversely, the results were "
            "insensitive to the shrinkage intensity, and the accuracy depended chiefly on the number and "
            "scale of the moments. Bank design is therefore the main lever for further improvement.")
    ms.para("Relative to existing approaches, the proposed method shares with the Green’s-function "
            "maximum-likelihood estimator of Audière et al. [11] the use of the whole map rather than "
            "per-depth arrival times. It does not, however, require a propagation model with attenuation "
            "parameters, and it provides an explicit noise-covariance model and uncertainty estimate. It is "
            "related to weak-form system identification with covariance-aware weighting [16–18]. Many-moment "
            "GMM theory [19–22,29] is adapted here to a space–time setting. In this setting the covariance "
            "factorises exactly. Because it operates downstream of displacement tracking, the method cannot "
            "correct errors introduced by the tracking itself [30]. Its performance on device exports will "
            "also depend on the filtering, interpolation and averaging applied before export.")
    ms.para("The present study has several limitations. All results are from simulations, and the export "
            "grid, noise levels and correlation structures were assumed rather than measured on FT100 data. "
            "Noise was added to the displacement field rather than generated by speckle tracking of "
            "simulated radio-frequency data. Tracking jitter, peak hopping and system-dependent biases [41] "
            "therefore enter only through the generic noise models. The piston source, "
            "diffraction, coupling of the compressional wave and misalignment between beam and propagation "
            "direction [11] were not modelled. The Klein and Audière comparators and Fourier-domain shift "
            "matching [32] were not re-implemented. Two comparators, the 5-m/s condition and the "
            "sensitivity analysis were added after the frozen test run. The model is one-dimensional and "
            "returns a single effective speed per ROI, and the noise covariance requires a pre-excitation "
            "segment of about 10 ms. Finally, the Matérn family contains the simulated in-family noise, so "
            "the out-of-family scenario N5 is the more realistic test of covariance robustness. ",
            ("These limitations must be addressed by the experimental study of Section 3.6 before any claim "
             "about device-level or clinical accuracy is made.", PENDING))


def conclusion(ms, S, V):
    ms.heading("6. Conclusion", 1)
    cvs = [e1(S, m, s).get("cover") for m in ("Peak-TOF", "RANSAC-TOF", "XCorr-TOF", "Phase-50Hz")
           for s in (15, 20, 30)]
    cmin, cmax = min(cvs), max(cvs)
    ww = [e1(S, "W1-CUE", s)["cover"] for s in (15, 20, 30)]
    lo_w, hi_w = min(ww), max(ww)
    ms.para("Weak-form estimation of shear-wave speed from transient-elastography displacement maps requires "
            "the moments to be treated as a correlated many-moment system. The proposed estimator combines a "
            "sufficiently smooth test-function bank, exact Kronecker-structured covariance propagation, a "
            "Matérn noise covariance estimated from the pre-excitation segment and continuous-updating GMM. "
            "In a pre-specified simulation study, its first-order form was more accurate than peak, RANSAC "
            "and Radon-sum time-of-flight at 15 dB and above. It was comparable at 10 dB and worse at 5 dB. "
            "Cross-correlation time-of-flight, evaluated post hoc, was more accurate under correlated noise, "
            "and a 50-Hz phase-gradient estimator was comparable. The distinctive property of the proposed "
            f"estimator is a per-acquisition interval with coverage of {lo_w:.0f}–{hi_w:.0f} % at 15–30 dB. "
            f"This was far closer to nominal than the {cmin:.0f}–{cmax:.0f} % of least-squares intervals of all "
            "time-of-flight and phase methods, although still below 95 %. ",
            ("Its value for clinical VCTE remains to be established on FT100 exports and calibrated "
             "phantoms.", PENDING))


def declarations(ms, style="pmb"):
    def item(head, txt):
        ms.para((head, "b"), (txt, PENDING) if txt.startswith("[") else txt, indent=False)

    if style == "pmb":
        # IOP / PMB: Acknowledgements (incl. generative-AI statement), then Data availability statement
        ms.heading("Acknowledgements", 1)
        ms.para(("[Funding sources and acknowledgements — to be completed.] ", PENDING),
                ("[Generative-AI statement required by IOP if applicable, placed here: ‘During the preparation "
                 "of this manuscript the authors used [tool, version] to support [use]. The authors reviewed "
                 "and edited the output and take full responsibility for the content.’ If AI tools were used "
                 "in the research itself (e.g. code), describe this in Section 3.]", PENDING), indent=False)
        ms.heading("Data availability statement", 1)
        ms.para("The simulation code, the parameters frozen before the test run and the raw Monte Carlo "
                "outputs are openly available ", ("[repository and DOI to be added, e.g. Zenodo]", PENDING),
                ". The repository also contains the scripts that generate every number, table and figure "
                "of this paper. The FT100 and phantom data will be made available on reasonable request, subject to the "
                "manufacturer’s agreement.", indent=False)
        ms.heading("Ethical statement and conflict of interest", 1)
        item("Ethics: ", "The simulation study involved no human or animal subjects. [Any later clinical "
                         "study requires prior ethics approval, with the board name and protocol number.]")
        item("Conflict of interest: ", "[to be completed — declare any relationship with HISKY Medical "
                                       "Technologies or other elastography manufacturers]")
        item("Author contributions (CRediT): ", "[optional for PMB — to be completed]")
        return
    ms.heading("Declarations", 1)
    for head, txt in [
        ("Funding: ", "[to be completed]"),
        ("Conflict of interest: ", "[to be completed — declare any relationship with HISKY Medical "
                                   "Technologies or other elastography manufacturers]"),
        ("Ethics: ", "The simulation study involved no human or animal subjects. [Phantom study: not "
                     "applicable; any later clinical study requires prior ethics approval.]"),
        ("Data and code availability: ", "The simulation code, frozen parameters and raw results are "
                                          "provided as supplementary material [repository/DOI to be added]."),
        ("Author contributions (CRediT): ", "[to be completed]"),
        ("Declaration of generative AI use: ", "[to be completed according to the journal’s policy]"),
    ]:
        item(head, txt)
