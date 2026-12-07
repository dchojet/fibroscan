"""Extra reference values (Python oracle) for MATLAB options that testdata/ does not cover.

Writes tests/extra_refs.mat, used by run_tests.m (section "options & comparators"):
  * displacement mode 'incremental' (u, e) on case n160_c2
  * noise covariance models 'white' and 'nonparametric' (Cz, Ct) and the W1-CUE speed / sandwich
    variance obtained with them (full bank, no jackknife)
  * CUE variants kind='diag' and loss='huber' (separable covariance)
  * comparators on the reference strain map: Peak-TOF, Phase-50Hz, Radon-TOF, XCorr-TOF
  * forward models on the P2 export grid: plane, spherical, Kelvin-Voigt (eta = 2) and layered (c = 2 m/s)

Usage:  <repo>/.venv/Scripts/python make_extra_refs.py
"""
import os
import sys

# NumPy 2.5.5 on the development machine showed intermittent faults in its AVX2 kernels (SPEC.md)
os.environ.setdefault("NPY_DISABLE_CPU_FEATURES", "X86_V3")

import numpy as np                       # noqa: E402
from scipy.io import loadmat, savemat    # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
RFM = os.path.abspath(os.path.join(HERE, "..", ".."))
ROOT = os.path.abspath(os.path.join(RFM, ".."))
sys.path.insert(0, os.path.join(RFM, "python_ref"))
sys.path.insert(0, ROOT)
import te_ref            # noqa: E402
import core              # noqa: E402
import comparators as cmp  # noqa: E402
import forward as fw     # noqa: E402


def main():
    ref = loadmat(os.path.join(RFM, "testdata", "ref_n160_c2.mat"))
    rf = ref["rf"]
    out = {}
    m = te_ref.strain_map(rf, te_ref.cfg_of(disp="incremental"))
    out["u_inc"], out["e_inc"] = m["u"], m["e"]

    cfg = te_ref.cfg_of()
    m = te_ref.strain_map(rf, cfg)
    S, z, t = m["e"], m["z"], m["t"]
    roi_t = (0.0, float(min(cfg["roi_t_max"], t[-1])))
    hz, ht = te_ref.BANKS["full"]
    bank = core.build_bank(z, t, cfg["roi_z"], roi_t, hz, ht, 1.0, q=cfg["q"])
    A, B = core.moments(S, bank, "wave1")
    base = t < 0
    for name, key in (("white", "white"), ("nonparametric", "np"), ("separable", "sep")):
        Cz, Ct = core.estimate_noise_cov(S[:, base], t.size, model=name)
        out[f"Cz_{key}"], out[f"Ct_{key}"] = Cz, Ct
        cov = core.propagate_cov(bank, Cz, Ct, "wave1")
        e = core.gmm_cue(A, B, cov, -te_ref.C_GRID, cfg["lam"], form="wave1")
        out[f"c_{key}"], out[f"var_{key}"] = e.c, e.var_p
        if key == "sep":
            ed = core.gmm_cue(A, B, cov, -te_ref.C_GRID, cfg["lam"], kind="diag", want_var=False, form="wave1")
            eh = core.gmm_cue(A, B, cov, -te_ref.C_GRID, cfg["lam"], loss="huber", want_var=False, form="wave1")
            out["c_diag"], out["c_huber"] = ed.c, eh.c
    for nm, fn in (("peak", cmp.peak_tof), ("phase", cmp.phase_velocity), ("radon", cmp.radon_tof),
                   ("xcorr", cmp.xcorr_tof)):
        c, ci, ok = fn(S, z, t, cfg["roi_z"], roi_t)
        out[f"cmp_{nm}"] = np.array([c, ci[0], ci[1], float(ok)])

    zg, tg = fw.export_grid()
    out["fz"], out["ft"] = zg, tg
    out["f_plane"] = fw.plane_elastic(zg, tg, 2.0)
    out["f_spherical"] = fw.spherical_elastic(zg, tg, 2.0)
    out["f_kv"] = fw.fdtd_1d(zg, tg, lambda zz: np.full_like(zz, 2.0), eta=2.0, dz=0.2)
    out["f_layered"] = fw.fdtd_1d(zg, tg, lambda zz: np.where(zz < 45.0, 2.0, 2.4), eta=0.0)
    savemat(os.path.join(HERE, "extra_refs.mat"), out)
    print("wrote", os.path.join(HERE, "extra_refs.mat"))
    print({k: (float(v) if np.ndim(v) == 0 else np.shape(v)) for k, v in out.items()})


if __name__ == "__main__":
    main()
