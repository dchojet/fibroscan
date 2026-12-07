"""Appendix A: many-moment variance."""
from omml import b, cat, frac, paren, r, sub, sup, t


def appendix(ms):
    ms.heading("Appendix A. Many-moment variance of the weak-form GMM estimator", 1)
    ms.para("Let ", ("W", "b"), " be the weighting matrix evaluated at the estimate and treated as fixed. "
            "Write ", ("A", "b"), " = ", ("A", "b"), ("0", "sub"), " + ", ("a", "b"), " and ", ("g", "b"),
            " = ", ("g", "b"), "(θ) = ", ("b", "b"), " − θ", ("a", "b"),
            " for the noise part of the residual at the true parameter. The first-order condition of the "
            "bias-corrected estimator, which the CUE satisfies to first order, gives", keep_next=True)
    ms.equation(cat(r("θ̂"), t(" − "), r("θ"), t(" ≈ "),
                    frac(cat(sup(b("A"), t("⊤")), b("W"), b("g"), t(" − tr"), paren(cat(b("W"), sub(b("Σ"), r("ga"))))),
                         cat(sup(b("A"), t("⊤")), b("W"), b("A"), t(" − tr"), paren(cat(b("W"), sub(b("Σ"), r("AA")))))),
                    t(",    "), sub(b("Σ"), r("ga")), t(" = E["), b("g"), sup(b("a"), t("⊤")), t("] = "),
                    sub(b("Σ"), r("BA")), t(" − "), r("θ"), sub(b("Σ"), r("AA")), t(".")), tag="A.1")
    ms.para("The numerator has zero mean. For Gaussian noise its variance is the sum of the signal term ",
            ("A", "b"), ("0", "sub"), ("⊤", "sup"), ("WΣWA", "b"), ("0", "sub"),
            " and the variance of the quadratic form ", ("a", "b"), ("⊤", "sup"), ("Wg", "b"), ",",
            keep_next=True)
    ms.equation(cat(t("Var"), paren(cat(sup(b("a"), t("⊤")), b("W"), b("g"))), t(" = tr"),
                    paren(cat(b("W"), sub(b("Σ"), r("AA")), b("W"), b("Σ"))), t(" + tr"),
                    paren(cat(b("W"), sub(b("Σ"), r("ga")), b("W"), sub(b("Σ"), r("ga")))), t(".")), tag="A.2")
    ms.para("Replacing the unknown ", ("A", "b"), ("0", "sub"), ("⊤", "sup"), ("WΣWA", "b"), ("0", "sub"),
            " by its unbiased estimate ", ("A", "b"), ("⊤", "sup"), ("WΣWA", "b"), " − tr(", ("WΣWΣ", "b"),
            ("AA", "sub"), "), the two trace terms in ", ("Σ", "b"), ("AA", "sub"),
            " cancel for symmetric matrices, and the denominator is estimated by ", ("A", "b"), ("⊤", "sup"),
            ("WA", "b"), " − tr(", ("WΣ", "b"), ("AA", "sub"),
            "). This yields Eq. (12). The term tr(", ("WΣ", "b"), ("ga", "sub"), ("WΣ", "b"), ("ga", "sub"),
            ") is the contribution of the noise in the regressor ", ("A", "b"),
            ", and it is of the order of the number of moments. The conventional sandwich estimator [29] "
            "omits it, which is why conventional intervals under-cover when many moments are used.")
