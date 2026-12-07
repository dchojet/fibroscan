function est = te_cue(A, B, cov, grid, lam, varargin)
%TE_CUE  Continuously-updated GMM (CUE) estimate of the weak-form parameter theta, with variance.
%
%   est = te_cue(A, B, cov, grid, lam)
%   est = te_cue(A, B, cov, grid, lam, 'form', 'wave1', 'want_var', true, 'kind', 'full', ...)
%
%   Objective Q(theta) = g' inv(S_lam(theta)) g, g = B - theta*A, S_lam = (1-lam)*Cov(g) + lam*diag(Cov(g))
%   (Cholesky; Q = Inf if not positive definite). Global scan over the sorted grid, then bounded Brent
%   refinement (fminbnd, TolX = 1e-6*(|lo|+|hi|)) between the neighbours of the best grid point
%   (port of core.gmm_cue). Variance: many-moment sandwich (core.gmm_variance) at theta_hat with
%   W = inv(S_lam(theta_hat)) and the errors-in-variables corrected denominator.
%
%   Inputs
%     A, B   M x 1 moments (te_moments);  cov  struct from te_propagate_cov
%     grid   theta values: for 'wave1' theta = -c (e.g. -cfg.c_grid), for 'wave2' theta = c^2
%     lam    shrinkage (cfg.lam = 0.1)
%   Options
%     'form'     'wave1' (default) | 'wave2'
%     'want_var' true (default) | false
%     'kind'     'full' (default) | 'diag' (ignore moment correlations)
%     'loss'     'quad' (default) | 'huber' (whitened-residual Huber loss, 'kappa' = 1.345)
%   Output struct est
%     p, c       theta_hat and speed (m/s): c = -p ('wave1') or sqrt(p) ('wave2')
%     var_p      sandwich variance of theta_hat;  lo_noise, hi_noise  95 % CI of c (noise only)
%     ok         true if the best grid point is interior (minimum not on the speed bounds)
%     grid, qs   scanned theta grid (sorted) and Q on it;  k  index of the best grid point
%     fval       Q(theta_hat);  Q  objective function handle;  nfev  Brent function evaluations
%
%   Example
%     cov = te_propagate_cov(bank, Cz, Ct);  [A, B] = te_moments(m.e, bank);
%     est = te_cue(A, B, cov, -cfg.c_grid, cfg.lam);
%     plot(-est.grid, est.qs, 'o-');  xlabel('c (m/s)');  ylabel('Q');

opts = struct('form', 'wave1', 'want_var', true, 'kind', 'full', 'loss', 'quad', 'kappa', 1.345);
opts = te_parse_opts(opts, varargin, 'te_cue');
A = A(:);
B = B(:);
Q = @(th) cue_objective(th, A, B, cov, lam, opts.kind, opts.loss, opts.kappa);
grid = sort(grid(:))';
qs = zeros(size(grid));
for i = 1:numel(grid)
    qs(i) = Q(grid(i));
end
[~, k] = min(qs);
lo = grid(max(k - 1, 1));
hi = grid(min(k + 1, numel(grid)));
xatol = 1e-6 * (abs(lo) + abs(hi));
oo = optimset('TolX', xatol, 'Display', 'off', 'MaxIter', 500, 'MaxFunEvals', 500);
[th, fval, ~, outp] = fminbnd(Q, lo, hi, oo);
ok = k > 1 && k < numel(grid);
var_p = NaN;
if opts.want_var
    if strcmpi(opts.kind, 'full')
        wk = 'full';
    else
        wk = 'diag';
    end
    W = gmm_weight(sg_of(cov, th), lam, wk);
    if all(isfinite(W(:)))
        WA = W * A;
        den = WA' * A - sum(sum(W .* cov.S_AA));
        var_p = gmm_variance(A, W, cov, th, den);
    end
end
est = struct('p', th, 'c', NaN, 'var_p', var_p, 'se_p', sqrt(var_p), 'ok', ok, 'form', opts.form, ...
             'lo_noise', NaN, 'hi_noise', NaN, 'grid', grid, 'qs', qs, 'k', k, 'fval', fval, ...
             'nfev', outp.funcCount, 'Q', Q);
if isfinite(th)
    if strcmpi(opts.form, 'wave1')
        est.c = -th;
    elseif th > 0
        est.c = sqrt(th);
    end
end
[est.lo_noise, est.hi_noise] = ci_c(th, var_p, opts.form);
end

function S = sg_of(cov, p)
% Cov(g(p)), g = B - p*A
S = cov.S_BB - p * cov.S_X + p * p * cov.S_AA;
end

function val = cue_objective(th, A, B, cov, lam, kind, loss, kappa)
g = B - th * A;
if strcmpi(kind, 'diag')
    r = g ./ sqrt(diag(cov.S_BB) - th * diag(cov.S_X) + th * th * diag(cov.S_AA));
else
    S = cov.S_AA * (th * th) - th * cov.S_X + cov.S_BB;      % in the order of MomentCov.g_shrunk
    d = diag(S);
    S = (1.0 - lam) * S;
    n = size(S, 1);
    S(1:n + 1:end) = d;
    [R, p] = chol(S);
    if p > 0
        val = Inf;
        return;
    end
    r = R' \ g;
end
if strcmpi(loss, 'quad')
    val = r' * r;
else
    a = abs(r);
    hub = 2 * kappa * a - kappa * kappa;
    hub(a <= kappa) = a(a <= kappa) .^ 2;
    val = sum(hub);
end
end

function W = gmm_weight(Sg, lam, kind)
n = size(Sg, 1);
if strcmpi(kind, 'diag')
    W = diag(1 ./ diag(Sg));
    return;
end
S = (1.0 - lam) * Sg;
S(1:n + 1:end) = diag(Sg);
[R, p] = chol(S);
if p > 0
    W = NaN(n);
    return;
end
Ri = R \ eye(n);
W = Ri * Ri';
end

function v = gmm_variance(A, W, cov, p, den)
% Many-moment sandwich: Var = [A'W Sg W A + tr(W S_ga W S_ga)] / den^2, S_ga = S_AB' - p*S_AA
if ~(den > 0)
    v = NaN;
    return;
end
Sg = sg_of(cov, p);
WA = W * A;
sig = WA' * Sg * WA;
WSga = W * (cov.S_AB' - p * cov.S_AA);
sig = sig + sum(sum(WSga .* WSga'));
v = sig / den ^ 2;
end

function [lo, hi] = ci_c(p, var_p, form)
zq = 1.959964;
lo = NaN; hi = NaN;
if ~isfinite(var_p) || ~isfinite(p) || var_p < 0
    return;
end
se = sqrt(var_p);
if strcmpi(form, 'wave1')
    lo = -p - zq * se;
    hi = -p + zq * se;
elseif p > 0
    lo = sqrt(max(p - zq * se, 1e-12));
    hi = sqrt(p + zq * se);
end
end
