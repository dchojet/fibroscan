"""Build the SoftwareX Original Software Publication (P3) on the CW-MWFE code.

    .venv\\Scripts\\python papers\\p3_software\\build.py          # docx + pdf + page PNGs

All numbers are read from result files: papers/p3_software/results/{bench,example,exactness,crossref_check}.json,
papers/p3_software/results/pytest.xml and results/{verification,summary,frozen_params}.json.
"""
import json
import os
import re
import sys
import xml.etree.ElementTree as ET

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, "manuscript"))
sys.path.insert(0, os.path.join(ROOT, "papers"))
sys.path.insert(0, HERE)

import common as C  # noqa: E402
from docx.shared import Pt  # noqa: E402
from omml import b, cat, frac, hat, limfunc, paren, r, sub, subsup, sup, t  # noqa: E402

from refs import REFS  # noqa: E402

P = C.PENDING
KRON = cat(sub(b("C"), r("z")), t(" ⊗ "), sub(b("C"), r("t")))
RES = os.path.join(HERE, "results")
FIGS = os.path.join(HERE, "figures")
OUT_DOCX = os.path.join(C.OUT_DIR, "P3_SoftwareX_cwmwfe.docx")

BENCH = json.load(open(os.path.join(RES, "bench.json")))
EX = json.load(open(os.path.join(RES, "example.json")))
EXACT = json.load(open(os.path.join(RES, "exactness.json")))
XREF = json.load(open(os.path.join(RES, "crossref_check.json")))
VER = json.load(open(os.path.join(ROOT, "results", "verification.json")))
SUMM = json.load(open(os.path.join(ROOT, "results", "summary.json")))
FROZEN = json.load(open(os.path.join(ROOT, "results", "frozen_params.json")))
MACH = BENCH["machine"]


# ----------------------------------------------------------------------------------------- helpers
def f(x, n=1):
    return f"{x:,.{n}f}".replace(",", " ") if abs(x) >= 1e4 else f"{x:.{n}f}"


def row_M(threads, M):
    return next(rw for rw in BENCH[f"vs_M_threads{threads}"] if rw["M"] == M)


def pytest_summary():
    """Per-file counts from the JUnit XML written by `pytest --junitxml`."""
    root = ET.parse(os.path.join(RES, "pytest.xml")).getroot()
    suites = root.findall("testsuite") if root.tag == "testsuites" else [root]
    files, tot = {}, dict(tests=0, failures=0, errors=0, skipped=0, time=0.0)
    for s in suites:
        for k in ("tests", "failures", "errors", "skipped"):
            tot[k] += int(s.get(k, 0))
        tot["time"] += float(s.get("time", 0))
        for tc in s.findall("testcase"):
            fn = tc.get("classname").split(".")[-1]
            d = files.setdefault(fn, dict(n=0, passed=0))
            d["n"] += 1
            if not any(tc.find(x) is not None for x in ("failure", "error", "skipped")):
                d["passed"] += 1
    return files, tot


TESTS, TOT = pytest_summary()
N_PASS = sum(d["passed"] for d in TESTS.values())

F8, F1 = row_M(8, 765), row_M(1, 765)
STAGE_KEYS = [("bank", "Test-function bank", "core.build_bank"),
              ("noise_cov", "Noise covariance", "core.estimate_noise_cov"),
              ("moments", "Weak-form moments", "core.moments"),
              ("propagate", "Covariance propagation", "core.propagate_cov"),
              ("cue", "CUE solve (scan + Brent)", "core.gmm_cue"),
              ("variance", "Sandwich variance", "core.gmm_variance"),
              ("profile", "Profile interval", "core.gmm_cue (q_interval)")]


def total(rw):
    return sum(rw["stage_ms"][k] for k, _, _ in STAGE_KEYS)


Ms = sorted(rw["M"] for rw in BENCH["vs_M_threads8"])
R_MIN8, R_MAX8 = row_M(8, Ms[0]), row_M(8, Ms[-1])
R_MAX1 = row_M(1, Ms[-1])
GRID = sorted(BENCH["vs_grid_threads8"], key=lambda rw: rw["Nz"] * rw["Nt"])
KD = sorted(BENCH["kron_vs_dense_threads8"], key=lambda rw: rw["N"])
LOAD = BENCH["load"]
MC_RT = SUMM["runtime_ms"]["rt_W1_cue_ms"]
N_MAPS = SUMM["n_rows"]
N_FULL = VER["grid"]["Nz"] * VER["grid"]["Nt"]
DENSE_FULL_GB = N_FULL ** 2 * 8 / 2 ** 30
CPU_LOADS = [rw.get("system_cpu_percent_before") for k in BENCH if k.startswith(("vs_", "kron_"))
             for rw in BENCH[k] if rw.get("system_cpu_percent_before") is not None]


