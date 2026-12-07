function h = te_plot_result(res, varargin)
%TE_PLOT_RESULT  Plot an acquisition: RF M-mode and/or strain map with the fitted wave line and E.
%
%   te_plot_result(res)                      strain map + fitted line t = t0 + (z - z_ref)/c
%   te_plot_result(res, 'rf', rf)            adds the RF M-mode panel (log envelope)
%   h = te_plot_result(res, 'rf', rf, 'fig', f, 'cfg', cfg, 'title', 'acq 3')
%
%   The line uses the W1-CUE speed; its time offset t0 is the median of (arrival time of the
%   per-depth strain maximum - (z - z_ref)/c) over the ROI. The XCorr-TOF speed is drawn dashed
%   through the same reference point. The title reports c with its 95 % CI and E = 3*rho*c^2 (kPa).
%
%   Inputs
%     res   te_process output (fields map, final, xcorr, roi_t)
%   Options
%     'rf'    Ns x Nl RF matrix (optional M-mode panel);  'cfg'  te_config (for the RF depth axis)
%     'fig'   figure handle (default: new figure);  'title'  extra title text
%   Output: h  figure handle
%
%   Example
%     res = te_process(rf, cfg);  te_plot_result(res, 'rf', rf, 'cfg', cfg);

opts = struct('rf', [], 'cfg', [], 'fig', [], 'title', '');
opts = te_parse_opts(opts, varargin, 'te_plot_result');
cfg = opts.cfg;
if isempty(cfg)
    cfg = te_config();
end
if isempty(opts.fig)
    h = figure('Position', [100 100 560 * (1 + ~isempty(opts.rf)) 480]);
else
    h = figure(opts.fig);
    clf;
end
m = res.map;
f = res.final;
npan = 1 + ~isempty(opts.rf);
k = 1;
if ~isempty(opts.rf)
    subplot(1, npan, 1);
    env = abs(te_iq(opts.rf, cfg));
    zr = cfg.z0_mm + (0:size(env, 1) - 1) * cfg.c_us / (2 * cfg.fs_mhz);
    imagesc(m.t, zr, 20 * log10(env / max(env(:)) + 1e-6));
    caxis([-50 0]);
    colormap(gca, gray);
    xlabel('t (ms)'); ylabel('depth (mm)');
    title('RF M-mode (envelope, dB)');
    hold on;
    plot([m.t(1) m.t(end)], cfg.roi_z(1) * [1 1], 'y:', [m.t(1) m.t(end)], cfg.roi_z(2) * [1 1], 'y:');
    hold off;
    k = 2;
end
subplot(1, npan, k);
imagesc(m.t, m.z, m.e);
cl = max(abs(m.e(:))) * [-1 1];
if cl(2) > 0
    caxis(cl);
end
colorbar;
xlabel('t (ms)'); ylabel('depth (mm)');
hold on;
[zl, tl] = wave_line(m, res.roi_t, cfg.roi_z, f.c);
plot(tl, zl, 'k-', 'LineWidth', 2);
if isfinite(res.xcorr.c)
    [zx, tx] = wave_line(m, res.roi_t, cfg.roi_z, res.xcorr.c);
    plot(tx, zx, 'm--', 'LineWidth', 1.5);
end
plot([m.t(1) m.t(end)], cfg.roi_z(1) * [1 1], 'k:', [m.t(1) m.t(end)], cfg.roi_z(2) * [1 1], 'k:');
hold off;
ttl = sprintf('W1-CUE c = %.2f m/s [%.2f, %.2f]  E = %.1f kPa [%.1f, %.1f]', ...
              f.c, f.lo, f.hi, f.E, f.E_lo, f.E_hi);
if ~isempty(opts.title)
    ttl = [opts.title, ':  ', ttl];
end
title(ttl);
end

function [zl, tl] = wave_line(m, roi_t, roi_z, c)
zl = roi_z(:);
tl = NaN(2, 1);
if ~isfinite(c) || c <= 0
    return;
end
zi = find(m.z >= roi_z(1) - 1e-9 & m.z <= roi_z(2) + 1e-9);
ti = find(m.t >= roi_t(1) - 1e-9 & m.t <= roi_t(2) + 1e-9);
[~, j] = max(m.e(zi, ti), [], 2);
ta = reshape(m.t(ti(j)), [], 1);
zref = mean(roi_z);
t0 = median(ta - (m.z(zi) - zref) / c);
tl = t0 + (zl - zref) / c;
end
