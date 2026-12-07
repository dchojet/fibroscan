"""Recompute the expected estimates (manifest.json) of all banks from the stored RF test files, after a
change of the estimator (e.g. the jackknife empty-group fix). Arrays (P, u, e, A, B, Cz, Ct) are unchanged
and are only checked. Run pinned to the E-cores on the development PC (see SPEC.md machine note)."""
import json
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import te_ref                                   # noqa: E402
from make_testvectors import clean             # noqa: E402

TD = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "testdata")


def main():
    man = json.load(open(os.path.join(TD, "manifest.json")))
    for name, cs in man["cases"].items():
        ns, nl = cs["n_samples"], cs["n_lines"]
        rf = np.fromfile(os.path.join(TD, f"rf_{name}.bin"), "<i2").reshape(nl, ns).T
        m = te_ref.strain_map(rf, te_ref.cfg_of())
        e_ref = np.fromfile(os.path.join(TD, f"{name}_e.bin"), "<f8").reshape(m["e"].shape)
        de = np.abs(m["e"] - e_ref).max() / np.abs(e_ref).max()
        for bank in ("full", "mid", "compact"):
            r = te_ref.estimate(m["e"], m["z"], m["t"], te_ref.cfg_of(bank=bank))
            old = cs["estimates"][bank]["w1cue"]
            cs["estimates"][bank] = clean(dict(M=r["M"], xcorr=r["xcorr"], w1cue=dict(r["w1cue"])))
            w = cs["estimates"][bank]["w1cue"]
            print(f"{name} {bank:7s} c {w['c']:.4f}  CI [{old['lo']:.4f},{old['hi']:.4f}] n_jk={old['n_jk']} -> "
                  f"[{w['lo']:.4f},{w['hi']:.4f}] n_jk={w['n_jk']}   (strain check {de:.1e})")
    json.dump(man, open(os.path.join(TD, "manifest.json"), "w"), indent=1)


if __name__ == "__main__":
    main()
