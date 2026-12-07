function R = te_compare_estimators(U, z, t, cfg, varargin)
%TE_COMPARE_ESTIMATORS  Benchmark shear-wave speed estimators on the same depth-time map and ROI.
%
%   R = te_compare_estimators(U, z, t, cfg)
%   R = te_compare_estimators(U, z, t, cfg, 'methods', {'Peak-TOF', 'W1-CUE'}, 'seed', 1)
%
%   Ports of comparators.py plus the W1-CUE estimator of te_estimate:
%     'Peak-TOF'   per-depth time of the maximum (parabolic sub-sample) + OLS of t on z
%     'RANSAC-TOF' same arrival times, RANSAC line fit (300 draws, threshold 1.5 ms), OLS on inliers
%     'Radon-TOF'  maximum of the map summed along straight trajectories t = t0 + (z - z0)/c
%                  (160 log-spaced speeds, then a 41 x 21 local refinement)
%     'XCorr-TOF'  cross-correlation delays vs the ROI-centre trace (te_xcorr_tof)
%     'Phase-50Hz' phase gradient of the 50 Hz Fourier coefficient along depth
%     'W1-CUE'     weak-form CUE with jackknife CI (te_estimate)
%   ROI: depth cfg.roi_z, time [0, min(cfg.roi_t_max, t_end)].
%   RANSAC uses a portable Park-Miller generator seeded by 'seed', so results are identical in MATLAB
%   and Octave (but not to numpy's generator in the Python reference).
%
%   Inputs
%     U    Nz x Nt displacement or strain map (baseline removed);  z (mm);  t (ms);  cfg  te_config
%   Options
%     'methods'  cell array of estimator names (default: all six);  'seed'  RANSAC seed (default 1)
%     'f0_khz'   excitation frequency for the phase-gradient estimator (default 0.05 = 50 Hz)
%   Output: struct array R with fields name, c (m/s), lo, hi (95 % CI, NaN if none), ok, ms (runtime)
%
%   Example
%     m = te_strain_map(te_simulate_rf(2.0, 'seed', 3), te_config());
%     R = te_compare_estimators(m.e, m.z, m.t, te_config());
%     for k = 1:numel(R), fprintf('%-11s %.3f m/s\n', R(k).name, R(k).c); end

opts = struct('methods', {{'Peak-TOF', 'RANSAC-TOF', 'Radon-TOF', 'XCorr-TOF', 'Phase-50Hz', 'W1-CUE'}}, ...
              'seed', 1, 'f0_khz', 0.05);
opts = te_parse_opts(opts, varargin, 'te_compare_estimators');
z = z(:);
t = t(:)';
roi_z = cfg.roi_z;
roi_t = [0.0, min(cfg.roi_t_max, t(end))];
R = struct('name', {}, 'c', {}, 'lo', {}, 'hi', {}, 'ok', {}, 'ms', {});
for k = 1:numel(opts.methods)
    name = opts.methods{k};
    t0 = tic;
    switch name
        case 'Peak-TOF'
            [c, ci, ok] = peak_tof(U, z, t, roi_z, roi_t);
        case 'RANSAC-TOF'
            [c, ci, ok] = ransac_tof(U, z, t, roi_z, roi_t, opts.seed);
        case 'Radon-TOF'
            [c, ci, ok] = radon_tof(U, z, t, roi_z, roi_t);
        case 'XCorr-TOF'
            [c, ci, ok] = te_xcorr_tof(U, z, t, roi_z, roi_t);
        case 'Phase-50Hz'
            [c, ci, ok] = phase_velocity(U, z, t, roi_z, roi_t, opts.f0_khz);
        case 'W1-CUE'
            o = te_estimate(U, z, t, cfg);
            c = o.w1cue.c; ci = [o.w1cue.lo, o.w1cue.hi]; ok = o.w1cue.ok;
        otherwise
            error('te_compare_estimators:method', 'unknown estimator ''%s''', name);
    end
    R(end + 1) = struct('name', name, 'c', c, 'lo', ci(1), 'hi', ci(2), 'ok', logical(ok), ...
                        'ms', 1e3 * toc(t0)); %#ok<AGROW>
end
end

% ------------------------------------------------------------------------------------- estimators
function [zs, ta] = arrival_times(U, z, t, roi_z, roi_t)
zi = te_roi_idx(z, roi_z(1), roi_z(2));
ti = te_roi_idx(t, roi_t(1), roi_t(2));
sub = U(zi, ti);
[~, j] = max(sub, [], 2);
jj = min(max(j, 2), numel(ti) - 1);
r = (1:numel(zi))';
y0 = sub(sub2ind(size(sub), r, jj - 1));
y1 = sub(sub2ind(size(sub), r, jj));
y2 = sub(sub2ind(size(sub), r, jj + 1));
den = y0 - 2 * y1 + y2;
delta = zeros(size(den));
g = abs(den) > 1e-300;
delta(g) = 0.5 * (y0(g) - y2(g)) ./ den(g);
delta = min(max(delta, -0.5), 0.5);
dt = t(2) - t(1);
zs = z(zi);
tt = t(ti);
ta = reshape(tt(jj), [], 1) + delta * dt;
end

function [c, ci, ok] = peak_tof(U, z, t, roi_z, roi_t)
[zs, ta] = arrival_times(U, z, t, roi_z, roi_t);
[beta, se] = te_ols(zs, ta);
[c, ci, ok] = te_slope_to_speed(beta(2), se);
end

function [c, ci, ok] = ransac_tof(U, z, t, roi_z, roi_t, seed)
CB = [0.5 6.0];
thr = 1.5;
n_iter = 300;
[zs, ta] = arrival_times(U, z, t, roi_z, roi_t);
n = numel(zs);
[i1, st] = pm_randi(n, n_iter, seed);
i2 = pm_randi(n, n_iter, st);
best = [];
best_n = -1;
for k = 1:n_iter
    a = i1(k); b = i2(k);
    if zs(a) == zs(b)
        continue;
    end
    s = (ta(b) - ta(a)) / (zs(b) - zs(a));
    if ~(1 / CB(2) < s && s < 1 / CB(1))
        continue;
    end
    inl = abs(ta - (ta(a) + s * (zs - zs(a)))) < thr;
    kk = sum(inl);
    if kk > best_n
        best_n = kk;
        best = inl;
    end
end
if isempty(best) || best_n < 5
    c = NaN; ci = [NaN NaN]; ok = false;
    return;
end
[beta, se] = te_ols(zs(best), ta(best));
[c, ci, ok] = te_slope_to_speed(beta(2), se);
end

function [idx, state] = pm_randi(n, m, state)
% Park-Miller minimal-standard generator (exact in double precision): m integers in 1..n
state = mod(floor(abs(state)), 2147483647);
if state == 0
    state = 1;
end
idx = zeros(m, 1);
for k = 1:m
    state = mod(16807 * state, 2147483647);
    idx(k) = floor((state - 1) / 2147483646 * n) + 1;
end
idx = min(idx, n);
end

function [c, ci, ok] = phase_velocity(U, z, t, roi_z, roi_t, f0)
zi = te_roi_idx(z, roi_z(1), roi_z(2));
ti = te_roi_idx(t, roi_t(1), roi_t(2));
sub = U(zi, ti);
tt = t(ti);
X = sub * exp(-2i * pi * f0 * tt(:));
ph = te_unwrap_np(angle(X(:)), 1);
[beta, se] = te_ols(z(zi), ph);
k = 2 * pi * f0;
[c, ci, ok] = te_slope_to_speed(-beta(2) / k, se / k);
end

function [c, ci, ok] = radon_tof(U, z, t, roi_z, roi_t)
CB = [0.5 6.0];
zi = te_roi_idx(z, roi_z(1), roi_z(2));
zr = z(zi);
sub = U(zi, :);
dt = t(2) - t(1);
c_grid = exp(te_np_linspace(log(CB(1)), log(CB(2)), 160));
t0_grid = np_arange(roi_t(1), roi_t(2) * 0.75, dt * 2);
S = radon_score(sub, zr, t, roi_t, c_grid, t0_grid);
[k, l] = argmax_rowmajor(S);
c_f = te_np_linspace(c_grid(max(k - 1, 1)), c_grid(min(k + 1, numel(c_grid))), 41);
t_f = te_np_linspace(t0_grid(l) - 2 * dt, t0_grid(l) + 2 * dt, 21);
S2 = radon_score(sub, zr, t, roi_t, c_f, t_f);
[k2, ~] = argmax_rowmajor(S2);
c = c_f(k2);
ci = [NaN NaN];
ok = CB(1) * 1.01 < c && c < CB(2) * 0.99;
end

function x = np_arange(a, b, s)
% numpy.arange(a, b, s): ceil((b-a)/s) values a + i*s
n = max(ceil((b - a) / s), 0);
x = a + (0:n - 1) * s;
end

function S = radon_score(sub, zr, t, roi_t, cs, t0s)
% trajectories t = t0 + (z - z0)/c, linear interpolation along time; S(ic, it0) = sum over depth
nzr = numel(zr);
nt = numel(t);
dt = t(2) - t(1);
dzr = reshape(zr - zr(1), 1, 1, nzr);
T = reshape(t0s, 1, [], 1) + dzr ./ reshape(cs, [], 1, 1);       % nc x nt0 x nz
f = (T - t(1)) / dt;
i0 = min(max(floor(f), 0), nt - 2);
w = min(max(f - i0, 0), 1);
zid = repmat(reshape(1:nzr, 1, 1, nzr), size(T, 1), size(T, 2), 1);
v0 = sub(sub2ind(size(sub), zid, i0 + 1));
v1 = sub(sub2ind(size(sub), zid, i0 + 2));
val = (1 - w) .* v0 + w .* v1;
val(~(T >= roi_t(1) & T <= roi_t(2))) = 0;
S = sum(val, 3);
end

function [k, l] = argmax_rowmajor(S)
% first maximum in C (row-major) order, as numpy.unravel_index(argmax(S))
St = S.';
[~, idx] = max(St(:));
[l, k] = ind2sub(size(St), idx);
end
