%P5_REVIEW_TUTORIAL  Paper P5 (review): step-by-step tutorial figure RF -> IQ -> displacement -> strain
%   -> speed -> E, built from the individual toolbox stages on one simulated 2048 x 160 acquisition.
%
%   Panels: (a) one RF A-line and its envelope, (b) IQ M-mode (envelope in dB over slow time),
%   (c) probe (rigid) motion tracked by te_align and tissue displacement at three depths,
%   (d) displacement map, (e) strain map with the fitted wave line, (f) CUE objective Q(c) with the
%   speed estimate, its 95 % CI and the modulus E = 3 rho c^2.
%
%   Run:  cd rf_modulus/matlab/papers;  P5_review_tutorial

here = fileparts(mfilename('fullpath'));
addpath(fullfile(here, '..'));
rng(5);
cfg = te_config();
c_true = 2.0;
rf = te_simulate_rf(c_true, 'n_lines', 160, 'probe_um', 1200, 'snr_db', 25, 'amp_um', 30);

% 1. IQ demodulation (full rate): Y = 2 LPF{rf exp(-j 2 pi f0 t)}
Y = te_iq(rf, cfg);
% 2. probe-motion tracking and alignment (Keys cubic shift), decimation by cfg.dec
[X, P, fbar, zd] = te_align(Y, cfg);
% 3. Loupas phase vs line 1 -> axial displacement (mm) on the output grid
[u, z] = te_displacement(X, zd, cfg);
% 4. strain = local LS depth slope; 5. baseline (t < 0) median removal
e = te_strain(u, z, cfg);
t = te_time_axis(size(rf, 2), cfg);
e = e - median(e(:, t < 0), 2);
u = u - median(u(:, t < 0), 2);
% 6. W1-CUE speed with jackknife CI, 7. Young's modulus
out = te_estimate(e, z, t, cfg);
w = out.w1cue;
fprintf('P5: fbar = %.3f MHz, max probe motion %.2f mm, W1-CUE c = %.3f m/s [%.3f, %.3f], E = %.2f kPa [%.2f, %.2f]\n', ...
        fbar, max(abs(P)), w.c, w.lo, w.hi, w.E, w.E_lo, w.E_hi);

figure('Name', 'P5 tutorial', 'Position', [50 50 1400 800]);
zr = cfg.z0_mm + (0:size(rf, 1) - 1)' * cfg.c_us / (2 * cfg.fs_mhz);
n0 = cfg.n_pre + 1;                                   % the line at t = 0
subplot(2, 3, 1);
plot(zr, double(rf(:, n0)), 'Color', [0.6 0.6 0.6]); hold on;
plot(zr, abs(Y(:, n0)), 'b', 'LineWidth', 1); hold off;
xlim([15 75]); xlabel('depth (mm)'); ylabel('RF (ADC units)');
title('(a) A-line: RF and envelope |IQ|');
subplot(2, 3, 2);
env = abs(Y);
imagesc(t, zr, 20 * log10(env / max(env(:)) + 1e-6)); caxis([-50 0]); colormap(gca, gray);
xlabel('t (ms)'); ylabel('depth (mm)'); title('(b) IQ M-mode (dB)');
h3 = subplot(2, 3, 3);                                 % panel (c): two stacked axes in this cell
p3 = get(h3, 'Position');
delete(h3);
iz = [find(z >= 30, 1), find(z >= 45, 1), find(z >= 60, 1)];
axes('Position', [p3(1), p3(2) + 0.55 * p3(4), p3(3), 0.45 * p3(4)]);
plot(t, 1e3 * P, 'b', 'LineWidth', 1);
xlim([t(1) t(end)]); set(gca, 'XTickLabel', []);
ylabel('probe P (\mum)');
title('(c) tracked probe motion / tissue displacement');
axes('Position', [p3(1), p3(2), p3(3), 0.45 * p3(4)]);
plot(t, 1e3 * u(iz, :)');
xlim([t(1) t(end)]);
xlabel('t (ms)'); ylabel(sprintf('u at %g/%g/%g mm (\\mum)', z(iz(1)), z(iz(2)), z(iz(3))));
legend(arrayfun(@(k) sprintf('%g mm', z(k)), iz, 'UniformOutput', false), 'Location', 'northeast');
subplot(2, 3, 4);
imagesc(t, z, 1e3 * u); colorbar;
xlabel('t (ms)'); ylabel('depth (mm)'); title('(d) displacement u (\mum)');
subplot(2, 3, 5);
imagesc(t, z, e); colorbar; hold on;
zi = find(z >= cfg.roi_z(1) & z <= cfg.roi_z(2));
ti = find(t >= 0);
[~, j] = max(e(zi, ti), [], 2);
ta = reshape(t(ti(j)), [], 1);
zref = mean(cfg.roi_z);
t0 = median(ta - (z(zi) - zref) / w.c);
plot(t0 + (cfg.roi_z - zref) / w.c, cfg.roi_z, 'k-', 'LineWidth', 2); hold off;
xlabel('t (ms)'); ylabel('depth (mm)'); title(sprintf('(e) strain, fitted line c = %.2f m/s', w.c));
subplot(2, 3, 6);
cue = out.cue;
cc = linspace(0.5, 6, 300);
semilogx(-cue.grid, cue.qs, 'o', cc, arrayfun(cue.Q, -cc), '-'); hold on;
yl = ylim();
plot([w.lo w.lo], yl, 'r:', [w.hi w.hi], yl, 'r:', w.c, cue.fval, 'r*'); hold off;
xlabel('c (m/s)'); ylabel('CUE objective Q(c)');
title(sprintf('(f) c = %.2f m/s [%.2f, %.2f] -> E = 3\\rhoc^2 = %.1f kPa', w.c, w.lo, w.hi, w.E));
