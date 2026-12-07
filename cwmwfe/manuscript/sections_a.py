"""Front matter, Introduction, Theory, Methods."""
from omml import (b, cat, frac, func, hat, integral2, limfunc, paren, r, sqrt, sub, subsup, summ, sup, t)

PENDING = "pending"


def th():
    return r("θ")


def phi_d(d):
    return sub(r("φ"), cat(r("m"), t(","), r(d)))


def front_matter(ms, V):
    d = ms.doc
    p = ms.para(("Covariance-weighted multi-scale weak-form estimation of shear-wave speed from "
                 "transient-elastography displacement maps", "b"), align="center", indent=False)
    for run in p.runs:
        run.font.size = ms.doc.styles["Heading 1"].font.size
    ms.para(("Running title: ", "b"), "Weak-form GMM shear-wave speed estimation", align="center", indent=False)
    ms.para(("[Author names — to be completed]", PENDING), align="center", indent=False)
    ms.para(("[Affiliations — to be completed]", PENDING), align="center", indent=False)
    ms.para(("Corresponding author: ", "b"), ("[name, postal address, e-mail — to be completed]", PENDING),
            align="center", indent=False)


def highlights(ms, H):
    ms.heading("Highlights", 1)
    ms.bullets(H)


def introduction(ms):
    ms.heading("1. Introduction", 1)
    ms.para(
        "Vibration-controlled transient elastography (VCTE) is an established non-invasive method for "
        "staging liver fibrosis [1]. It is included in current clinical practice guidelines [2–4]. A "
        "vibrator mounted on an ultrasound transducer applies a low-frequency mechanical pulse at the "
        "skin [36]. The axial displacement induced by the resulting shear wave is tracked along the "
        "ultrasound beam with pulse–echo correlation. The displacements are arranged as a depth–time map "
        "(the shear-wave propagation map, SWPM) from which an effective shear-wave speed ",
        ("c", "i"), " is estimated. Under the assumptions of a homogeneous, isotropic, incompressible and "
        "linearly elastic medium, ", ("c", "i"), " is converted to an apparent Young’s modulus ",
        ("E", "i"), " ≈ 3", ("ρc", "i"), ("2", "sup"),
        " [1,5]. The reliability of the reported stiffness therefore depends directly on how the speed "
        "is extracted from a noisy, filtered and model-imperfect displacement map.")
    ms.para(
        "Most estimators in clinical and research use are time-of-flight (TOF) methods. They identify an "
        "arrival time at each depth from a waveform feature (peak, zero crossing or cross-correlation "
        "lag). The speed is then obtained as the inverse slope of a straight line fitted to arrival time "
        "versus depth [6,7]. Robust variants down-weight corrupted depths. Some use consensus fitting "
        "such as RANSAC [8,31]; others maximise the displacement summed along candidate trajectories "
        "(Radon-sum TOF) [9]. Refined arrival-time searches [33] and Fourier-domain shift matching [32] "
        "improve robustness further. The latter exploits the travelling-wave structure of the "
        "one-dimensional wave equation. Phase-velocity methods instead estimate the speed from the "
        "phase of a single frequency component along the propagation path [27,34]. For transient "
        "elastography specifically, Catheline et al. [35] posed the estimation of speed and viscosity as "
        "a one-dimensional inverse problem. Klein et al. [10] accounted for pulse spreading when "
        "identifying arrival times. Audière et al. [11] formulated a maximum-likelihood estimator "
        "that fits a Green’s-function propagation model to the whole map, including depth-dependent "
        "attenuation and time delay. Inverse elastodynamic formulations reconstruct speed or modulus "
        "from the wave equation itself [12–14]. Direct algebraic inversion of the differential equation "
        "requires second derivatives of measured data and is therefore highly noise-sensitive [15]. "
        "This motivated variational and finite-element formulations that transfer derivatives onto "
        "test functions [13,14,37–39].")
    ms.para(
        "These estimators differ in robustness, but they share one limitation: none reports a calibrated "
        "uncertainty for an individual acquisition. The reliability of VCTE is instead judged from the "
        "dispersion of repeated measurements, for example the ratio of interquartile range to median "
        "over ten acquisitions [40]. Bias and variance arising from the device itself have been "
        "analysed separately [41]. An estimator that returns both a speed and a valid confidence "
        "interval from a single map would allow unreliable acquisitions to be identified directly.")
    ms.para(
        "Weak-form estimation has recently been developed systematically in data-driven system "
        "identification [16–18]. There, integrating a model residual against families of compactly "
        "supported test functions yields linear moment equations in the unknown parameters, without "
        "differentiating noisy data. Two statistical features of these moment equations are central to the "
        "present work. First, moments computed from overlapping test-function supports share the same "
        "measurement noise and are strongly correlated. Second, the noise enters both sides of every "
        "moment equation, so that the problem is one of errors in variables. In econometrics, the case of "
        "many such moment conditions with an estimated weighting matrix is well studied. In that setting "
        "the usual two-step generalised method of moments (GMM) estimator is biased towards the "
        "probability limit of the noise-only regression. The continuous-updating estimator (CUE) of "
        "Hansen, Heaton and Yaron is far less affected [19–22]. Bortz and co-workers showed for ordinary "
        "differential equations that accounting for the covariance of weak-form residuals substantially "
        "improves parameter estimates [18]. We are not aware of GMM-type estimators in elastography. Nor, "
        "to our knowledge, have the covariance of overlapping weak-form moments and its effect on bias "
        "and uncertainty been examined for shear-wave speed estimation from elastography displacement "
        "maps. The appropriate estimator in the many-moment regime has likewise not been studied for this "
        "problem.")
    ms.para(
        "This paper develops and evaluates a covariance-weighted multi-scale weak-form estimator "
        "(CW-MWFE) for the effective shear-wave speed in a selected depth–time region of interest "
        "(ROI) of a single VCTE displacement map. The contributions are fivefold. First, we derive "
        "first- and second-order weak forms of the one-dimensional propagation model with a multi-scale "
        "bank of separable compact-support test functions. We also state a smoothness requirement on the "
        "test functions that removes a large quadrature bias present in the often-used C", ("2", "sup"),
        " construction. Second, we give an exact, Kronecker-structured propagation of a separable "
        "displacement-noise covariance to the moment covariance. Third, we estimate that noise covariance "
        "from the pre-excitation segment with an offset-free, outlier-robust method based on variograms "
        "and a fitted Matérn correlation model [23,24]. Fourth, we use the continuous-updating GMM "
        "estimator with a many-moment variance and a distance-type confidence interval for each map, "
        "together with a Huber-robust variant. Fifth, we report a pre-specified simulation study with an "
        "independent forward solver, five noise models and three forms of model mismatch. The noise "
        "models include outliers and a noise correlation outside the assumed family. The estimator is "
        "compared with five benchmark estimators, three planned in advance and two added after the "
        "frozen test run. Post-hoc sensitivity and speed-range analyses are included, together with a "
        "protocol for validation on calibrated phantoms and on displacement maps exported from a "
        "commercial VCTE system (iLivTouch FT100). We do "
        "not claim novelty for weak formulations, multi-scale processing or map-domain inversion as "
        "such. The contribution is the statistical treatment of many correlated weak-form moments for "
        "this problem, and its evaluation.")


