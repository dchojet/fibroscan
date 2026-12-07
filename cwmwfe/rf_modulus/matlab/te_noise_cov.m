function [Cz, Ct, info] = te_noise_cov(Ub, Nt, model, max_lag_t, max_lag_z)
%TE_NOISE_COV  Separable noise covariance Cz (depth) x Ct (time) from a pre-excitation block.
%
%   [Cz, Ct, info] = te_noise_cov(Ub, Nt)                        model 'separable' (default)
%   [Cz, Ct, info] = te_noise_cov(Ub, Nt, model, max_lag_t, max_lag_z)
%
%   Port of core.estimate_noise_cov (offset-free, no centring):
%     * depth-wise scale s_i from the long-lag difference D = U(t+K) - U(t), K = floor(Nb/2):
%       winsorised mean square, smoothed across depth by a quadratic fit (variance domain);
%     * temporal / depth correlations from robust variograms rho(k) = 1 - gamma(k),
%       gamma(k) = 0.5*(1.4826*median|x(.+k) - x(.)|)^2 on standardised data (depth variogram on D).
%   model 'separable'    : Matern correlation (nu in {1/2, 3/2, 5/2, inf}, range ell on a 160-point log
%                          grid 0.05..60 samples) least-squares fitted to the variograms (default);
%         'nonparametric': flat-top tapered empirical correlations projected to the nearest PSD
%                          Toeplitz correlation matrix;
%         'white'        : depth-wise variances only (Ct = identity).
%
%   Inputs
%     Ub         Nz x Nb baseline block (map columns with t < 0), same units as the map
%     Nt         number of time samples of the full map (size of Ct)
%     model      'separable' | 'nonparametric' | 'white'
%     max_lag_t  maximum temporal lag (samples, default 40);  max_lag_z  depth lag (default 20)
%   Outputs
%     Cz    Nz x Nz depth covariance (map units^2);  Ct  Nt x Nt temporal correlation
%     info  struct: s (depth s.d. profile), rz, rt (empirical correlations), fit_z, fit_t
%           ([ell nu] of the Matern fits, 'separable' only)
%
%   Example
%     base = m.t < 0;
%     [Cz, Ct] = te_noise_cov(m.e(:, base), numel(m.t));

if nargin < 3 || isempty(model)
    model = 'separable';
end
if nargin < 4 || isempty(max_lag_t)
    max_lag_t = 40;
end
if nargin < 5 || isempty(max_lag_z)
    max_lag_z = 20;
end
[Nz, Nb] = size(Ub);
K = floor(Nb / 2);
D = Ub(:, K + 1:end) - Ub(:, 1:end - K);
sg = 1.4826 * median(abs(D(:))) / sqrt(2.0);
v = 0.5 * mean(min(D .* D, (5 * sqrt(2.0) * sg) ^ 2), 2);
zi = te_np_linspace(-1, 1, Nz)';
v = polyval(polyfit(zi, v, 2), zi);
s = sqrt(max(v, 1e-3 * max(v)));
info = struct('s', s, 'rz', [], 'rt', [], 'fit_z', [], 'fit_t', [], 'model', model);
if strcmpi(model, 'white')
    Cz = diag(s .^ 2);
    Ct = eye(Nt);
    return;
end
Xs = Ub ./ s;
Lt = min(max_lag_t, Nb - 2);
rt = ones(Lt + 1, 1);
for k = 1:Lt
    rt(k + 1) = 1 - vgamma(Xs(:, k + 1:end) - Xs(:, 1:Nb - k));
end
Ds = D ./ (sqrt(2.0) * s);
Lz = min(max_lag_z, Nz - 2);
rz = ones(Lz + 1, 1);
for k = 1:Lz
    rz(k + 1) = 1 - vgamma(Ds(k + 1:end, :) - Ds(1:Nz - k, :));
end
info.rz = rz;
info.rt = rt;
switch lower(model)
    case 'nonparametric'
        rt = rt .* flat_top(Lt);
        rz = rz .* flat_top(Lz);
        Rz = nearest_psd_toeplitz(rz, Nz);
        Rt = nearest_psd_toeplitz(rt, Nt);
    case 'separable'
        [fz, info.fit_z] = matern_fit(rz);
        [ft, info.fit_t] = matern_fit(rt);
        Rz = toeplitz(fz((0:Nz - 1)'));
        Rt = toeplitz(ft((0:Nt - 1)'));
    otherwise
        error('te_noise_cov:model', 'unknown noise model ''%s''', model);
end
Cz = s .* Rz .* s';
Ct = Rt;
end

function g = vgamma(d)
g = 0.5 * (1.4826 * median(abs(d(:)))) ^ 2;
end

function w = flat_top(L)
k = (0:L)';
w = ones(L + 1, 1);
h = L / 2;
m = k > h;
w(m) = 0.5 * (1 + cos(pi * (k(m) - h) / (L + 1 - h)));
end

function R = nearest_psd_toeplitz(r, n)
col = zeros(n, 1);
nn = min(n, numel(r));
col(1:nn) = r(1:nn);
R = toeplitz(col);
R = (R + R') / 2;
[V, Dg] = eig(R);
w = diag(Dg);
w = max(w, 1e-6 * max(w));
R = (V .* w') * V';
d = sqrt(diag(R));
R = R ./ (d * d');
end

function [f, par] = matern_fit(r)
% Least-squares Matern fit (core.matern_fit): nu outer loop, ell inner loop, strict improvement.
k = (0:numel(r) - 1)';
nus = [0.5 1.5 2.5 Inf];
ells = exp(te_np_linspace(log(0.05), log(60.0), 160));
best = Inf;
par = [NaN NaN];
for nu = nus
    for ell = ells
        err = sum((te_matern(k(2:end), ell, nu) - r(2:end)) .^ 2);
        if err < best
            best = err;
            par = [ell nu];
        end
    end
end
f = @(d) te_matern(d, par(1), par(2));
end
