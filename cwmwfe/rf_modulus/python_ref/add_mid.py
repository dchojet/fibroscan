"""Add the 'mid' bank (hz 4,7,12 x ht 6,10) to the existing test vectors without regenerating the RF:
reads rf_<case>.bin, re-runs the reference, checks that the stored full/compact results are reproduced,
and writes <case>_A_mid.bin, <case>_B_mid.bin and manifest estimates['mid'].
Run with NPY_DISABLE_CPU_FEATURES=X86_V3 (see README: intermittent NumPy SIMD fault on this machine)."""
import json
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import te_ref                                   # noqa: E402
import core                                     # noqa: E402
from make_testvectors import clean             # noqa: E402

TD = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "testdata")


def main():
    man = json.load(open(os.path.join(TD, "manifest.json")))
    man["banks"]["mid"] = [list(te_ref.BANKS["mid"][0]), list(te_ref.BANKS["mid"][1])]
    for name, cs in man["cases"].items():
        ns, nl = cs["n_samples"], cs["n_lines"]
        rf = np.fromfile(os.path.join(TD, f"rf_{name}.bin"), "<i2").reshape(nl, ns).T
        m = te_ref.strain_map(rf, te_ref.cfg_of())
        e_ref = np.fromfile(os.path.join(TD, f"{name}_e.bin"), "<f8").reshape(m["e"].shape)
        de = np.abs(m["e"] - e_ref).max() / np.abs(e_ref).max()
        for bank in ("full", "compact", "mid"):
            cb = te_ref.cfg_of(bank=bank)
            r = te_ref.estimate(m["e"], m["z"], m["t"], cb)
            if bank != "mid":
                d = abs(r["w1cue"]["c"] - cs["estimates"][bank]["w1cue"]["c"])
                print(f"{name} {bank}: |dc| vs stored = {d:.2e}")
                continue
            cs["estimates"]["mid"] = clean(dict(M=r["M"], xcorr=r["xcorr"], w1cue=dict(r["w1cue"])))
            roi_t = (0.0, float(min(cb["roi_t_max"], m["t"][-1])))
            hz, ht = te_ref.BANKS["mid"]
            bk = core.build_bank(m["z"], m["t"], cb["roi_z"], roi_t, hz, ht, 1.0, q=cb["q"])
            A, B = core.moments(m["e"], bk, "wave1")
            for k, v in (("A_mid", A), ("B_mid", B)):
                np.ascontiguousarray(v, "<f8").tofile(os.path.join(TD, f"{name}_{k}.bin"))
                cs["shapes"][k] = list(v.shape)
        print(f"{name}: strain max rel diff vs stored {de:.2e}; mid W1 c = {cs['estimates']['mid']['w1cue']['c']:.4f} "
              f"[{cs['estimates']['mid']['w1cue']['lo']:.4f}, {cs['estimates']['mid']['w1cue']['hi']:.4f}] M={cs['estimates']['mid']['M']}")
    json.dump(man, open(os.path.join(TD, "manifest.json"), "w"), indent=1)


if __name__ == "__main__":
    main()