def theory(ms):
    ms.heading("2. Theory", 1)
    ms.para(f"The notation is summarised in Table {ms.tab_no + 1}.", indent=False)
    ms.table(["Symbol", "Meaning"], [
        ["U, u, ε", "Measured depth–time map, noise-free displacement field, measurement error"],
        ["zᵢ, tⱼ; Nz, Nt", "Depth and time samples; numbers of depth and time samples"],
        ["c", "Effective shear-wave speed (m/s)"],
        ["θ", "Linear parameter of the weak form: θ = −c (first order, W1) or θ = c² (second order, W2)"],
        ["φₘ, ψ, q", ["Test function m, one-dimensional bump profile ψ(s) = (1 − s²)", ("q", "sup"), ", smoothness order"]],
        ["hz, ht; M", "Depth and time half-widths of the test functions; number of moments"],
        ["Aₘ, Bₘ; A, B", "Weak-form moments (map integrated against derivatives of φₘ) and their M-vectors"],
        ["g(θ)", "Moment residual B − θA"],
        [["Σ(θ); Σ", ("AA", "sub"), ", Σ", ("AB", "sub"), ", Σ", ("BB", "sub")], "Covariance of g(θ) and its blocks"],
        ["Cz, Ct", "Depth and time covariance of the displacement noise (separable model)"],
        ["Pz⁽ᵈ⁾, Pt⁽ᵈ⁾", "d-th derivatives of the depth and time test functions times quadrature weights"],
        ["ν, ℓ", "Smoothness and range of the Matérn correlation function"],
        ["λ; W", "Shrinkage intensity of the moment correlation; GMM weighting matrix"],
    ], "Notation.", col_widths_cm=[4.2, 11.8], left_cols=(0, 1))
    ms.heading("2.1. Data model", 2)
    ms.para("Let ", ("U", "i"), " be the ", ("N", "i"), ("z", "sub"), " × ", ("N", "i"), ("t", "sub"),
            " matrix of displacements exported by the device, with calibrated depths ", ("z", "i"),
            ("i", "sub"), " and times ", ("t", "i"), ("j", "sub"), ":", keep_next=True)
    ms.equation(cat(sub(r("U"), r("ij")), t(" = "), r("u"), paren(cat(sub(r("z"), r("i")), t(", "), sub(r("t"), r("j")))),
                    t(" + "), sub(r("ε"), r("ij")), t(",")))
    ms.para("where ", ("u", "i"), " is the noise-free displacement field and ", ("ε", "i"),
            " the measurement and processing error. The input must contain physical displacements (or a "
            "quantity linearly related to them), not a colour-coded rendering. Within a locally homogeneous "
            "ROI and for a dominant propagation direction along the beam, the outgoing transient shear "
            "wave satisfies the one-way (first-order) and the two-way (second-order) equations",
            keep_next=True)
    ms.equation(cat(sub(r("∂"), r("t")), r("u"), t(" + "), r("c"), t(" "), sub(r("∂"), r("z")), r("u"),
                    t(" = 0,       "), subsup(r("∂"), r("t"), t("2")), r("u"), t(" − "), sup(r("c"), t("2")),
                    subsup(r("∂"), r("z"), t("2")), r("u"), t(" = 0.")))
    ms.para("Every solution of the first equation solves the second; the second also admits a wave "
            "travelling towards the transducer (e.g. a reflection) and is therefore less restrictive. "
            "Neither model contains geometric spreading, attenuation or dispersion; the consequences of "
            "these omissions are quantified in Section 4.6.")

    ms.heading("2.2. Weak-form moment equations", 2)
    ms.para("Let ", ("φ", "i"), ("m", "sub"), " be a smooth test function whose support ",
            ("Ω", "i"), ("m", "sub"), " lies inside the ROI and which vanishes, with its first derivatives, "
            "on ∂", ("Ω", "i"), ("m", "sub"), ". Multiplying the first-order equation by ", ("φ", "i"),
            ("m", "sub"), " and integrating by parts once gives", keep_next=True)
    ms.equation(cat(integral2(cat(r("u"), paren(cat(phi_d("t"), t(" + "), r("c"), t(" "), phi_d("z")))),
                              sub(r("Ω"), r("m"))), t(" d"), r("z"), t(" d"), r("t"), t(" = 0"),
                    t("   ⇒   "), sub(r("B"), r("m")), t(" − "), th(), t(" "), sub(r("A"), r("m")), t(" = 0,")))
    ms.para("with ", ("A", "i"), ("m", "sub"), " = ∬", ("u φ", "i"), ("m,z", "sub"), " d", ("z", "i"), " d",
            ("t", "i"), ", ", ("B", "i"), ("m", "sub"), " = ∬", ("u φ", "i"), ("m,t", "sub"), " d", ("z", "i"),
            " d", ("t", "i"), " and ", ("θ", "i"), " = −", ("c", "i"),
            ". Integrating the second-order equation by parts twice gives the same linear form with ",
            ("A", "i"), ("m", "sub"), " = ∬", ("u φ", "i"), ("m,zz", "sub"), ", ", ("B", "i"), ("m", "sub"),
            " = ∬", ("u φ", "i"), ("m,tt", "sub"), " and ", ("θ", "i"), " = ", ("c", "i"), ("2", "sup"),
            ". In both cases all derivatives fall on the analytic test function; the measured map is only "
            "integrated. We refer to the two variants as first-order (W1) and second-order (W2) CW-MWFE. "
            "With depth in mm and time in ms, ", ("c", "i"), " is obtained directly in m/s.")

    ms.heading("2.3. Multi-scale test-function bank and quadrature", 2)
    ms.para("We use separable test functions built from a compactly supported polynomial bump,",
            keep_next=True)
    ms.equation(cat(sub(r("φ"), r("m")), paren(cat(r("z"), t(","), r("t"))), t(" = "),
                    r("ψ"), paren(frac(cat(r("z"), t(" − "), sub(r("z"), r("m"))), sub(r("h"), r("z")))),
                    t(" "), r("ψ"), paren(frac(cat(r("t"), t(" − "), sub(r("t"), r("m"))), sub(r("h"), r("t")))),
                    t(",     "), r("ψ"), paren(r("s")), t(" = "), sup(paren(cat(t("1 − "), sup(r("s"), t("2")))), r("q")),
                    t("  for |"), r("s"), t("| < 1,  0 otherwise.")))
    ms.para("Centres ", ("z", "i"), ("m", "sub"), ", ", ("t", "i"), ("m", "sub"),
            " are placed on a regular grid with spacing equal to the half-width, so that neighbouring "
            "supports overlap by 50 %. All combinations of the depth half-widths ", ("h", "i"),
            ("z", "sub"), " ∈ {4, 7, 12} mm and time half-widths ", ("h", "i"), ("t", "sub"),
            " ∈ {3, 6, 10} ms are used. Because the functions are separable, all moments are obtained "
            "from two small matrix products,", keep_next=True)
    ms.equation(cat(b("A"), t(" = "), t("sel"), paren(cat(subsup(b("P"), r("z"), cat(paren(r("a")), t("⊤"))), b("U"),
                    t(" "), subsup(b("P"), r("t"), paren(r("a′"))))), t(",     "),
                    b("B"), t(" = "), t("sel"), paren(cat(subsup(b("P"), r("z"), cat(paren(r("b")), t("⊤"))), b("U"),
                    t(" "), subsup(b("P"), r("t"), paren(r("b′")))))))
    ms.para("where the columns of ", ("P", "b"), ("z", "sub"), ("(d)", "sup"), " (", ("P", "b"), ("t", "sub"),
            ("(d)", "sup"), ") contain the ", ("d", "i"), "-th derivative of each depth (time) function "
            "multiplied by trapezoidal quadrature weights. The derivative orders (", ("a", "i"), ", ",
            ("a′", "i"), ", ", ("b", "i"), ", ", ("b′", "i"), ") follow from the weak form, and sel(·) "
            "stacks the entries into an ", ("M", "i"), "-vector. The trapezoidal rule is accurate only if "
            "the integrand is smooth at the support boundary; ψ is C", ("q−1", "sup"),
            ". Section 4.1 shows that the C", ("2", "sup"), " choice ", ("q", "i"),
            " = 3 produces a large, speed-dependent bias on realistic sampling grids, whereas ", ("q", "i"),
            " = 6 is effectively exact. We therefore use ", ("q", "i"), " = 6.")

    ms.heading("2.4. Exact covariance of the moments", 2)
    ms.para("Write the moment residual and its covariance as", keep_next=True)
    ms.equation(cat(b("g"), paren(th()), t(" = "), b("B"), t(" − "), th(), b("A"), t(",     "),
                    b("Σ"), paren(th()), t(" = "), sub(b("Σ"), r("BB")), t(" − "), th(),
                    paren(cat(sub(b("Σ"), r("AB")), t(" + "), sub(b("Σ"), r("BA")))), t(" + "),
                    sup(th(), t("2")), sub(b("Σ"), r("AA")), t(".")))
    ms.para("If the displacement noise is separable, Cov(", ("ε", "i"), ("ij", "sub"), ", ", ("ε", "i"),
            ("kl", "sub"), ") = [", ("C", "b"), ("z", "sub"), "]", ("ik", "sub"), " [", ("C", "b"),
            ("t", "sub"), "]", ("jl", "sub"), ", then for any two moment types ", ("X", "i"), ", ",
            ("Y", "i"), " ∈ {", ("A", "i"), ", ", ("B", "i"), "} with depth-function indices ",
            ("k", "i"), ("m", "sub"), " and time-function indices ", ("l", "i"), ("m", "sub"), ",",
            keep_next=True)
    ms.equation(cat(t("Cov"), paren(cat(sub(r("X"), r("m")), t(", "), sub(r("Y"), r("n")))), t(" = "),
                    sub(paren(cat(subsup(b("P"), r("z"), cat(r("X"), t("⊤"))), sub(b("C"), r("z")),
                                  subsup(b("P"), r("z"), r("Y"))), "[", "]"), cat(sub(r("k"), r("m")), sub(r("k"), r("n")))),
                    t(" "), sub(paren(cat(subsup(b("P"), r("t"), cat(r("X"), t("⊤"))), sub(b("C"), r("t")),
                                          subsup(b("P"), r("t"), r("Y"))), "[", "]"), cat(sub(r("l"), r("m")), sub(r("l"), r("n")))),
                    t(".")))
    ms.para("Equation (7) is exact for any separable covariance and costs only Gram products of the small "
            "1-D test-function matrices, so the full ", ("M", "i"), " × ", ("M", "i"),
            " covariance is available for every map. It shows explicitly that moments with overlapping "
            "supports are correlated, and that the correlation depends on the noise correlation in depth and "
            "time. Heteroscedasticity in depth is represented by ", ("C", "b"), ("z", "sub"), " = ",
            ("S R", "b"), ("z", "sub"), ("S", "b"), ", with ", ("S", "b"),
            " the diagonal matrix of depth-wise noise standard deviations.")

    ms.heading("2.5. Estimation of the noise covariance", 2)
    ms.para("The noise covariance is estimated from the pre-excitation segment of the same map (10 ms in "
            "the simulations). Short, strongly correlated records make centring-based estimators biased, "
            "because centring removes a substantial fraction of the variance. The estimator is therefore "
            "built only from differences, which are also insensitive to static per-depth offsets. Depth-wise "
            "variances are "
            "estimated from the lag-", ("K", "i"), " difference ", ("D", "i"), ("i", "sub"), "(", ("t", "i"),
            ") = ", ("U", "i"), ("i", "sub"), "(", ("t", "i"), " + ", ("K", "i"), ") − ", ("U", "i"),
            ("i", "sub"), "(", ("t", "i"), "), with ", ("K", "i"),
            " equal to half the baseline length. The estimate is a winsorised mean square, smoothed across "
            "depth by a quadratic fit. Correlations in time and in depth are estimated from median-based robust "
            "variograms of the standardised data [24],", keep_next=True)
    ms.equation(cat(hat(r("γ")), paren(r("k")), t(" = "), frac(t("1"), t("2")),
                    sup(paren(cat(t("1.4826 · med"), t(" |"), sub(r("x"), cat(r("j"), t("+"), r("k"))), t(" − "),
                                  sub(r("x"), r("j")), t("|"))), t("2")),
                    t(",     "), hat(r("ρ")), paren(r("k")), t(" = 1 − "), hat(r("γ")), paren(r("k")), t(",")))
    ms.para("to which a Matérn correlation function with smoothness ν ∈ {1/2, 3/2, 5/2, ∞} and range ℓ is "
            "fitted by least squares [23]. The parametric fit is essential, because the covariance is inverted "
            "in dimension ", ("M", "i"), " ≈ 10", ("3", "sup"),
            ". A non-parametric (tapered) correlation estimate from a 60-sample record contains sampling "
            "noise in weakly determined directions, and the inversion strongly amplifies this noise "
            "(Section 4.3). The resulting moment covariance is regularised by shrinking its correlation "
            "matrix towards the identity [25],", keep_next=True)
    ms.equation(cat(sub(b("Σ"), r("λ")), paren(th()), t(" = "), paren(cat(t("1 − "), r("λ"))), b("Σ"),
                    paren(th()), t(" + "), r("λ"), t(" diag"), paren(cat(b("Σ"), paren(th()))), t(",")))
    ms.para("which keeps the variances and bounds the condition number; λ = 0.1 was fixed in the design "
            "stage (Section 3.3).")

    ms.heading("2.6. Why two-step GMM fails with many weak-form moments", 2)
    ms.para("With a fixed weighting matrix ", ("W", "b"), ", the GMM estimator is ",
            ("θ̂", "i"), " = ", ("A", "b"), ("⊤", "sup"), ("WB", "b"), "/", ("A", "b"), ("⊤", "sup"),
            ("WA", "b"), ". Writing ", ("A", "b"), " = ", ("A", "b"), ("0", "sub"), " + ", ("a", "b"), " and ",
            ("B", "b"), " = ", ("B", "b"), ("0", "sub"), " + ", ("b", "b"),
            " with zero-mean noise and ", ("B", "b"), ("0", "sub"), " = θ", ("A", "b"), ("0", "sub"), ",",
            keep_next=True)
    ms.equation(cat(hat(th()), t(" ≈ "), frac(cat(th(), t(" "), sup(sub(b("A"), t("0")), t("⊤")), b("W"), sub(b("A"), t("0")),
                                                     t(" + tr"), paren(cat(b("W"), sub(b("Σ"), r("AB"))))),
                                                 cat(sup(sub(b("A"), t("0")), t("⊤")), b("W"), sub(b("A"), t("0")),
                                                     t(" + tr"), paren(cat(b("W"), sub(b("Σ"), r("AA"))))))))
    ms.para("to first order. The trace terms grow with the number of moments ", ("M", "i"),
            ", whereas the signal term ", ("A", "b"), ("0", "sub"), ("⊤", "sup"), ("WA", "b"), ("0", "sub"),
            " is limited by the information in the map. The depth-derivative moments ", ("A", "i"),
            ("m", "sub"), " are weak because their signal decreases as 1/", ("c", "i"), " (W1) or 1/",
            ("c", "i"), ("2", "sup"), " (W2) while their noise is amplified by 1/", ("h", "i"), ("z", "sub"),
            " or 1/", ("h", "i"), ("z", "sub"), ("2", "sup"),
            ". For realistic VCTE parameters the trace terms dominate, and Eq. (10) is pulled towards the "
            "noise-only ratio tr(", ("WΣ", "b"), ("AB", "sub"), ")/tr(", ("WΣ", "b"), ("AA", "sub"),
            "). This explains the collapse of two-step and unweighted estimators reported in Section 4.3. "
            "Subtracting the trace terms removes the first-order bias, but the corrected denominator becomes "
            "small and the estimator unstable (design stage, Section 3.3).")

    ms.heading("2.7. Continuous-updating estimator and inference", 2)
    ms.para("The CUE minimises the GMM objective with the weighting matrix evaluated at the candidate "
            "parameter [19],", keep_next=True)
    ms.equation(cat(hat(th()), t(" = "), limfunc("arg min", cat(th(), t(" ∈ Θ")),
                    cat(t(" "), r("Q"), paren(th()))), t(",     "), r("Q"), paren(th()), t(" = "),
                    sup(b("g"), t("⊤")), paren(th()), t(" "), sup(sub(b("Σ"), r("λ")), t("−1")), paren(th()),
                    t(" "), b("g"), paren(th()), t(".")))
    ms.para("Because ", ("Σ", "b"), "(θ) contains the noise of ", ("A", "b"),
            " as well as of ", ("B", "b"), ", the CUE behaves like a generalised total-least-squares "
            "estimator. It also has a much smaller many-moment bias than two-step GMM [20–22]. The objective "
            "is evaluated on 20 logarithmically spaced speeds spanning the admissible range Θ (0.5–6 m/s), "
            "followed by bounded Brent refinement around the best grid point; no pilot estimate is "
            "required. The variance of ", ("θ̂", "i"),
            " is computed with a many-moment sandwich formula derived in Appendix A,", keep_next=True)
    ms.equation(cat(hat(r("V")), t(" = "), frac(cat(sup(b("A"), t("⊤")), b("W"), b("Σ"), b("W"), b("A"), t(" + tr"),
                                                    paren(cat(b("W"), sub(b("Σ"), r("ga")), b("W"), sub(b("Σ"), r("ga"))))),
                                                sup(paren(cat(sup(b("A"), t("⊤")), b("W"), b("A"), t(" − tr"),
                                                              paren(cat(b("W"), sub(b("Σ"), r("AA")))))), t("2"))),
                    t(",    "), b("W"), t(" = "), sup(sub(b("Σ"), r("λ")), t("−1")), paren(hat(th())), t(",")))
    ms.para("where ", ("Σ", "b"), ("ga", "sub"), " = E[", ("g a", "b"), ("⊤", "sup"),
            "], and the second term in the numerator accounts for the noise in ", ("A", "b"),
            ", which the conventional sandwich omits. As an alternative that does not rely on a "
            "linearisation, we also report the distance-type interval", keep_next=True)
    ms.equation(cat(t("CI"), t(" = "), paren(cat(th(), t(" : "), r("Q"), paren(th()), t(" − "), r("Q"),
                    paren(hat(th())), t(" ≤ "), subsup(r("χ"), t("1, 0.95"), t("2"))), "{", "}"), t(",")))
    ms.para("which is invariant to reparameterisation [21,22]. Intervals for ", ("c", "i"),
            " follow from ", ("θ", "i"), " = −", ("c", "i"), " (W1) or ", ("θ", "i"), " = ", ("c", "i"),
            ("2", "sup"), " (W2). A robust variant replaces the quadratic form by a Huber loss [26] of the "
            "whitened residuals, ", ("Q", "i"), ("H", "sub"), "(θ) = Σ", ("m", "sub"), " ρ", ("κ", "sub"),
            "(", ("r", "i"), ("m", "sub"), "(θ)), ", ("r", "b"), "(θ) = ", ("L", "b"), "(θ)", ("−1", "sup"),
            ("g", "b"), "(θ), ", ("LL", "b"), ("⊤", "sup"), " = ", ("Σ", "b"), ("λ", "sub"), "(θ), with κ = 1.345.")

    fpipe = ms.figure("figures/fig_pipeline.png",
                      "Processing chain of the proposed estimator for one map. The noise covariance is estimated "
                      "from the pre-excitation baseline only and propagated exactly to the moments. The CUE "
                      "returns the speed and a many-moment sandwich interval. The over-identification statistic "
                      "and interval width can be used for quality control (dashed, not evaluated here).", 16.0)
    ms.heading("2.8. Apparent moduli", 2)
    ms.para("Under the incompressible elastic approximation the apparent shear and Young’s moduli are",
            keep_next=True)
    ms.equation(cat(sub(r("μ"), t("app")), t(" = "), r("ρ"), sup(r("c"), t("2")), t(",     "),
                    sub(r("E"), t("app")), t(" ≈ 3"), r("ρ"), sup(r("c"), t("2")), t(".")))
    ms.para("The speed in m/s is the primary quantity throughout; moduli are labelled apparent because a "
            "single effective speed does not identify the frequency-dependent viscoelastic response [27].")


