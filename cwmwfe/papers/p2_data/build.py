"""P2 — Data in Brief data article. python papers/p2_data/build.py"""
import csv
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(ROOT, "papers"))
import common as C                                    # noqa: E402
import references as R0                               # noqa: E402  (manuscript/references.py)
from omml import cat, frac, paren, r, sub, sup, t     # noqa: E402

P = C.PENDING
DS, RES, FIG = (os.path.join(HERE, d) for d in ("dataset", "results", "figures"))
V = json.load(open(os.path.join(RES, "validation.json")))
PAR = json.load(open(os.path.join(DS, "simulation_parameters.json")))
META = list(csv.DictReader(open(os.path.join(DS, "metadata.csv"))))
EST = list(csv.DictReader(open(os.path.join(DS, "estimates.csv"))))
VER = json.load(open(os.path.join(ROOT, "results", "verification.json")))
kv_err = max(abs(d["cp_fdtd"] / d["cp_theory"] - 1) for d in VER["kv_phase_velocity"])
SIZE_MB = sum(os.path.getsize(os.path.join(DS, f)) for f in os.listdir(DS)) / 2 ** 20

# reference list: verified entries of manuscript/references.py plus two further Crossref-verified entries
_USE = [1, 2, 3, 36, 35, 11, 10, 6, 7, 8, 31, 9, 32, 27, 34, 41, 30, 28, 23, 17, 29, 19, 42, 40]
REFS = [R0.REFS[i - 1] for i in _USE] + [
    "Harris CR, Millman KJ, van der Walt SJ, Gommers R, Virtanen P, Cournapeau D, et al. Array programming "
    "with NumPy. Nature. 2020;585:357–362. doi:10.1038/s41586-020-2649-2.",
    "Wilkinson MD, Dumontier M, Aalbersberg IJ, Appleton G, Axton M, Baak A, et al. The FAIR Guiding "
    "Principles for scientific data management and stewardship. Sci Data. 2016;3:160018. "
    "doi:10.1038/sdata.2016.18.",
]
K = {old: k + 1 for k, old in enumerate(_USE)}
K["numpy"], K["fair"] = len(_USE) + 1, len(_USE) + 2


def c(*keys):
    return "[" + ",".join(str(K[k]) for k in keys) + "]"


N_EXP = {e: sum(1 for m in META if m["experiment"] == e) for e in ("E1_snr", "E2_noise", "E3_mismatch", "E5_speed5")}
ESTIMATORS = sorted({e["estimator"] for e in EST})
OUT = os.path.join(C.OUT_DIR, "P2_DataInBrief_TE_simulated_maps.docx")


def snr_row(tag, nk, s):
    d = V["snr"][f"{tag}|{nk}|{s}"]
    return f"{d['mean']:.2f} ({d['p05']:.2f}–{d['p95']:.2f})"


