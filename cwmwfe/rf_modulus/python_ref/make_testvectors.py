"""Write shared test vectors for the MATLAB and C ports (../testdata/).

For each case: rf_<case>.bin (int16, little-endian, line-major: line 0 samples 0..Ns-1, then line 1, ...),
and the reference outputs from te_ref (float64 little-endian, row-major C order, shapes in manifest.json):
probe track P, displacement u, strain e (after baseline subtraction), and the estimates for both banks.
Also ref_<case>.mat with the same arrays for MATLAB/Octave.
"""
import json
import os
import sys

import numpy as np
from scipy.io import savemat

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import te_ref                                  # noqa: E402
import rf_sim                                  # noqa: E402
import core                                    # noqa: E402

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "testdata")
CASES = [("n160_c2", 160, 2.0, 1000.0, 25.0, 11), ("n120_c2", 120, 2.0, 1000.0, 25.0, 12),
         ("n160_c1", 160, 1.0, 2000.0, 20.0, 13), ("n120_c4", 120, 4.0, 500.0, 30.0, 14)]


def clean(d):
    return {k: (clean(v) if isinstance(v, dict) else (float(v) if isinstance(v, (np.floating, float)) else v))
            for k, v in d.items()}


def main():
    os.makedirs(OUT, exist_ok=True)
    man = dict(config=te_ref.DEFAULT, banks={k: [list(a), list(b)] for k, (a, b) in te_ref.BANKS.items()},
               c_grid=te_ref.C_GRID.tolist(), t975=te_ref.T975, cases={})
    for name, nl, c, probe, snr, seed in CASES:
        rf = rf_sim.simulate_rf(c, n_lines=nl, rng=np.random.default_rng(seed), probe_um=probe, snr_db=snr)
        rf.T.astype("<i2").tofile(os.path.join(OUT, f"rf_{name}.bin"))          # line-major
        cfg = te_ref.cfg_of()
        Y = te_ref.iq_full(rf, cfg)
        X, P, fbar = te_ref.align(Y, cfg)
        m = te_ref.strain_map(rf, cfg)
        arrays = dict(P=m["probe"], u=m["u"], e=m["e"], z=m["z"], t=m["t"])
        est = {}
        for bank in ("full", "compact"):
            cb = te_ref.cfg_of(bank=bank)
            r = te_ref.estimate(m["e"], m["z"], m["t"], cb)
            est[bank] = clean(dict(M=r["M"], xcorr=r["xcorr"], w1cue={k: v for k, v in r["w1cue"].items()}))
            # intermediate W1 quantities for the ports
            roi_t = (0.0, float(min(cb["roi_t_max"], m["t"][-1])))
            hz, ht = te_ref.BANKS[bank]
            bk = core.build_bank(m["z"], m["t"], cb["roi_z"], roi_t, hz, ht, 1.0, q=cb["q"])
            A, B = core.moments(m["e"], bk, "wave1")
            Cz, Ct = core.estimate_noise_cov(m["e"][:, m["t"] < 0], m["t"].size, model="separable")
            arrays[f"A_{bank}"], arrays[f"B_{bank}"] = A, B
            if bank == "compact":
                arrays["Cz"], arrays["Ct"] = Cz, Ct
        for k, v in arrays.items():
            np.ascontiguousarray(v, dtype="<f8").tofile(os.path.join(OUT, f"{name}_{k}.bin"))
        savemat(os.path.join(OUT, f"ref_{name}.mat"), {**arrays, "rf": rf.astype(np.int16)})
        man["cases"][name] = dict(n_samples=int(rf.shape[0]), n_lines=nl, c_true=c, probe_um=probe, snr_db=snr,
                                  fbar=float(fbar), shapes={k: list(np.shape(v)) for k, v in arrays.items()},
                                  estimates=est)
        w = est["full"]["w1cue"]
        print(f"{name}: W1 full {w['c']:.4f} [{w['lo']:.4f},{w['hi']:.4f}]  compact "
              f"{est['compact']['w1cue']['c']:.4f}  xcorr {est['full']['xcorr']['c']:.4f}  (true {c})")
    json.dump(man, open(os.path.join(OUT, "manifest.json"), "w"), indent=1)


if __name__ == "__main__":
    main()
