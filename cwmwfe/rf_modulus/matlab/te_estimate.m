function out = te_estimate(S, z, t, cfg)
%TE_ESTIMATE  Shear-wave speed and Young's modulus from a strain (or displacement) map (SPEC 3.6-3.7).
%
%   out = te_estimate(S, z, t, cfg)
%
%   Port of te_ref.estimate:
%     * time ROI [0, min(cfg.roi_t_max, t_end)], depth ROI cfg.roi_z, bank cfg.bank ('full' | 'mid' |
%       'compact', see te_config);
%     * XCorr-TOF (te_xcorr_tof) as a secondary estimate, flagged invalid when the record is too short
%       for the push to cross the ROI: roi_z_max/c + cfg.pulse_ms > t_end of the ROI;
%     * noise covariance from the lines with t < 0 (te_noise_cov, cfg.noise_model) if >= 8 such lines,
%       otherwise a white fallback from second differences;
%     * W1 moments, covariance propagation, W1-CUE (te_cue: 20-point speed grid + fminbnd);
%     * 95 % CI = delete-one-group jackknife over cfg.jk_groups equal depth groups of moments
%       (by test-function centre): se^2 = (J-1)/J*sum (c_j - mean c)^2, CI = c +- t_{0.975,J-1}*se;
%     * E = 3*rho*c^2 (kPa for rho in kg/m^3, c in m/s).
%
%   Inputs
%     S    Nz x Nt map;  z  Nz depths (mm);  t  Nt times (ms, t < 0 = baseline);  cfg  te_config
%   Output struct out
%     M, roi_t, bank
%     xcorr : c, lo, hi (m/s), ok, window_ok, E, E_lo, E_hi (kPa)
%     w1cue : c, lo, hi (jackknife CI, m/s), se_jk, n_jk, c_jk, ok, lo_noise, hi_noise (sandwich CI),
%             noise ('separable' | 'white' | 'nonparametric' | 'white-fallback'), E, E_lo, E_hi (kPa),
%             fval (CUE objective at the optimum)
%     cue   : the full te_cue struct (objective grid qs, function handle Q) for plotting
%
%   Example
%     cfg = te_config('bank', 'compact');  m = te_strain_map(rf, cfg);
%     out = te_estimate(m.e, m.z, m.t, cfg);
%     fprintf('c = %.3f m/s [%.3f, %.3f], E = %.1f kPa\n', out.w1cue.c, out.w1cue.lo, out.w1cue.hi, out.w1cue.E);

if nargin < 4
    cfg = te_config();
end
z = z(:);
t = t(:)';
roi_t = [0.0, min(cfg.roi_t_max, t(end))];
bk = cfg.banks.(cfg.bank);
bank = te_bank(z, t, cfg.roi_z, roi_t, bk{1}, bk{2}, 1.0, cfg.q);
out = struct('M', bank.M, 'roi_t', roi_t, 'bank', cfg.bank);

% XCorr-TOF (flagged when the record is too short for the whole pulse to cross the ROI)
[c, ci, ok] = te_xcorr_tof(S, z, t, cfg.roi_z, roi_t);
long_enough = isfinite(c) && (cfg.roi_z(2) / c + cfg.pulse_ms <= roi_t(2));
out.xcorr = struct('c', c, 'lo', ci(1), 'hi', ci(2), 'ok', ok && long_enough, 'window_ok', long_enough);

% W1-CUE
base = t < 0;
[A, B] = te_moments(S, bank, 'wave1');
model = 'separable';
if isfield(cfg, 'noise_model')
    model = cfg.noise_model;
end
if sum(base) >= 8
    [Cz, Ct] = te_noise_cov(S(:, base), numel(t), model);
    noise = model;
else                                            % no usable baseline: white noise from 2nd differences
    d2 = S(:, 3:end) - 2 * S(:, 2:end - 1) + S(:, 1:end - 2);
    s2 = (1.4826 * median(abs(d2), 2)) .^ 2 / 6.0;
    Cz = diag(s2);
    Ct = eye(numel(t));
    noise = 'white-fallback';
end
cov = te_propagate_cov(bank, Cz, Ct, 'wave1');
grid = -cfg.c_grid;
e = te_cue(A, B, cov, grid, cfg.lam, 'form', 'wave1');

% 95 % CI: delete-one-group jackknife over J depth groups of moments
zc = bank.zc(bank.iz);
J = cfg.jk_groups;
edges = te_np_linspace(cfg.roi_z(1), cfg.roi_z(2), J + 1);
grp = sum(edges(:)' <= zc(:), 2) - 1;            % numpy searchsorted(..., side='right') - 1
grp = min(max(grp, 0), J - 1);
cj = [];
for j = 0:J - 1
    mk = grp ~= j;
    if sum(mk) >= 4 && any(~mk)                  % skip empty groups (no moments to delete)
        cs = cov_subset(cov, mk);
        ej = te_cue(A(mk), B(mk), cs, grid, cfg.lam, 'form', 'wave1', 'want_var', false);
        cj(end + 1) = ej.c; %#ok<AGROW>
    end
end
nj = numel(cj);
if nj >= 3 && all(isfinite(cj))
    se = sqrt((nj - 1) / nj * sum((cj - mean(cj)) .^ 2));
    h = cfg.t975(nj - 1) * se;
    lo = max(e.c - h, 1e-6);
    hi = e.c + h;
else
    se = NaN; lo = NaN; hi = NaN;
end
out.w1cue = struct('c', e.c, 'lo', lo, 'hi', hi, 'se_jk', se, 'n_jk', nj, 'c_jk', cj, 'ok', e.ok, ...
                   'lo_noise', e.lo_noise, 'hi_noise', e.hi_noise, 'noise', noise, 'fval', e.fval);
kE = 3.0 * cfg.rho / 1000.0;                       % E (kPa) = 3 rho c^2 / 1000
out.xcorr.E = kE * out.xcorr.c ^ 2;
out.xcorr.E_lo = kE * out.xcorr.lo ^ 2;
out.xcorr.E_hi = kE * out.xcorr.hi ^ 2;
out.w1cue.E = kE * out.w1cue.c ^ 2;
out.w1cue.E_lo = kE * out.w1cue.lo ^ 2;
out.w1cue.E_hi = kE * out.w1cue.hi ^ 2;
out.cue = e;
end

function cs = cov_subset(cov, mk)
cs = struct('S_AA', cov.S_AA(mk, mk), 'S_BB', cov.S_BB(mk, mk), 'S_AB', cov.S_AB(mk, mk));
cs.S_X = cs.S_AB + cs.S_AB';
end