def loglog_slope(rows, key=None, m_min=330):
    import numpy as np
    rr = [rw for rw in rows if rw["M"] >= m_min]
    x = np.log([rw["M"] for rw in rr])
    y = np.log([total(rw) if key is None else rw["stage_ms"][key] for rw in rr])
    return float(np.polyfit(x, y, 1)[0])


def fix_widths(ms, widths_cm):
    from docx.oxml import OxmlElement
    from docx.oxml.ns import qn
    from docx.shared import Cm
    tb = ms.doc.tables[-1]
    tb.autofit = False
    tblPr = tb._tbl.tblPr
    lay = OxmlElement("w:tblLayout")
    lay.set(qn("w:type"), "fixed")
    tblPr.append(lay)
    for j, w in enumerate(widths_cm):
        tb.columns[j].width = Cm(w)
        for row in tb.rows:
            row.cells[j].width = Cm(w)


def code(ms, lines):
    for i, ln in enumerate(lines):
        p = ms.para(ln, indent=False, align="left", space_after=0 if i < len(lines) - 1 else 6)
        p.paragraph_format.line_spacing = 1.0
        for run in p.runs:
            run.font.name = "Consolas"
            run.font.size = Pt(9)


# ----------------------------------------------------------------------------------------- body
def body(cite):
    ms = C.new_ms(cite)
    C.front(ms, "CW-MWFE: an open Python implementation of covariance-weighted weak-form estimation of "
                "shear-wave speed with per-map confidence intervals for transient elastography",
            "CW-MWFE software for transient elastography", "Original Software Publication",
            keywords=["transient elastography", "shear-wave speed", "weak form",
                      "generalized method of moments", "uncertainty quantification", "Python"])

    ms.heading("Abstract", 1)
    ms.para("CW-MWFE is a Python package that estimates the shear-wave speed, together with a 95 % confidence "
            "interval, from a single depth–time displacement map of vibration-controlled transient "
            "elastography. It integrates the map against a multi-scale bank of compactly supported test "
            "functions. A noise covariance estimated from the pre-excitation baseline is propagated through the "
            "resulting weak-form moments by exploiting its Kronecker structure. The moment equations are then "
            "solved by continuous-updating generalized method of moments with a many-moment sandwich "
            "variance. The package also provides independent forward models, five conventional comparator "
            "estimators, a frozen-protocol simulation study, a pytest suite and runtime benchmarks. On the "
            f"default configuration ({F8['M']} moments, {F8['Nz']} × {F8['Nt']} samples) one map is "
            f"processed in about {total(F8) / 1e3:.1f} s on a desktop CPU.", indent=False)

    # ------------------------------------------------------------------ code metadata
    ms.heading("Code metadata", 1)
    ms.table(["Nr.", "Code metadata description", "Metadata"], [
        ["C1", "Current code version", "v0.1.0"],
        ["C2", "Permanent link to code/repository used for this code version",
         [("[repository URL — to be completed]", P)]],
        ["C3", "Permanent link to Reproducible Capsule", [("[Zenodo DOI / capsule — to be completed]", P)]],
        ["C4", "Legal Code License", ["MIT (proposed) ", ("[licence choice to be confirmed by the authors]", P)]],
        ["C5", "Code versioning system used", ["git ", ("[public repository to be created]", P)]],
        ["C6", "Software code languages, tools, and services used",
         "Python ≥ 3.10; NumPy, SciPy; Matplotlib (figures, optional); pytest (tests)"],
        ["C7", "Compilation requirements, operating environments and dependencies",
         f"No compilation; pip install (pyproject.toml); numpy ≥ 1.24, scipy ≥ 1.10. Tested on "
         f"{MACH['os'].split('-')[0]} {MACH['os'].split('-')[1]} with Python {MACH['python']}, "
         f"NumPy {MACH['numpy']}, SciPy {MACH['scipy']}"],
        ["C8", "If available, link to developer documentation/manual",
         ["docs/USAGE.md in the repository ", ("[URL — to be completed]", P)]],
        ["C9", "Support email for questions", [("[support e-mail — to be completed]", P)]],
    ], "Code metadata.", col_widths_cm=[1.2, 6.3, 8.5])
    fix_widths(ms, [1.2, 6.3, 8.5])

    # ------------------------------------------------------------------ 1 motivation
    ms.heading("1. Motivation and significance", 1)
    ms.para("In vibration-controlled transient elastography (VCTE), a low-frequency shear pulse is followed "
            "along the ultrasound beam and its speed is converted into liver stiffness [1]. The technique is "
            "part of current clinical guidelines for the non-invasive assessment of fibrosis [2]. The device "
            "converts a depth–time map of axial displacement into one effective shear-wave speed. Its "
            "reliability is judged from the dispersion of about ten repeated acquisitions, for example the "
            "ratio of interquartile range to median [3]. The reason is that the usual estimators do not provide "
            "a calibrated uncertainty for an individual map. They fit arrival times against depth [14,15,22] "
            "or use the phase of one frequency component [16].")
    ms.para("Weak-form methods for identifying differential equations integrate the model residual against "
            "smooth, compactly supported test functions. All derivatives then fall on known functions, and "
            "the parameters enter linear moment equations [4–6]. With many overlapping test functions the "
            "moments are strongly correlated, and the measurement noise enters both sides of every "
            "equation. The generalized method of moments (GMM) [7] and, in particular, the continuous-"
            "updating estimator (CUE) [8] handle this setting. With many moment conditions the CUE has a much "
            "smaller bias than two-step GMM and requires a variance correction [9]. CW-MWFE "
            "(covariance-weighted multi-scale weak-form estimation) combines these ingredients for transient "
            "elastography. The method and its statistical evaluation are reported in a companion paper ",
            ("[companion paper, in preparation]", P), ". That evaluation covers accuracy, failure rate and "
            "interval coverage against five comparators on 1800 simulated maps.")
    ms.para("This article describes the software. It turns the method into a documented, installable and "
            "tested package. The estimator can then be applied to exported displacement maps, and the "
            "companion study can be reproduced, checked and extended, in line with the FAIR principles for "
            "research software [20]. Four features of the implementation are specific to this problem and "
            "determine its practicality. First, moments for all "
            "test functions are obtained from two small matrix products. Second, the exact moment covariance is "
            "propagated from a separable displacement-noise covariance without forming the covariance of the "
            "map. Third, the parameters of that noise covariance come from the samples recorded before the push. "
            "Finally, the CUE objective is minimised globally over the admissible speed range, so no pilot "
            "estimate is needed. Both a sandwich and a profile (distance-type) interval are returned. "
            "The code depends only on NumPy [17] and SciPy [18]; figures use Matplotlib [19].")

    # ------------------------------------------------------------------ 2 software description
    ms.heading("2. Software description", 1)
    ms.heading("2.1. Software architecture", 2)
    ms.para("The repository has three library modules and a thin package (Fig. 1). core.py contains the "
            "estimator, forward.py the simulation models, and comparators.py the benchmark estimators. They "
            "sit at the repository root because the scripts that produced the companion results "
            "(verify.py, experiment.py, extra.py, analysis.py, sensitivity.py) import them directly and must "
            "run unchanged. The installable package cwmwfe exposes them as cwmwfe.core, cwmwfe.forward and "
            "cwmwfe.comparators. These are aliases of the same module objects, not copies, so results "
            "obtained through either route are identical. The module cwmwfe.pipeline adds a high-level interface whose "
            "defaults equal the frozen protocol of the companion study. A test asserts this against "
            "results/frozen_params.json.")
    ms.figure(os.path.join(FIGS, "fig1_architecture.png"),
              "Modules and data flow of CW-MWFE. The six core.py stages are executed in this order by "
              "cwmwfe.pipeline.estimate_speed; the comparators operate on the same baseline-corrected map and "
              "region of interest (ROI). Drivers reproduce the companion study, run the tests, the example "
              "and the benchmarks.", 16.0)
    ms.para("The estimator pipeline has six stages. (1) build_bank creates separable test functions ",
            ("φ", "i"), ("m", "sub"), "(", ("z", "i"), ", ", ("t", "i"), ") = ψ((", ("z", "i"), " − ",
            ("z", "i"), ("m", "sub"), ")/", ("h", "i"), ("z", "sub"), ") ψ((", ("t", "i"), " − ", ("t", "i"),
            ("m", "sub"), ")/", ("h", "i"), ("t", "sub"), "), ψ(", ("s", "i"), ") = (1 − ", ("s", "i"),
            ("2", "sup"), ")", ("q", "sup"), ", on a grid of centres and several half-widths. The derivatives of "
            "the one-dimensional factors, multiplied by trapezoidal weights, are stored as matrices ",
            ("P", "b"), ("z", "sub"), " and ", ("P", "b"), ("t", "sub"), ". (2) moments evaluates the "
            "first-order (W1) or second-order (W2) weak form of the wave equation for all ", ("M", "i"),
            " functions at once, ", ("A", "b"), " = sel(", ("P", "b"), ("z", "sub"), ("⊤", "sup"), ("UP", "b"),
            ("t", "sub"), "), and similarly ", ("B", "b"), ", giving the linear residual", keep_next=True)
    ms.equation(cat(b("g"), paren(r("θ")), t(" = "), b("B"), t(" − "), r("θ"), b("A"), t(",     "),
                    r("θ"), t(" = −"), r("c"), t("  (W1),     "), r("θ"), t(" = "), sup(r("c"), t("2")),
                    t("  (W2).")))
    ms.para("(3) estimate_noise_cov fits a separable covariance ", ms.m(KRON),
            " to the pre-excitation segment. It combines a smoothed depth variance profile with "
            "Matérn correlations [10] fitted to robust median-based variograms [11]. These variograms are "
            "insensitive to static offsets and outliers. (4) propagate_cov uses the identity Cov(vec ", ("E", "b"), ") = ",
            ms.m(KRON), " [13] to compute every covariance block "
            "from small one-dimensional Gram matrices,", keep_next=True)
    ms.equation(cat(t("Cov"), paren(cat(sub(r("X"), r("m")), t(", "), sub(r("Y"), r("n")))), t(" = "),
                    sub(paren(cat(subsup(b("P"), r("z"), cat(r("X"), t("⊤"))), sub(b("C"), r("z")),
                                      subsup(b("P"), r("z"), r("Y")))), cat(sub(r("m"), r("z")), t(","),
                                                                            sub(r("n"), r("z")))),
                    t(" "),
                    sub(paren(cat(subsup(b("P"), r("t"), cat(r("X"), t("⊤"))), sub(b("C"), r("t")),
                                      subsup(b("P"), r("t"), r("Y")))), cat(sub(r("m"), r("t")), t(","),
                                                                            sub(r("n"), r("t")))),
                    t(",    "), r("X"), t(", "), r("Y"), t(" ∈ {"), r("A"), t(", "), r("B"), t("},")))
    ms.para("so the ", ("N", "i"), " × ", ("N", "i"), " covariance of the map (", ("N", "i"), " = ",
            ("N", "i"), ("z", "sub"), ("N", "i"), ("t", "sub"), ") is never formed. (5) gmm_cue minimises the "
            "CUE objective", keep_next=True)
    ms.equation(cat(hat(r("θ")), t(" = "), limfunc("arg min", r("θ"), cat(t(" "), r("Q"), paren(r("θ")))),
                    t(",     "), r("Q"), paren(r("θ")), t(" = "), sup(b("g"), t("⊤")), paren(r("θ")), t(" "),
                    sup(sub(b("Σ"), r("λ")), t("−1")), paren(r("θ")), t(" "), b("g"), paren(r("θ")), t(",")))
    ms.para("where ", ("Σ", "b"), ("λ", "sub"), "(θ) is the residual covariance shrunk towards its diagonal "
            "with intensity λ [12]. Each evaluation of ", ("Q", "i"), " costs one Cholesky factorisation of an ",
            ("M", "i"), " × ", ("M", "i"), " matrix. The objective is scanned on 20 logarithmically spaced "
            "speeds between 0.5 and 6 m/s and refined by bounded Brent search. (6) gmm_variance returns the "
            "many-moment sandwich variance, and the profile interval {θ: ", ("Q", "i"), "(θ) − min ",
            ("Q", "i"), " ≤ 3.84} is found by bracketing and root finding. An ok flag is set to false "
            "when the minimum lies at the edge of the speed range.")

    ms.heading("2.2. Software functionalities", 2)
    ms.para("Table 2 lists the main functions. Beyond the W1 CUE estimator of the companion study, core.py "
            "provides the second-order weak form and identity-weighted, two-step and iterated GMM with an "
            "errors-in-variables correction. It also offers a CUE variant that ignores moment correlations, a "
            "Huber-robust CUE, and white and non-parametric (tapered) noise-covariance models. These were used "
            "as ablations in the companion study. forward.py generates maps from models that do not share the "
            "estimator’s discretisation, avoiding an inverse crime [21]. It provides exact plane and spherical "
            "waves and a finite-difference Kelvin–Voigt and layered solver. Five noise models are included: "
            "white, heteroscedastic, correlated, with outliers, and with an oscillatory correlation outside "
            "the Matérn family. comparators.py implements peak, RANSAC [14,22], Radon-sum [15] and "
            "cross-correlation time-of-flight. It also implements the 50 Hz phase gradient [16]. All "
            "comparators operate on the same ROI.")
    ms.table(["Function", "Input → output", "Purpose"], [
        ["cwmwfe.estimate_speed", "U, z, t, form → SpeedResult (c, ci, q_ci, ok, M, timings)",
         "Complete pipeline with frozen defaults"],
        ["cwmwfe.run_comparators", "U, z, t → {name: (c, CI, ok)}", "Five benchmark estimators"],
        ["cwmwfe.simulate_map", "c, SNR, noise model, seed → U, z, t", "Synthetic map as in the study"],
        ["core.build_bank", "z, t, ROI, h_z, h_t, step, q → Bank", "Multi-scale test functions"],
        ["core.moments", "U, Bank, form → A, B", "Weak-form moments"],
        ["core.estimate_noise_cov", "baseline block → C_z, C_t", "Matérn / non-parametric / white"],
        ["core.propagate_cov", "Bank, C_z, C_t → MomentCov", "Exact Kronecker propagation"],
        ["core.gmm_cue", "A, B, MomentCov, grid → Est", "CUE, sandwich and profile CI"],
        ["core.gmm, core.gmm_huber", "A, B, MomentCov → Est", "GMM variants (ablations)"],
        ["forward.plane_elastic, fdtd_1d", "z, t, c (η) → u", "Independent forward models"],
        ["forward.NoiseModel", "z, t, settings → samples, oracle C_z, C_t", "Noise models N1–N5"],
    ], "Main functions of the public interface.", col_widths_cm=[4.4, 6.4, 5.2])
    fix_widths(ms, [4.4, 6.4, 5.2])
    ms.para("The release adds a pyproject.toml for installation with pip, with optional test and plotting "
            "extras. It also contains a usage guide (docs/USAGE.md), an example (examples/quickstart.py), "
            f"citation metadata (CITATION.cff) and a pytest suite of {TOT['tests']} tests (Table 3). The tests "
            "check exactness on noise-free analytic plane waves for both weak forms and 1–5 m/s. They verify "
            "the linearity of the moments and their agreement with a brute-force double sum. On a small grid, "
            "Kronecker and dense covariance propagation must be equal and agree with Monte Carlo. Further "
            "tests cover the validity of the estimated noise covariances and the five comparators on "
            "noise-free maps. The pipeline is run on a noisy map, and a coverage sanity check of both "
            "intervals uses 12 independent maps. The earlier verification of the implementation "
            "(results/verification.json) is summarised in the same table.")
    e1, e2 = EXACT["wave1_rel_err_pct"], EXACT["wave2_rel_err_pct"]
    comp_max = max(max(abs(x) for x in v) for k, v in EXACT["comparators_rel_err_pct"].items() if k != "Radon-TOF")
    radon_max = max(abs(x) for x in EXACT["comparators_rel_err_pct"]["Radon-TOF"])
    cc = VER["cov_check"]
    fd = VER["fdtd_vs_analytic"]
    kv = VER["kv_phase_velocity"]

    def tr(fn):
        d = TESTS.get(fn, dict(n=0, passed=0))
        return f"{d['passed']}/{d['n']}"
    rows = [
        ["test_exactness.py", "Noise-free plane waves, W1 and W2, c = 1–5 m/s; bump derivatives",
         "|ĉ/c − 1| < 0.1 %", tr("test_exactness")],
        ["test_moments.py", "Linearity; brute-force quadrature; supports inside ROI", "rel. tol. 10⁻¹⁰",
         tr("test_moments")],
        ["test_covariance.py", "Kronecker vs dense N × N propagation; vs Monte Carlo (3000 draws); "
         "estimated C_z, C_t symmetric PSD", "rel. tol. 10⁻¹⁰; median var. ratio within 5 %",
         tr("test_covariance")],
        ["test_comparators.py", "Five comparators, noise-free maps, 1–5 m/s; bounded on pure noise",
         "< 0.1 % (Radon < 0.5 %)", tr("test_comparators")],
        ["test_pipeline.py", "Pipeline on a noisy map; reproducibility; missing baseline; interval coverage "
         "sanity (12 maps)", "≥ 10/12 covered", tr("test_pipeline")],
        ["test_package.py", "Aliases; defaults = frozen protocol; M = 765", "exact", tr("test_package")],
        [("Verification (existing)", "i"), "Noise-free W2, q = 6, c = 1–4 m/s",
         "max |error|", f"{max(abs(x['rel_err_pct']) for x in VER['noiseless_plane_vs_q'] if x['q'] == 6):.3f} %"],
        [("Verification (existing)", "i"), f"Propagated vs Monte Carlo moment variances ({cc['draws']} draws)",
         "median ratio (5–95 %)", f"{cc['var_ratio_median']:.3f} ({cc['var_ratio_p05_p95'][0]:.3f}–"
         f"{cc['var_ratio_p05_p95'][1]:.3f})"],
        [("Verification (existing)", "i"), "FDTD vs analytic plane wave, c = 1 and 4 m/s",
         "max |error| (unit source)", f"{fd[0]['max_abs_err']:.3f}, {fd[1]['max_abs_err']:.3f}"],
        [("Verification (existing)", "i"), "Kelvin–Voigt FDTD vs dispersion relation, 50 Hz",
         "phase velocity (m/s)", f"{kv[0]['cp_fdtd']:.4f} vs {kv[0]['cp_theory']:.4f}"],
    ]
    ms.table(["Test / check", "What is checked", "Criterion", "Result"], rows,
             "Automated tests (pytest) and implementation verification.",
             col_widths_cm=[3.4, 6.6, 3.4, 2.6],
             notes=[f"pytest {TOT['tests']} tests: {N_PASS} passed, {TOT['failures']} failed, {TOT['errors']} "
                    f"errors, {TOT['skipped']} skipped (total {TOT['time']:.0f} s). Measured noise-free errors "
                    f"(papers/p3_software/results/exactness.json): W1 max {max(abs(x) for x in e1):.4f} %, W2 max "
                    f"{max(abs(x) for x in e2):.4f} % over 1–5 m/s; comparators ≤ {comp_max:.4f} % "
                    f"(Radon-TOF {radon_max:.3f} %)."])
    fix_widths(ms, [3.4, 6.6, 3.4, 2.6])

    # ------------------------------------------------------------------ 3 examples
    ms.heading("3. Illustrative examples", 1)
    ms.heading("3.1. Estimating the speed of one map", 2)
    ms.para("The following lines simulate a plane-wave map, estimate the speed and run the comparators. The "
            "map has a true speed of 2 m/s and correlated heteroscedastic noise N3 at a signal-to-noise ratio "
            "of 15 dB, with the seed fixed in advance. The complete script is in examples/quickstart.py.",
            keep_next=True)
    code(ms, ["import cwmwfe",
              "U, z, t = cwmwfe.simulate_map(c=2.0, snr_db=15, noise=\"N3_corr_hetero\", seed=2026)",
              "res = cwmwfe.estimate_speed(U, z, t, form=\"wave1\")      # W1-CUE",
              "print(res.c, res.ci, res.q_ci, res.ok)",
              "for name, (c, ci, ok) in cwmwfe.run_comparators(U, z, t).items():",
              "    print(name, c, ci, ok)"])
    cm = EX["comparators"]
    ms.para(f"For this map W1-CUE returns ĉ = {EX['c']:.3f} m/s with a sandwich interval of "
            f"{EX['ci'][0]:.3f}–{EX['ci'][1]:.3f} m/s and a profile interval of {EX['q_ci'][0]:.3f}–"
            f"{EX['q_ci'][1]:.3f} m/s from M = {EX['M']} moments (Fig. 2). The comparators give "
            + ", ".join(f"{k} {v['c']:.3f}" for k, v in cm.items()) +
            " m/s. Fig. 2b shows the CUE objective near its minimum together with the χ² threshold that "
            "defines the profile interval. A single map illustrates the interface only; accuracy, failure "
            "rates and interval coverage over many maps are reported in the companion paper ",
            ("[companion paper, in preparation]", P), ".")
    ms.figure(os.path.join(FIGS, "fig2_example.png"),
              ["Illustrative example (plane wave, ", ("c", "i"), " = 2 m/s, noise N3, 15 dB, seed 2026). "
               "(a) Baseline-corrected displacement map with the ROI (25–65 mm, 0–90 ms). (b) CUE objective ",
               ("Q", "i"), "(", ("c", "i"), ") − ", ("Q", "i"), "(ĉ); the dashed line is the χ² threshold and "
               "the shaded band the profile 95 % interval. (c) Estimates and 95 % intervals of W1-CUE "
               "(sandwich) and the comparators (least-squares slope intervals; Radon-TOF reports none); the "
               "vertical line is the true speed."], 16.0)
    ms.para("The same calls apply to measured data. U must then contain physical displacements on calibrated "
            "depth (mm) and time (ms) axes. A pre-excitation segment (", ("t", "i"), " < 0) is required for "
            "offset removal and noise estimation. A bank built once with make_bank can be reused for all maps on the same "
            "grid. ", ("The export grid of the target device (iLivTouch FT100) is an assumption in forward."
                       "export_grid and must be replaced by the confirmed specification.", P))

    ms.heading("3.2. Computational performance", 2)
    load_txt = f"{min(CPU_LOADS):.0f}–{max(CPU_LOADS):.0f} %"
    ms.para(f"Runtime and memory were measured with papers/p3_software/bench.py on a {MACH['cpu']} "
            f"({MACH['physical_cores']} cores, {MACH['logical_cpus']} logical processors) with "
            f"{MACH['ram_GB']:.0f} GB RAM. The machine ran {MACH['os'].split('-')[0]} "
            f"{MACH['os'].split('-')[1]} with Python "
            f"{MACH['python']}, NumPy {MACH['numpy']} and SciPy {MACH['scipy']} ({MACH['blas']}). Each "
            "configuration ran in a fresh process with 1 or 8 BLAS threads. Stage times are medians of "
            "repeated runs, and allocation peaks were measured with tracemalloc in a separate pass. Other jobs "
            f"ran on the machine at the same time, with system CPU utilisation of {load_txt} before each "
            "configuration. Absolute times are therefore indicative. A first run, made while another job "
            "occupied most cores, gave longer and more variable times. It is kept with the results "
            "(bench_run1_loaded.json).")
    ms.table(["Stage", "Function", "1 thread (ms)", "8 threads (ms)", "Alloc. peak (MB)"],
             [[lab, fn, f(F1["stage_ms"][k]), f(F8["stage_ms"][k]), f(F8["stage_alloc_peak_MB"][k], 1)]
              for k, lab, fn in STAGE_KEYS] +
             [[("Total", "b"), "", (f(total(F1)), "b"), (f(total(F8)), "b"), ""],
              ["One evaluation of Q(θ)", "cue_objective", f(F1["stage_ms"]["Q_eval"]),
               f(F8["stage_ms"]["Q_eval"]), ""]],
             f"Runtime of the W1-CUE pipeline for the frozen configuration (M = {F8['M']} moments, map "
             f"{F8['Nz']} × {F8['Nt']} samples).",
             col_widths_cm=[4.2, 4.0, 2.4, 2.4, 2.8],
             notes=[f"The CUE solve used {F8['n_Q_cue']:.0f} objective evaluations. The moment covariance "
                    f"arrays occupy {F8['moment_cov_MB']:.1f} MB; process peak working set "
                    f"{F8['wset_peak_MB']:.0f} MB. For comparison, the median W1-CUE time per map recorded "
                    f"during the companion simulation study ({N_MAPS} maps, 12 parallel single-threaded "
                    f"processes; results/summary.json) was {MC_RT:.0f} ms."])
    fix_widths(ms, [4.2, 4.0, 2.4, 2.4, 2.8])
    ms.para(f"The CUE solve, the variance and the profile interval dominate the cost (Table 4). All three "
            f"are governed by factorisations of {F8['M']} × {F8['M']} matrices. The bank, the moments "
            f"and the noise covariance take only {f(F8['stage_ms']['bank'] + F8['stage_ms']['moments'] + F8['stage_ms']['noise_cov'])} ms "
            "together. Fig. 3 shows the scaling. The number of moments was varied through the scales "
            f"and the centre spacing of the bank (M = {Ms[0]}–{Ms[-1]}). Over this range the total time with "
            f"8 threads grew from {f(total(R_MIN8))} ms to {f(total(R_MAX8) / 1e3, 1)} s (1 thread: "
            f"{f(total(R_MAX1) / 1e3, 1)} s at M = {Ms[-1]}). Between M = 330 and {Ms[-1]} the log–log slope of "
            f"the total time was {loglog_slope(BENCH['vs_M_threads8']):.1f} with 8 threads and "
            f"{loglog_slope(BENCH['vs_M_threads1']):.1f} with 1 thread. These slopes lie between the quadratic "
            "cost of forming ",
            ("Σ", "b"), ("λ", "sub"), "(θ) and the cubic cost of its Cholesky factorisation. The peak working "
            f"set rose to {R_MAX8['wset_peak_MB']:.0f} MB. The map was then "
            f"resampled from {GRID[0]['Nz']} × {GRID[0]['Nt']} to {GRID[-1]['Nz']} × {GRID[-1]['Nt']} samples "
            f"with the bank fixed (M = {GRID[0]['M']}). The covariance propagation increased from "
            f"{f(GRID[0]['stage_ms']['propagate'])} to {f(GRID[-1]['stage_ms']['propagate'])} ms. The CUE "
            f"solve stayed between {f(min(g['stage_ms']['cue'] for g in GRID))} and "
            f"{f(max(g['stage_ms']['cue'] for g in GRID))} ms without a trend, because the solver works only "
            "with moment-space quantities.")
    ms.figure(os.path.join(FIGS, "fig3_scaling.png"),
              ["Computational scaling. (a) Stage times against the number of moments ", ("M", "i"),
               " (8 BLAS threads; map 101 × 601). (b) Total pipeline time and one evaluation of the CUE "
               "objective, 1 and 8 threads. (c) Memory against ", ("M", "i"), ". (d) Covariance propagation "
               "against the map size ", ("N", "i"), " for the Kronecker implementation and a dense baseline "
               "that forms the ", ("N", "i"), " × ", ("N", "i"), " covariance. Filled markers show the small "
               "grids used for the comparison; open markers show Kronecker on larger grids."], 16.0)
    sp = [k["speedup"] for k in KD]
    rd = max(k["max_rel_diff"] for k in KD)
    rd_exp = int(f"{rd:.0e}".split("e")[1])
    rd_man = float(f"{rd:.0e}".split("e")[0])
    ms.para("The benefit of the Kronecker propagation was quantified against a dense baseline that forms "
            "Cov(vec ", ("E", "b"), ") = ", ms.m(KRON),
            f" explicitly. For maps of N = {KD[0]['N']}–{KD[-1]['N']} samples the "
            f"dense computation took {f(KD[0]['dense_ms'])}–{f(KD[-1]['dense_ms'])} ms and allocated up to "
            f"{KD[-1]['dense_alloc_peak_MB']:.0f} MB. The Kronecker route needed "
            f"{f(min(k['kron_ms'] for k in KD))}–"
            f"{f(max(k['kron_ms'] for k in KD))} ms and {max(k['kron_alloc_peak_MB'] for k in KD):.0f} MB "
            f"(speed-up {min(sp):.0f}× to {max(sp):.0f}×). The two "
            f"agreed to a relative difference of {rd_man:.0f} × 10", (f"{rd_exp}", "sup"), ". For the default map "
            f"(N = {N_FULL}) the dense covariance alone would occupy {DENSE_FULL_GB:.0f} GB, so the dense "
            "route is not practical at device resolution.")

    # ------------------------------------------------------------------ 4 impact
    ms.heading("4. Impact", 1)
    ms.para("The package makes a per-map uncertainty available for transient elastography. A speed with a "
            "confidence interval from one acquisition allows unreliable maps to be flagged directly. Without it, "
            "they can be identified only through the spread of repeated acquisitions [3]. The interval also "
            "offers a quantitative input for quality criteria, for averaging acquisitions by their precision, "
            "and for studies of repeatability. Whether these uses hold on device data is open. The software "
            "has so far been evaluated only on simulated maps. Validation on exported device maps and "
            "calibrated phantoms is planned ", ("[validation study — to be completed]", P), ".")
    ms.para("For methodological research the package provides a complete, reproducible test bed. It includes "
            "the frozen protocol, the seeds, the independent forward models and five comparators on identical "
            "maps. The ablations are also included: oracle, white and non-parametric covariances, diagonal "
            "weighting, two-step GMM and Huber loss. New estimators can be compared by adding a function with "
            "the comparator signature (U, z, t, ROI) → (c, CI, ok). The weak-form machinery is not specific to "
            "elastography. build_bank, moments and propagate_cov apply to any linear evolution equation "
            "with one unknown coefficient. They require observations on a regular space–time grid with "
            "separable noise. The CUE implementation with many-moment variance can be reused for other "
            "weak-form identification problems. In such problems noise enters both sides of the moment "
            "equations [4–6,9].")
    ms.para(f"The cost per map (Table 4) is acceptable for offline analysis and for research use alongside a "
            f"device. The benchmarks also identify where to economise. The CUE stages grow faster than "
            "quadratically with ", ("M", "i"), ", so a coarser bank reduces the time substantially (Fig. 3a). "
            "The map resolution, in contrast, has little influence. The main limitations are the one-dimensional, locally homogeneous propagation "
            "model, the separable noise model and the assumed export grid; they are listed in docs/USAGE.md.")

    # ------------------------------------------------------------------ 5 conclusions
    ms.heading("5. Conclusions", 1)
    ms.para("CW-MWFE provides an installable and tested implementation of covariance-weighted multi-scale "
            "weak-form estimation of shear-wave speed with per-map sandwich and profile intervals. It comes "
            "with forward models, comparators and the scripts that reproduce the companion study. Kronecker-"
            "structured covariance propagation keeps the cost of the exact moment covariance small. The "
            f"whole pipeline processes a device-resolution map in about {total(F8) / 1e3:.1f} s with 8 threads "
            "on a desktop CPU. Planned work includes validation on exported device maps and phantoms and a "
            "public, archived release.")

    C.elsevier_declarations(ms, [
        "The code and the frozen parameters are part of the software repository ",
        ("[repository URL and Zenodo DOI — to be completed]", P), ". The repository also holds the raw "
        "simulation outputs of the companion study and the benchmark results reported here "
        "(papers/p3_software/results/)."])
    return ms


def word_count(docx_path):
    from docx import Document
    d = Document(docx_path)
    txt, on = [], False
    for p in d.paragraphs:
        if p.style.name.startswith("Heading"):
            if p.text.startswith("1. Motivation"):
                on = True
            if p.text.startswith("CRediT"):
                on = False
            continue
        if on and not p.text.startswith(("Fig. ", "Table ")):
            txt.append(p.text)
    return len(re.findall(r"\S+", " ".join(txt)))


if __name__ == "__main__":
    ms = C.build_numbered(body, REFS, OUT_DOCX)
    n_words = word_count(OUT_DOCX)
    print("main-text words (sections 1-5, excl. captions, tables, code metadata):", n_words)
    print("figures:", ms.fig_no, "tables:", ms.tab_no)
    print("crossref verified:", sum(x["ok"] for x in XREF), "/", len(XREF))
    json.dump(dict(words=n_words, figures=ms.fig_no, tables=ms.tab_no), open(os.path.join(RES, "build_stats.json"), "w"))
    if "--no-pdf" not in sys.argv:
        pdf = C.to_pdf(OUT_DOCX)
        print("pdf", pdf)
        print(C.pdf_pages_png(pdf, os.path.join(HERE, "pages"), dpi=70))
