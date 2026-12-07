"""P4 Fig. 1: example maps (c0 = 2 m/s, 20 dB, replicate 0) at extreme levels of each factor."""
import json
import os
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt                       # noqa: E402
import numpy as np                                    # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import bench as B                                     # noqa: E402  (chdir to ROOT on import)
import forward as fw                                  # noqa: E402

plt.rcParams.update({"font.family": "serif", "font.serif": ["Times New Roman", "DejaVu Serif"], "font.size": 8.5,
                     "savefig.dpi": 300, "savefig.bbox": "tight"})
conds = B.conditions()
pick = [("baseline", "baseline", "Baseline (50 Hz, 6 kHz)"), ("freq_elastic", "25 Hz", "25 Hz excitation"),
        ("viscosity", "4", "Viscosity η = 4 Pa·s"), ("frame_rate", "1.5 kHz", "Frame rate 1.5 kHz"),
        ("roi_length", "10 mm", "ROI 40–50 mm"), ("noise_corr_t", "8", "Noise σt = 1.33 ms")]
fig, axs = plt.subplots(2, 3, figsize=(7.2, 4.6), sharey=True)
for ax, (fac, lev, title) in zip(axs.ravel(), pick):
    cd = [c for c in conds if c["factor"] == fac and c["level"] == lev][0]
    u, cref = B.field(cd, 2.0)
    B._init({(cd["cid"], 2.0): (u, cref)}, conds)
    S = B.setup(cd)
    seed = [tk for tk in B.tasks([cd]) if tk[1] == 20 and tk[2] == 2.0 and tk[3] == 0][0][4]
    rng = np.random.default_rng(seed)
    peak = float(np.abs(u[np.ix_(S["zm"], S["tm"])]).max())
    lev_ = fw.level_for_snr(peak, S["nm"].s_shape[S["zm"]], 20)
    U = u + S["nm"].sample(rng, lev_, peak)
    U = U - np.median(U[:, S["base"]], axis=1, keepdims=True)
    z, t = S["z"], S["t"]
    v = np.percentile(np.abs(U), 99.5)
    im = ax.imshow(U, aspect="auto", cmap="RdBu_r", vmin=-v, vmax=v, extent=(t[0], t[-1], z[-1], z[0]),
                   interpolation="nearest", rasterized=True)
    r0, r1 = cd["roi_z"]
    ax.plot([0, cd["t_end"], cd["t_end"], 0, 0], [r0, r0, r1, r1, r0], color="#191919", lw=0.8)
    ax.set_xlim(-10, 90 if cd["t_end"] <= 90 else 110)
    ax.set_title(title, fontsize=9)
for ax in axs[1]:
    ax.set_xlabel("Time (ms)")
for ax in axs[:, 0]:
    ax.set_ylabel("Depth (mm)")
fig.subplots_adjust(hspace=0.38)
cb = fig.colorbar(im, ax=axs, shrink=0.8, pad=0.015)
cb.set_label("Displacement (a.u.)")
fig.savefig(os.path.join(HERE, "figures", "fig1_examples.png"))
print("ok")
