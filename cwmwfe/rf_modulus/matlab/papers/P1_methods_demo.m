%P1_METHODS_DEMO  Paper P1 (weak-form CUE estimator): W1-CUE on an RF acquisition and on a displacement map.
%
%   Part A: a simulated 2048 x 160 RF acquisition (plane shear wave, 2 m/s, probe motion 1 mm) is
%           processed end to end (te_process): strain map -> W1-CUE speed, 95 % jackknife CI, E.
%   Part B: a depth-time displacement map on the P1/P2 export grid (20-70 mm x -10..90 ms at 6 kHz)
%           with spatially/temporally correlated, depth-heteroscedastic noise (model N3, 15 dB):
%           the weak-form moments, Matern noise covariance and CUE objective are shown step by step.
%   Both parts plot the CUE objective Q(c) (grid scan + Brent refinement) with the estimate and CI.
%
%   Run:  cd rf_modulus/matlab/papers;  P1_methods_demo

here = fileparts(mfilename('fullpath'));
addpath(fullfile(here, '..'));
rng(11);

%% Part A -- RF acquisition -> W1-CUE
cfg = te_config();                                    % bank 'full' (paper P1 bank), device defaults
c_true = 2.0;
rf = te_simulate_rf(c_true, 'n_lines', 160, 'probe_um', 1000, 'snr_db', 25, 'amp_um', 30);
res = te_process(rf, cfg);
f = res.final;
fprintf('P1/A  RF 2048x160, true c = %.2f m/s\n', c_true);
fprintf('      W1-CUE c = %.3f m/s, 95%% CI [%.3f, %.3f] (jackknife, J = %d), E = %.2f kPa [%.2f, %.2f]\n', ...
        f.c, f.lo, f.hi, f.n_jk, f.E, f.E_lo, f.E_hi);
fprintf('      noise-only sandwich CI [%.3f, %.3f];  XCorr-TOF %.3f m/s (valid = %d);  M = %d moments\n', ...
        f.lo_noise, f.hi_noise, res.xcorr.c, res.xcorr.ok, res.M);
te_plot_result(res, 'rf', rf, 'cfg', cfg, 'title', 'P1/A');

%% Part B -- displacement map -> W1-CUE, step by step
z = (20:0.5:70)';                                     % mm
t = -10:1/6:90;                                       % ms (6 kHz frame rate)
u = te_wave_field('plane', z, t, c_true);             % noise-free field, unit source amplitude
% correlated noise: Gaussian smoothing (sigma 2 samples in depth, 4 in time), s.d. x3 over depth
Fz = exp(-0.5 * (((1:numel(z))' - (1:numel(z))) / 2.0) .^ 2);  Fz = Fz ./ sqrt(sum(Fz .^ 2, 2));
Ft = exp(-0.5 * (((1:numel(t))' - (1:numel(t))) / 4.0) .^ 2);  Ft = Ft ./ sqrt(sum(Ft .^ 2, 2));
s_shape = exp(log(3) * (z - z(1)) / (z(end) - z(1)));
roi = z >= 25 & z <= 65;
level = 1 / 10 ^ (15 / 20) / sqrt(mean(s_shape(roi) .^ 2));   % 15 dB w.r.t. the unit peak
U = u + (level * s_shape) .* (Fz * randn(numel(z), numel(t)) * Ft');
U = U - median(U(:, t < 0), 2);                       % documented baseline-offset removal

cfgB = te_config('bank', 'full');
roi_t = [0, min(cfgB.roi_t_max, t(end))];
hb = cfgB.banks.full;
bank = te_bank(z, t, cfgB.roi_z, roi_t, hb{1}, hb{2}, 1.0, cfgB.q);      % test functions
[A, B] = te_moments(U, bank, 'wave1');                                   % weak-form moments
[Cz, Ct, info] = te_noise_cov(U(:, t < 0), numel(t), 'separable');      % Matern noise model
cov = te_propagate_cov(bank, Cz, Ct, 'wave1');                           % exact moment covariance
est = te_cue(A, B, cov, -cfgB.c_grid, cfgB.lam);                        % CUE: grid + fminbnd
outB = te_estimate(U, z, t, cfgB);                                       % same + jackknife CI
fprintf('P1/B  displacement map %dx%d, N3 noise 15 dB, true c = %.2f m/s, M = %d\n', ...
        numel(z), numel(t), c_true, bank.M);
fprintf('      Matern fits: depth ell = %.2f samples (nu = %g), time ell = %.2f samples (nu = %g)\n', ...
        info.fit_z(1), info.fit_z(2), info.fit_t(1), info.fit_t(2));
fprintf('      W1-CUE c = %.4f m/s, sandwich CI [%.4f, %.4f], jackknife CI [%.4f, %.4f]\n', ...
        est.c, est.lo_noise, est.hi_noise, outB.w1cue.lo, outB.w1cue.hi);

%% Objective curves Q(c)
figure('Name', 'P1 CUE objective');
cases = {res.cue, est};
labels = {'A (RF)', 'B (displacement map)'};
for k = 1:2
    e = cases{k};
    cc = linspace(max(0.5, 0.6 * e.c), min(6, 1.6 * e.c), 200);
    qq = arrayfun(e.Q, -cc);
    subplot(1, 2, k);
    semilogx(-e.grid, e.qs, 'o', cc, qq, '-', e.c, e.fval, 'r*');
    hold on;
    yl = ylim();
    if k == 1
        lo = f.lo; hi = f.hi;
    else
        lo = outB.w1cue.lo; hi = outB.w1cue.hi;
    end
    plot([lo lo], yl, 'r:', [hi hi], yl, 'r:');
    hold off;
    xlabel('c (m/s)'); ylabel('Q(c) = g'' S^{-1} g');
    title(sprintf('%s: c = %.3f m/s [%.3f, %.3f]', labels{k}, e.c, lo, hi));
    legend('20-point grid', 'Q (dense)', 'Brent optimum', '95 % CI', 'Location', 'north');
end
