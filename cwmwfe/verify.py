"""Implementation verification (reported in the manuscript, Section 3.6)."""
import json
import time
import numpy as np

import core
import forward as fw

ROI_Z, ROI_T = (25.0, 65.0), (0.0, 90.0)
HZ, HT = (4.0, 7.0, 12.0), (3.0, 6.0, 10.0)

out = {}
z, t = fw.export_grid()
bank = core.build_bank(z, t, ROI_Z, ROI_T, HZ, HT, step_frac=1.0)
out["grid"] = dict(Nz=int(z.size), Nt=int(t.size), dz=float(z[1] - z[0]), dt=float(t[1] - t[0]))
out["M"] = int(bank.M)
out["Kz"], out["Kt"] = int(bank.hz.size), int(bank.ht.size)

# 1) noiseless exactness of the weak form (quadrature error only)
rows = []
for q in (3, 4, 6, 8):
    bq = core.build_bank(z, t, ROI_Z, ROI_T, HZ, HT, step_frac=1.0, q=q)
    for c in (1.0, 1.5, 2.0, 3.0, 4.0):
        U = fw.plane_elastic(z, t, c)
        A, B = core.moments(U, bq)
        p = (A @ B) / (A @ A)
        rows.append(dict(q=q, c=c, c_hat=float(np.sqrt(p)), rel_err_pct=float(100 * (np.sqrt(p) / c - 1))))
out["noiseless_plane_vs_q"] = rows

# 2) covariance propagation vs Monte Carlo (correlated, heteroscedastic noise)
nm = fw.NoiseModel(z, t, sigma_z=2.0, sigma_t=4.0, depth_ratio=3.0)
Cz, Ct = nm.oracle_cov(1.0)
cov = core.propagate_cov(bank, Cz, Ct)
rng = np.random.default_rng(1)
R = 4000
AA = np.empty((R, bank.M))
BB = np.empty((R, bank.M))
for r in range(R):
    E = nm.sample(rng, 1.0, 1.0)
    AA[r], BB[r] = core.moments(E, bank)
X = np.hstack([AA, BB])
emp = np.cov(X, rowvar=False)
M = bank.M
pred = np.block([[cov.S_AA, cov.S_AB], [cov.S_AB.T, cov.S_BB]])
d = np.sqrt(np.diag(pred))
corr_err = np.abs(emp / np.outer(d, d) - pred / np.outer(d, d))
out["cov_check"] = dict(
    draws=R,
    var_ratio_median=float(np.median(np.diag(emp) / np.diag(pred))),
    var_ratio_p05_p95=[float(np.percentile(np.diag(emp) / np.diag(pred), 5)),
                       float(np.percentile(np.diag(emp) / np.diag(pred), 95))],
    max_abs_corr_err=float(corr_err.max()),
    mc_corr_se=float(1 / np.sqrt(R)),
    frac_offdiag_abs_corr_gt_0p3=float(np.mean(np.abs(pred / np.outer(d, d))[~np.eye(2 * M, dtype=bool)] > 0.3)),
)

# 3) FDTD vs analytic (elastic, homogeneous)
rows = []
for c in (1.0, 4.0):
    t0 = time.time()
    Uf = fw.fdtd_1d(z, t, lambda zz: np.full_like(zz, c), eta=0.0)
    Ua = fw.plane_elastic(z, t, c)
    rows.append(dict(c=c, max_abs_err=float(np.abs(Uf - Ua).max()), runtime_s=time.time() - t0))
out["fdtd_vs_analytic"] = rows

# 4) KV FDTD phase velocity vs dispersion relation (cross-spectral phase at 50 Hz)
rows = []
for c0, eta in ((1.0, 2.0), (2.0, 2.0)):
    zl, tl = fw.export_grid(t_range=(-10.0, 200.0))   # long window: no truncation of the dispersed pulse
    Uv = fw.fdtd_1d(zl, tl, lambda zz: np.full_like(zz, c0), eta=eta, dz=0.2, L=900.0)
    sel = (zl >= 30) & (zl <= 60)
    dtt = tl[1] - tl[0]
    w = 2 * np.pi * fw.F_SOURCE
    X = (Uv[sel] * np.exp(-1j * w * tl)[None, :]).sum(axis=1) * dtt
    ph = np.unwrap(-np.angle(X))           # phase = k z (unwrapped along depth)
    k = np.polyfit(zl[sel], ph, 1)[0]
    cp_fd = w / k
    rows.append(dict(c0=c0, eta=eta, cp_theory=float(fw.kv_phase_velocity(c0, eta)),
                     cp_fdtd=float(cp_fd)))
out["kv_phase_velocity"] = rows

print(json.dumps(out, indent=1))
json.dump(out, open("results/verification.json", "w"), indent=1)

# 5) calibration of the estimated moment covariance (10-ms pre-excitation baseline) vs oracle
rows = []
rng = np.random.default_rng(11)
for nk, kw in (("N3_corr_hetero", dict(sigma_z=2.0, sigma_t=4.0, depth_ratio=3.0)),
               ("N5_oscillatory", dict(sigma_z=2.0, sigma_t=4.0, depth_ratio=3.0, period_t=10.0)),
               ("N2_white_hetero", dict(depth_ratio=3.0))):
    nm = fw.NoiseModel(z, t, **kw)
    Czo, Cto = nm.oracle_cov(1.0)
    cov_o = core.propagate_cov(bank, Czo, Cto, "wave1")
    So = cov_o.g(-2.0)
    for cm in ("separable", "nonparametric"):
        vr, kl = [], []
        for r in range(30):
            E = nm.sample(rng, 1.0, 1.0)
            Cz, Ct = core.estimate_noise_cov(E[:, t < 0], t.size, model=cm)
            Se = core.shrink(core.propagate_cov(bank, Cz, Ct, "wave1").g(-2.0), 0.1)
            vr.append(np.median(np.diag(Se) / np.diag(So)))
            # whitening quality: mean eigenvalue of Se^-1 So (1 = perfectly calibrated)
            kl.append(np.trace(np.linalg.solve(Se, So)) / So.shape[0])
        rows.append(dict(noise=nk, cov_model=cm, var_ratio_median=float(np.median(vr)),
                         var_ratio_iqr=[float(np.percentile(vr, 25)), float(np.percentile(vr, 75))],
                         mean_eig_Sest_inv_Strue=float(np.median(kl))))
out["cov_calibration_wave1"] = rows
print(json.dumps(rows, indent=1))
json.dump(out, open("results/verification.json", "w"), indent=1)