def body(cite):
    ms = C.new_ms(cite)
    C.front(ms, "Simulated transient-elastography shear-wave propagation maps with ground-truth speeds and "
                "the outputs of fourteen speed estimators",
            "Simulated transient-elastography benchmark data", "Data Article",
            ["Transient elastography", "Shear-wave speed", "Simulation", "Benchmark dataset",
             "Uncertainty quantification", "Correlated noise", "Time of flight"])
    ms.heading("Abstract", 1)
    ms.para(
        f"This article describes a dataset of {len(META)} simulated depth–time displacement maps (shear-wave "
        "propagation maps) of the type acquired in vibration-controlled transient elastography. Each map comes "
        "with its exact shear-wave speed and the outputs of fourteen speed estimators. The maps have 101 "
        "depths from 20 to 70 mm and 601 time samples from −10 to 90 ms at 6 kHz. They contain a 50 Hz "
        "single-period shear-wave pulse generated with four forward models that are independent of the "
        "estimators. These are an analytic plane wave, an analytic spherical wave with geometric spreading, "
        "and finite-difference solutions for a Kelvin–Voigt viscoelastic medium and a two-layer medium. "
        "Measurement noise came from a seeded separable Gaussian generator in five configurations: white, "
        "white with depth-increasing level, spatio-temporally correlated, correlated with impulsive "
        "outliers and corrupted frames, and oscillatory band-pass. Signal-to-noise ratios ranged from 5 to "
        "30 dB and speeds from 1 to 5 m/s, with 30 replicates per condition. For every map the dataset "
        "provides the noise-free field, the true and reference speeds, the noise configuration and seed. It "
        f"also provides {len(EST)} estimator records, each with the estimate, a 95 % confidence interval "
        "where the method provides one, a success flag and the runtime. The records come from peak, RANSAC, "
        "Radon-sum and cross-correlation time-of-flight, a phase-gradient estimator and weak-form "
        "generalised-method-of-moments estimators with their ablation variants. A technical validation shows "
        "that the stored estimates are reproduced from the stored maps (relative differences below 10",
        ("−6", "sup"), "). It also shows that the realised signal-to-noise ratios match their nominal values "
        "within 0.03 dB on average, and that the empirical noise autocorrelations follow their nominal forms. "
        "The data allow new speed estimators, interval estimators and quality criteria to be benchmarked "
        "against ground truth on exactly the same maps. They can also be used to train or test "
        "learning-based methods.", indent=False)
    ms.heading("Specifications table", 1)
    ms.table(["Item", "Description"], [
        ["Subject", "Biomedical Engineering; Signal Processing"],
        ["Specific subject area", "Shear-wave speed estimation in transient elastography; benchmarking of point "
                                  "and interval estimators against ground truth"],
        ["Type of data", "Simulated displacement maps (NumPy .npz arrays); tables (CSV); parameter file "
                         "(JSON); figures"],
        ["Data collection", "Numerical simulation in Python 3 with NumPy/SciPy: analytic and finite-difference "
                            "forward models, seeded Gaussian noise generator, and fourteen estimators applied to "
                            "every map"],
        ["Data source location", [("[Institution, city, country — to be completed]", P)]],
        ["Data accessibility", ["Repository name: ", ("[e.g. Zenodo — to be completed]", P),
                                "; Data identification number: ", ("[DOI — to be completed]", P),
                                "; Direct URL to data: ", ("[URL — to be completed]", P)]],
        ["Related research article", [("[Companion methods article on weak-form shear-wave speed estimation, "
                                       "in preparation — to be completed]", P)]],
    ], "Specifications table.", col_widths_cm=[4.0, 12.0], left_cols=(0, 1))
    ms.heading("1. Value of the data", 1)
    ms.bullets([
        "Ground truth is rarely available for transient-elastography acquisitions. These maps provide the "
        "exact speed of every acquisition, so bias, precision, failure rate and confidence-interval coverage "
        "of any estimator can be computed directly.",
        "All estimators were applied to exactly the same maps, so new methods can be compared with fourteen "
        "existing ones by paired analysis without re-implementing them.",
        "Noise is controlled and documented (structure, level, seed), including spatio-temporally correlated "
        "noise, outliers and oscillatory noise, which are known to affect time-of-flight estimates "
        f"{c(6, 7, 41)} but are rarely varied systematically.",
        "Model mismatch (geometric spreading, viscoelastic dispersion, layering) is included through forward "
        "models that are independent of the estimators. This avoids the ‘inverse crime’ of testing an "
        f"estimator on data generated by its own discretisation {c(28)}.",
        "Every map is regenerable bit-for-bit from its seed, and the noise-free fields are included, so "
        "users can add their own noise models or displacement-estimation stages.",
    ])
    ms.heading("2. Background", 1)
    ms.para(
        f"Vibration-controlled transient elastography measures liver stiffness from the speed of a 50 Hz shear "
        f"pulse tracked along an ultrasound beam {c(1, 36)} and is used for staging liver fibrosis "
        f"{c(2, 3)}. The speed is obtained from a depth–time displacement map by time-of-flight "
        f"{c(6, 7, 31, 9, 32)}, phase-velocity {c(27, 34)}, model-fitting {c(35, 11, 10)} or weak-form "
        f"{c(17)} estimators. Their reliability is usually assessed on phantoms {c(42)} or from the "
        f"dispersion of repeated clinical measurements {c(40)}. Neither approach provides the true speed of "
        f"an individual acquisition. Device-related error contributions were studied in {c(41)}. The present dataset was generated for a pre-specified simulation study "
        "comparing a covariance-weighted weak-form generalised-method-of-moments (GMM) estimator with "
        "time-of-flight benchmarks ", ("[companion article]", P), f"; GMM theory is given in {c(29, 19)}. It "
        f"is released as a reusable resource in line with the FAIR principles {c('fair')}.")
    ms.heading("3. Data description", 1)
    ms.para(
        f"The dataset ({SIZE_MB:.0f} MB) is organised as shown in Fig. 1 and Table 1. The displacement maps "
        "are stored per experiment in NumPy .npz files ", ("[numpy]".replace("[numpy]", c("numpy"))),
        ". Each file holds an array U of shape n × 101 × 601 (float32), the depth axis z_mm, the time axis "
        "t_ms and the identifier map_id of every map. The file metadata.csv has one row per map (Table 2) and "
        "links each map to its file and index; estimates.csv has one row per map and estimator (Table 3). "
        "The noise-free fields of all 21 combinations of forward model and speed are in clean_fields.npz "
        "(Fig. 2). All simulation settings are in simulation_parameters.json, including the parameters of "
        "the weak-form estimators frozen before the test run. Examples of noisy maps are shown in Fig. 3. "
        "A minimal loading script (NumPy only) and SHA-256 checksums are included.")
    ms.figure(os.path.join(FIG, "fig1_structure.png"),
              "Structure of the dataset. Four experiments (E1–E3 pre-specified; E5 added afterwards) are stored "
              "as separate map files; metadata.csv and estimates.csv link maps, ground truth and estimator "
              "outputs through map_id (the generator seed).", width_cm=15.5)
    ms.table(["File", "Content", "Maps"], [
        ["maps_E1_snr.npz", "Plane wave, noise N3, SNR 5/10/15/20/30 dB, c = 1/1.5/2/3/4 m/s", N_EXP["E1_snr"]],
        ["maps_E2_noise.npz", "Plane wave, noise N1/N2/N4/N5, 15 dB, five speeds", N_EXP["E2_noise"]],
        ["maps_E3_mismatch.npz", "Spherical, Kelvin–Voigt and two-layer media, N3, 15 dB, five speeds",
         N_EXP["E3_mismatch"]],
        ["maps_E5_speed5.npz", "Plane wave at 5 m/s, N3, 10/15/20 dB", N_EXP["E5_speed5"]],
        ["clean_fields.npz", "Noise-free fields u (4 models × 5 speeds + plane wave at 5 m/s)", "21 fields"],
        ["metadata.csv", "Ground truth and simulation settings, one row per map", len(META)],
        ["estimates.csv", "Estimator outputs, one row per map × estimator", f"{len(EST)} rows"],
        ["simulation_parameters.json", "Grid, ROI, source, noise parameters, seeds, frozen estimator settings", "–"],
        ["load_example.py, README.md, SHA256SUMS.txt", "Usage example, documentation, checksums", "–"],
    ], "Files of the dataset.", col_widths_cm=[4.6, 9.4, 2.0], left_cols=(0, 1))
    ms.table(["Column", "Type / unit", "Description"], [
        ["map_id", "integer", "Unique identifier; equals the seed of the noise generator"],
        ["experiment", "text", "E1_snr, E2_noise, E3_mismatch or E5_speed5"],
        ["file, index", "text, integer", "Map file and position of the map in its array U"],
        ["forward_model", "text", "plane, spherical, kv (Kelvin–Voigt) or layered"],
        ["noise_model", "text", "N1_white, N2_white_hetero, N3_corr_hetero, N4_corr_hetero_outliers, N5_oscillatory"],
        ["snr_db", "dB", "Nominal signal-to-noise ratio over the ROI (Eq. 4)"],
        ["c_true_m_s", "m/s", "Elastic speed parameter of the forward model (first layer for layered media)"],
        ["c_ref_m_s", "m/s", "Reference speed for error computation: c_true, except the 50 Hz phase velocity "
                             "(Kelvin–Voigt) and the travel-time-averaged speed over 25–65 mm (layered)"],
        ["replicate, seed", "integer", "Replicate number (0–29) and generator seed"],
    ], "Columns of metadata.csv.", col_widths_cm=[3.2, 2.6, 10.2], left_cols=(0, 2))
    est_desc = {
        "Peak-TOF": ("Time of flight", "Arrival time of the displacement maximum at each depth; ordinary least "
                                       "squares (OLS) line; interval from the slope standard error", c(6, 7)),
        "RANSAC-TOF": ("Time of flight", "As Peak-TOF with random-sample-consensus line fitting", c(8, 31)),
        "Radon-TOF": ("Time of flight", "Maximum of the displacement summed along linear trajectories; no "
                                        "interval", c(9)),
        "XCorr-TOF": ("Time of flight", "Delays from normalised cross-correlation with the ROI-centre trace "
                                        "(parabolic sub-sample refinement); OLS line and interval", c(6, 30)),
        "Phase-50Hz": ("Phase velocity", "Unwrapped phase of the 50 Hz Fourier coefficient versus depth; "
                                         "OLS slope and interval", c(27, 34)),
        "W1-CUE": ("Weak-form GMM", "First-order wave equation, continuous-updating GMM, many-moment "
                                    "sandwich interval (proposed estimator of the companion article)", c(17, 19)),
        "W2-CUE": ("Weak-form GMM", "As W1-CUE for the second-order wave equation", c(17, 19)),
        "W1-UW, W2-UW": ("Ablation", "Unweighted (identity-weighted) weak-form estimator; no interval", ""),
        "W1-CW2S": ("Ablation", "Two-step covariance-weighted GMM instead of continuous updating", c(29)),
        "W1-CUE-diag": ("Ablation", "Diagonal weighting; interval assuming independent moments", ""),
        "W1-CUE-Huber": ("Ablation*", "Huber loss on whitened moments; no interval", ""),
        "W1-CUE-oracle": ("Ablation*", "True (generator) noise covariance instead of the estimated one", ""),
        "W1-CUE-whiteCov": ("Ablation*", "Noise covariance assumed white", ""),
        "W1-CUE-nonparCov": ("Ablation*", "Non-parametric (tapered empirical) noise covariance; no interval", c(23)),
    }
    ms.table(["Estimator", "Family", "Principle", "Ref."],
             [[k, v[0], v[1], v[2]] for k, v in est_desc.items()],
             "Estimators in estimates.csv. Columns: c_hat (m/s), ci_lo and ci_hi (95 % interval, empty if not "
             "provided), ok (1 if the estimator reported success), runtime_ms (single-thread wall time).",
             col_widths_cm=[3.2, 2.6, 8.8, 1.4], left_cols=(0, 2),
             notes=["* Available for E2 and for E1 at 5, 10 and 20 dB (1050 maps); all other estimators are "
                    f"available for all {len(META)} maps. Runtimes are reported for the main estimators only."])
    ms.figure(os.path.join(FIG, "fig2_clean_fields.png"),
              "Noise-free fields at c = 2 m/s for the four forward models (clean_fields.npz). The spherical "
              "field decays with depth (geometric spreading); the Kelvin–Voigt field is dispersed and "
              "attenuated; the two-layer field changes slope at 45 mm and produces a weak reflection.", width_cm=16)
    ms.figure(os.path.join(FIG, "fig3_noise_examples.png"),
              "Stored maps for noise models N1–N5 (replicate 0 of the 2 m/s plane-wave field at 15 dB).",
              width_cm=16)
    ms.heading("4. Experimental design, materials and methods", 1)
    ms.heading("4.1. Grid, source and forward models", 2)
    ms.para(
        "All maps share a depth grid of 20–70 mm in 0.5 mm steps and a time grid of −10 to 90 ms sampled "
        "at 6 kHz. The 10 ms before excitation provide a noise-only baseline. The region of "
        "interest (ROI) for estimation is 25–65 mm × 0–90 ms. The source is a single-period sinusoid at "
        "50 Hz, s(τ) = sin(2π f τ) for 0 ≤ τ ≤ 1/f and zero otherwise. The plane-wave field is the exact "
        "d’Alembert solution", keep_next=True)
    ms.equation(cat(r("u"), paren(cat(r("z"), t(","), r("t"))), t(" = "), r("s"),
                    paren(cat(r("t"), t(" − "), frac(r("z"), r("c"))))))
    ms.para(
        "and the spherical field is s(t − r/c)(25 + d)/r with r = z + d and d = 10 mm, which adds geometric "
        "spreading. The viscoelastic and layered fields were computed with a one-dimensional finite-difference "
        "time-domain (FDTD) solver of", keep_next=True)
    ms.equation(cat(sub(r("u"), r("tt")), t(" = "), frac(r("∂"), cat(r("∂"), r("z"))),
                    paren(cat(sup(r("c"), t("2")), paren(r("z")), sub(r("u"), r("z")))), t(" + "), r("η"),
                    sub(r("u"), r("zzt")), t(",")))
    ms.para(
        f"with η = {PAR['kv_eta_mm2_per_ms']:g} mm", ("2", "sup"), "/ms for the Kelvin–Voigt medium and, for "
        f"the layered medium, η = 0 and a speed that increases by a factor {PAR['layered']['ratio']:g} below "
        f"{PAR['layered']['z_interface_mm']:g} mm. The solver uses a 0.1–0.2 mm grid with the source imposed "
        "at z = 0 and a far boundary beyond the reach of reflections. Its output was resampled onto the "
        f"export grid. In implementation checks, the elastic FDTD solution differed from the analytic plane "
        f"wave by at most {VER['fdtd_vs_analytic'][0]['max_abs_err']:.3f} (1 m/s) and "
        f"{VER['fdtd_vs_analytic'][1]['max_abs_err']:.3f} (4 m/s) of the unit source amplitude. The "
        f"Kelvin–Voigt phase velocity measured on the FDTD solution matched theory to within "
        f"{kv_err:.0e} relative difference. The "
        "reference speed of the Kelvin–Voigt maps is the theoretical phase velocity at 50 Hz, ", keep_next=False)
    ms.equation(cat(sub(r("c"), r("ref")), t(" = "), frac(r("ω"), cat(t("Re "), r("k"))), t(",   "), r("k"),
                    t(" = "), frac(r("ω"), cat(t("√"), paren(cat(sup(sub(r("c"), t("0")), t("2")), t(" + i"),
                                                                  r("ωη"))))), t(",")))
    ms.para("and that of the layered maps is the travel-time-averaged speed across the ROI.", indent=False)
    ms.heading("4.2. Noise models and signal-to-noise ratio", 2)
    ms.para(
        "Noise was drawn from a separable Gaussian model E = diag(s) F", ("z", "sub"), " W F", ("t", "sub"),
        ("⊤", "sup"), ", where W is white standard normal. The matrices F", ("z", "sub"), " and F", ("t", "sub"),
        " are row-normalised Gaussian smoothing matrices with widths σ", ("z", "sub"), " and σ", ("t", "sub"),
        " (in samples), optionally cosine-modulated with period p", ("t", "sub"),
        ". The scale s(z) increases exponentially with depth by a factor ρ over the map. N4 adds impulsive "
        "outliers to a fraction of samples and two corrupted frames (Table 4). The noise level was set so "
        "that the signal-to-noise ratio over the ROI equals the nominal value,", keep_next=True)
    ms.equation(cat(t("SNR = 20 "), sub(t("log"), t("10")),
                    frac(cat(sub(t("max"), t("ROI")), t("|"), r("u"), t("|")),
                         cat(sub(r("σ"), t("ROI"))))))
    ms.para(
        "where σ", ("ROI", "sub"), " is the root-mean-square noise standard deviation over the ROI. After "
        "noise was added, the median of the baseline (t < 0) was subtracted from each depth, as in the "
        "processing applied before estimation; the stored maps include this step.", indent=False)
    nm = PAR["noise_models"]

    def g(k, key, default="0"):
        v = nm[k].get(key)
        return default if v in (None, 0, 0.0) else f"{v:g}" if isinstance(v, (int, float)) else str(v)
    ms.table(["Model", "σz (samples)", "σt (samples)", "ρ", "pt (samples)", "Outliers / frames"], [
        ["N1 white", g("N1_white", "sigma_z"), g("N1_white", "sigma_t"), g("N1_white", "depth_ratio", "1"), "–", "–"],
        ["N2 white, depth-varying", "0", "0", g("N2_white_hetero", "depth_ratio"), "–", "–"],
        ["N3 correlated", g("N3_corr_hetero", "sigma_z"), g("N3_corr_hetero", "sigma_t"),
         g("N3_corr_hetero", "depth_ratio"), "–", "–"],
        ["N4 correlated + outliers", g("N4_corr_hetero_outliers", "sigma_z"), g("N4_corr_hetero_outliers", "sigma_t"),
         g("N4_corr_hetero_outliers", "depth_ratio"), "–",
         "0.2 % samples ± (2–5)× peak; 2 frames, s.d. 0.5× peak"],
        ["N5 oscillatory", g("N5_oscillatory", "sigma_z"), g("N5_oscillatory", "sigma_t"),
         g("N5_oscillatory", "depth_ratio"), g("N5_oscillatory", "period_t"), "–"],
    ], "Noise-model parameters (one depth sample = 0.5 mm, one time sample = 1/6 ms).",
        col_widths_cm=[3.8, 1.9, 1.9, 1.0, 1.9, 5.5])
    ms.heading("4.3. Experimental design and seeds", 2)
    ms.para(
        f"Experiment E1 varied the SNR, E2 the noise model and E3 the forward model. Each combination was "
        f"crossed with five speeds (1, 1.5, 2, 3 and 4 m/s) and replicated 30 times, giving {N_EXP['E1_snr']}, "
        f"{N_EXP['E2_noise']} and {N_EXP['E3_mismatch']} maps (Table 1). These experiments were specified "
        "and their estimator settings frozen before any test map was generated ", ("[companion article]", P),
        f". Experiment E5 ({N_EXP['E5_speed5']} maps at 5 m/s, the upper end of the clinical range) was "
        "added afterwards. Seeds are 1,000,000 + k for E1–E3 (k enumerating conditions and replicates) and "
        "3,000,000 + 100·SNR + replicate for E5. Seeds below 10", ("6", "sup"), " and above 2·10", ("7", "sup"),
        " were reserved for the design stage and are not part of the dataset. All computations used Python "
        f"with NumPy {c('numpy')} and SciPy.")
    ms.heading("4.4. Estimators", 2)
    ms.para(
        "The estimators of Table 3 were applied to each map with the ROI given above and a common speed "
        "search range of 0.5–6 m/s. Time-of-flight and phase estimators fit a straight line to arrival time "
        "or phase versus depth by ordinary least squares. They report a 95 % interval from the slope standard "
        "error mapped to speed; Radon-sum TOF provides no interval. The weak-form estimators integrate the "
        "map against a bank of 765 compactly supported test functions and estimate a Matérn noise covariance "
        f"from the baseline {c(23)}. This covariance is propagated to the moments, and the speed is obtained "
        f"by continuous-updating GMM {c(19)}; details are given in the companion article. The estimates are stored as computed, "
        "without removing failures; ok = 0 marks failures reported by the estimator (e.g. a speed at the "
        "boundary of the search range). Runtimes are single-thread wall times on a workstation and are "
        "indicative only.")
    ms.heading("4.5. Technical validation", 2)
    rg = V["regen"]
    ms.para(
        f"Reproducibility. All {len(META)} maps were regenerated from their seeds and stored in single "
        "precision. Peak-TOF and XCorr-TOF were recomputed on the stored float32 maps and compared with the "
        f"estimates computed during the original double-precision run. All {rg['Peak-TOF']['n']} pairs agreed "
        f"to a relative difference below 10", ("−6", "sup"), f" (maximum {rg['Peak-TOF']['max_rel_diff']:.1e} "
        f"for Peak-TOF and {rg['XCorr-TOF']['max_rel_diff']:.1e} for XCorr-TOF).")
    ms.para(
        "Signal-to-noise ratio. For each map the generator noise was re-drawn and the realised SNR computed "
        "with Eq. (4) (Fig. 4a, Table 5). The realised SNR of the generator output equalled the nominal value "
        "to within 0.03 dB on average for N1–N3 and N5. For N4 it is about 2.7 dB lower because the impulsive "
        "outliers and corrupted frames are added on top of the Gaussian component to which the nominal level "
        "refers. The stored maps have a lower effective SNR, by about 0.1 dB for white and 1 dB for correlated "
        "noise. This is because subtracting the baseline median adds a depth-wise constant whose variance is "
        "larger when the noise is correlated in time. Users requiring the nominal SNR can regenerate the maps "
        "without this step.")
    ms.table(["Noise", "Nominal (dB)", "Generator output, mean (5th–95th pct)", "Stored map, mean (5th–95th pct)"],
             [[nk.split("_")[0], s, snr_row("raw", nk, s), snr_row("stored", nk, s)]
              for nk, s in [("N1_white", 15), ("N2_white_hetero", 15), ("N3_corr_hetero", 5), ("N3_corr_hetero", 10),
                            ("N3_corr_hetero", 15), ("N3_corr_hetero", 20), ("N3_corr_hetero", 30),
                            ("N4_corr_hetero_outliers", 15), ("N5_oscillatory", 15)]],
             "Realised signal-to-noise ratio (dB) of all maps by noise model and nominal SNR.",
             col_widths_cm=[2.0, 2.4, 5.8, 5.8])
    cr = V["corr"]
    ms.para(
        "Noise correlation. The empirical temporal and depth autocorrelations of the generator noise were "
        f"averaged over {cr['N3_corr_hetero']['n_maps']} maps per model after removing each trace’s mean "
        "and scale. They follow the nominal autocorrelations implied by F", ("z", "sub"), " and F", ("t", "sub"),
        " (Fig. 4b,c), including the negative lobes of the oscillatory model N5. Small negative deviations at "
        "large lags are the expected bias of mean-removed sample autocorrelations.")
    ms.figure(os.path.join(FIG, "fig4_validation.png"),
              "Technical validation. (a) Realised versus nominal SNR for noise N3 (mean and 5th–95th "
              "percentiles); dashed line, identity. (b) Temporal and (c) depth autocorrelation of the generator "
              "noise, nominal (lines) and empirical (circles). N3 and N5 share the same depth correlation, so "
              "their depth curves overlap.", width_cm=16)
    ms.para(
        "Content of the estimator records. Fig. 5 illustrates how the records can be used. It shows the "
        "estimates and 95 % intervals of three estimators for the 30 replicates of one condition; intervals "
        "that contain the true speed are highlighted. Coverage, bias, root-mean-square error and failure rate of any "
        "estimator follow directly from estimates.csv and metadata.csv by joining on map_id.")
    ms.figure(os.path.join(FIG, "fig5_records.png"),
              "Example of the estimator records: estimates (circles) and 95 % intervals for the 30 replicates of "
              "the plane wave at 2 m/s with noise N4 (E2). Coloured, the interval contains the true speed "
              "(dashed line); grey, it does not.", width_cm=16)
    ms.heading("5. Limitations", 1)
    ms.bullets([
        "The maps are one-dimensional along the beam axis. Diffraction, near-field effects of the piston "
        "source, beam misalignment and shear-wave guiding are not modelled.",
        "Noise was added directly to the displacement; ultrasound radio-frequency signals and speckle "
        "tracking were not simulated. Tracking-specific artefacts (peak hopping, decorrelation "
        "bias) are therefore represented only through the generic noise models.",
        "The source is an idealised single-period 50 Hz sinusoid with unit amplitude. Displacements are "
        "normalised, and the sampling grid is an assumed export format rather than the specification of a "
        "particular commercial system.",
        "Ablation variants marked * in Table 3 are available for a subset of maps, and E5 was added after the "
        "pre-specified experiments.",
        "Maps are stored in single precision. Recomputed estimates agree with the stored ones to better than "
        "10⁻⁶ relative difference for the two estimators checked.",
    ])
    ms.heading("6. Ethics statement", 1)
    ms.para("The data were generated entirely by numerical simulation. No human subjects, animal experiments "
            "or data from social media platforms were involved.", indent=False)
    C.elsevier_declarations(ms, ["The data described in this article are openly available in ",
                                 ("[repository name, DOI and licence (CC BY 4.0 proposed) — to be completed]", P),
                                 ". The code used to generate and validate the data is available at ",
                                 ("[code repository and DOI — to be completed]", P), "."])
    return ms


if __name__ == "__main__":
    C.build_numbered(body, REFS, OUT)
    C.to_pdf(OUT)