def methods(ms):
    ms.heading("3. Materials and methods", 1)
    ms.heading("3.1. Synthetic displacement maps", 2)
    ms.para("Maps were generated on an assumed export grid of 101 depths (20–70 mm, 0.5 mm) × 601 times "
            "(−10 to 90 ms, 6 kHz), with the ROI 25–65 mm × 0–90 ms. ",
            ("These values are placeholders and must be replaced by the confirmed FT100 export "
             "specification before submission.", PENDING),
            " The source was a single-period 50 Hz sinusoidal displacement applied at ", ("z", "i"), " = 0,",
            keep_next=True)
    ms.equation(cat(r("s"), paren(r("τ")), t(" = sin"), paren(cat(t("2π"), r("f τ"))), t(",   0 ≤ "), r("τ"),
                    t(" ≤ 1/"), r("f"), t(",   "), r("f"), t(" = 50 Hz,")))
    ms.para("and zero otherwise. Four forward models were used, none of which shares the estimator’s "
            "discretisation (avoiding the ‘inverse crime’ [28]):")
    ms.bullets([
        [("F1 plane elastic: ", "b"), "the exact d’Alembert solution ", ("u", "i"), " = ", ("s", "i"),
         "(", ("t", "i"), " − ", ("z", "i"), "/", ("c", "i"), ");"],
        [("F2 geometric spreading: ", "b"), "the exact outgoing spherical wave ", ("u", "i"), " = ",
         ("s", "i"), "(", ("t", "i"), " − ", ("r", "i"), "/", ("c", "i"), ") ", ("r", "i"), ("ref", "sub"),
         "/", ("r", "i"), ", ", ("r", "i"), " = ", ("z", "i"), " + 10 mm, which violates both W1 and W2;"],
        [("F3 Kelvin–Voigt viscoelastic: ", "b"), "∂", ("t", "sub"), ("2", "sup"), ("u", "i"), " = ",
         ("c", "i"), ("0", "sub"), ("2", "sup"), " ∂", ("z", "sub"), ("2", "sup"), ("u", "i"), " + η ∂",
         ("z", "sub"), ("2", "sup"), "∂", ("t", "sub"), ("u", "i"),
         " with η = 2 mm²/ms (2 Pa·s), solved by finite differences on a 0.2 mm grid. The reference speed is "
         "the phase velocity at 50 Hz, ", ("c", "i"), ("p", "sub"), " = ω/Re{ω(", ("c", "i"), ("0", "sub"),
         ("2", "sup"), " + iωη)", ("−1/2", "sup"), "};"],
        [("F4 two-layer: ", "b"), "speed ", ("c", "i"), " above and 1.2", ("c", "i"),
         " below 45 mm, solved by elastic finite differences on a 0.1 mm grid including the interface "
         "reflection. The reference is the travel-time-averaged speed across the ROI."],
    ])
    ms.para("True speeds were 1.0, 1.5, 2.0, 3.0 and 4.0 m/s (apparent ", ("E", "i"),
            " ≈ 3–48 kPa). Additive noise was generated as ", ("E", "b"), " = ", ("S F", "b"), ("z", "sub"),
            ("N F", "b"), ("t", "sub"), ("⊤", "sup"), ", with ", ("N", "b"),
            " white Gaussian and row-normalised filter matrices. Five noise models were used. N1 was white "
            "and homoscedastic, and N2 white with a standard deviation increasing threefold with depth. N3 "
            "was as N2 but Gaussian-correlated (σ = 1 mm in depth, 0.67 ms in time), mimicking device "
            "filtering. N4 added to N3 0.2 % impulsive outliers of 2–5 times the peak displacement and two "
            "corrupted frames. N5 was as N3 but with a cosine-modulated temporal kernel (10-sample period), "
            "producing an oscillatory autocorrelation outside the Matérn family assumed by the estimator. The "
            "signal-to-noise ratio was defined as SNR = 20 log", ("10", "sub"),
            "(max|", ("u", "i"), "| / σ̄), with σ̄ the root-mean-square noise standard deviation over the ROI. "
            f"An example map and the test-function profiles are shown in Fig. {ms.fig_no + 1}.")
    ms.figure("figures/fig1_map_testfunctions.png",
              ["(a) Synthetic depth–time displacement map (plane wave, ", ("c", "i"),
               " = 2 m/s, 15 dB, noise N3). The ROI (solid), three test-function supports of different "
               "scales (dotted) and the true arrival line (dashed) are overlaid. (b) Test-function profile ψ(", ("s", "i"),
               ") = (1 − ", ("s", "i"), "²)⁶ used here, the C² profile (1 − ", ("s", "i"),
               "²)³ and the derivative ψ′ (scaled)."], 16.0)

    ms.heading("3.2. Estimators", 2)
    ms.para("All estimators used the same map, ROI and documented baseline-offset removal (median of the "
            "pre-excitation segment at each depth). Three benchmarks were pre-specified. Peak-TOF takes the "
            "per-depth time of maximum displacement with parabolic sub-sample interpolation and fits "
            "arrival time on depth by ordinary least squares. RANSAC-TOF uses the same arrival times with a "
            "RANSAC line fit (300 iterations, 1.5 ms inlier threshold) and a refit on inliers [8]. Radon-sum "
            "TOF maximises the displacement summed along straight trajectories over a speed–intercept grid, "
            "with local refinement [9]. Two further benchmarks were added after the frozen test run, "
            "because they are standard in the literature. They were applied to exactly the same maps, with "
            "noise regenerated from the stored seeds. Cross-correlation TOF (XCorr-TOF) takes as the delay "
            "of each depth trace the lag that maximises its normalised cross-correlation with the ROI-centre "
            "trace over the ROI time window. The search is restricted to lags compatible with 0.5–6 m/s and "
            "refined by parabolic interpolation, and delay is then fitted on depth by ordinary least "
            "squares. The 50-Hz phase-gradient estimator (Phase-50 Hz) unwraps the phase of the 50-Hz "
            "temporal Fourier coefficient along depth. The speed is obtained from the fitted slope, 2π",
            ("f", "i"), "/", ("c", "i"), ", as in shear-wave spectroscopy [27]. Both report "
            "conventional least-squares slope intervals. The proposed estimator was evaluated in its first-order (W1) "
            "and second-order (W2) forms. Ablations of W1 isolate each component. Two replace the CUE: "
            "unweighted least squares (", ("W", "b"), " = ", ("I", "b"), ") and two-step GMM with the full "
            "covariance. Four change only the covariance used by the CUE: its diagonal alone (independence "
            "assumption), an estimate under a white-noise assumption, the non-parametric estimate, or the "
            "true (oracle) covariance. The last ablation is the Huber-robust CUE.")
    ms.table(["Estimator", "Principle", "Information used", "95 % interval", "Status"], [
        ["Peak TOF", "Time of maximum displacement per depth; OLS line of arrival time on depth",
         "One sample per depth", "OLS slope", "Pre-specified"],
        ["RANSAC-TOF", "Peak arrival times; consensus line fit, refit on inliers [8,31]",
         "One sample per depth", "OLS slope (inliers)", "Pre-specified"],
        ["Radon-sum TOF", "Maximum of displacement summed along straight trajectories [9]",
         "Whole ROI", "None", "Pre-specified"],
        ["XCorr-TOF †", "Cross-correlation delay to the ROI-centre trace; OLS line",
         "Waveform per depth", "OLS slope", "Post hoc"],
        ["Phase gradient †", "Unwrapped phase of the 50 Hz component versus depth [27]",
         "One frequency", "OLS slope", "Post hoc"],
        ["CW-MWFE W1 / W2", "Weak-form moments of the 1st / 2nd-order wave equation; covariance-weighted CUE",
         "Whole ROI, M = 765 moments", "Many-moment sandwich", "Proposed"],
    ], "Estimators compared. OLS, ordinary least squares." + " † added after the frozen test run (same maps).",
        col_widths_cm=[2.8, 5.6, 2.9, 2.6, 2.1], left_cols=(0, 1, 2), font_pt=8.5)
    ms.para(("Three published comparators were not re-implemented for this simulation study. They are the "
             "pulse-spreading-aware TOF method of Klein et al. [10], the Green’s-function maximum-likelihood "
             "estimator of Audière et al. [11] and Fourier-domain shift matching [32]. They should be added "
             "as comparators before submission, using the published parameterisations.", PENDING))

    ms.heading("3.3. Pre-specified design stage and frozen protocol", 2)
    ms.para("Design decisions were made on simulation seeds disjoint from the test seeds. Training seeds "
            "(10", ("7", "sup"), " and above, plus a few below 1000 for diagnostics) were used only in the "
            "design scripts. Test seeds were 10", ("6", "sup"), " + ", ("k", "i"), " with ", ("k", "i"),
            " < 3600, so the two sets cannot overlap. The design stage compared the C", ("2", "sup"),
            " and smoother bumps on noise-free maps, first- versus second-order weak forms, and fixed versus "
            "pilot-speed-adapted test-function aspect ratios. It also compared two-step, bias-corrected "
            "two-step and continuous-updating GMM, and offset-invariant (ψ′) versus standard temporal test "
            "functions. Finally, it compared non-parametric versus Matérn noise-covariance estimation, "
            "coarser test-function grids and shrinkage intensities. The following choices were frozen "
            "before the test run and are recorded with the code. The test-function bank was that of "
            "Section 2.3 (", ("M", "i"), " = 765 moments), with ", ("q", "i"), " = 6 and standard temporal "
            "test functions. The noise covariance followed the Matérn model, the shrinkage was λ = 0.1, and "
            "the CUE searched the full speed range. W1 was the primary estimator and W2 the secondary one.")

    ms.heading("3.4. Experiments and performance measures", 2)
    ms.para("Experiment E1 varied the SNR (5, 10, 15, 20, 30 dB) under F1 and N3. Experiment E2 varied the "
            "noise model (N1, N2, N4, N5; N3 taken from E1) at 15 dB. Experiment E3 varied the forward model "
            "(F2, F3, F4) under N3 at 15 dB. Each condition was repeated 30 times for each of the five speeds "
            "with independent noise (1800 maps in total; seeds fixed in advance). Ablations of the "
            "first-order estimator (oracle, white-noise and non-parametric covariances; Huber loss) were "
            "computed in E2 and at 10 and 20 dB in E1. Performance was summarised by the relative error ",
            ("e", "i"), " = ", ("ĉ", "i"), "/", ("c", "i"), ("ref", "sub"),
            " − 1, through its mean (bias) and the relative root-mean-square error (RMSE). The failure rate "
            "counted estimates at a bound of the admissible range or not computable. Interval performance "
            "was described by the empirical coverage of nominal 95 % intervals and the median relative "
            "interval width. RMSE ratios between methods "
            "were compared on identical maps with paired percentile-bootstrap 95 % confidence intervals "
            "(2000 resamples of maps); the Monte Carlo uncertainty of coverage was expressed by Wilson "
            "intervals.")
    ms.para("A sensitivity analysis (E4) was added after the frozen test run and is reported as post hoc. "
            "It addresses the design choices that a user of the method would have to make. On the E1 "
            "maps at 10, 15 and 20 dB (450 maps, identical noise realisations), the first-order estimator "
            "was re-run with one setting changed at a time. The shrinkage was set to λ = 0.03 and 0.3, and "
            "the smoothness to ", ("q", "i"), " = 4 and 8. Two variants thinned the bank: a coarser centre "
            "spacing (1.5 half-widths) and a bank without the smallest scale (", ("h", "i"), ("z", "sub"),
            " ∈ {7, 12} mm, ", ("h", "i"), ("t", "sub"),
            " ∈ {6, 10} ms). Others used a shorter depth ROI (30–60 mm), a shorter time window (0–60 ms) "
            "or a 5-ms instead of a 10-ms pre-excitation baseline. Experiment E5, also added post hoc, "
            "repeated the plane-wave condition (N3) at 5 m/s, the upper end of the VCTE stiffness range. "
            "All estimators were applied at 10, 15 and 20 dB (30 maps each, new seeds).")

    ms.heading("3.5. Implementation and verification", 2)
    ms.para("All methods were implemented in Python (NumPy/SciPy). The implementation was verified in four "
            "ways. First, the speed was recovered from noise-free maps for several smoothness orders ",
            ("q", "i"), ". Second, the propagated moment covariance, Eq. (7), was compared with the empirical "
            "covariance of 4000 Monte Carlo noise realisations. Third, the finite-difference solver was "
            "compared with the analytic solution (elastic) and with the Kelvin–Voigt dispersion relation. "
            "Fourth, the calibration of the estimated moment covariance was checked against the true one. "
            "Code, frozen parameters and raw "
            "simulation outputs are provided as supplementary material.")

    ms.heading("3.6. Experimental validation protocol (FT100 and phantoms)", 2)
    ms.para(("[TO BE COMPLETED WITH EXPERIMENTAL DATA — the simulation results alone do not establish "
             "device-level accuracy.]", PENDING))
    ms.para("Individual numerical displacement maps will be exported from the iLivTouch FT100 (HISKY "
            "Medical Technologies) with calibrated depth and time axes. Each export will include the "
            "definition of time zero and propagation direction, and the processing history (filtering, "
            "interpolation, normalisation, averaging). The manufacturer must confirm the physical meaning "
            "of the exported values. Tissue-mimicking phantoms suited to transient elastography [42] will "
            "span the clinical stiffness range (speeds of about 1 to 5 m/s). They will be characterised "
            "independently by calibrated rheometry or mechanical testing at the relevant temperature and "
            "frequency band. Where possible, an independent elastography system will also be used. "
            "Repeated individual acquisitions will be obtained at fixed positions, after repositioning, "
            "across sessions and, where possible, by more than one operator, with the analysis team "
            "blinded to reference values. The estimator settings frozen in Section 3.3 will be applied "
            "without modification. The primary endpoint is the RMSE of the effective speed against the "
            "phantom reference on held-out acquisitions. Secondary endpoints are the repeatability "
            "coefficient, bias, limits of agreement, interval coverage and failure rate. Inference will be "
            "made at the phantom/acquisition level, using a mixed-effects model with phantom and session as "
            "random effects. "
            "Sample size will be determined from pilot between- and within-phantom variances.")
