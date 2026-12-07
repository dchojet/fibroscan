function [rf, truth] = te_simulate_rf(c, varargin)
%TE_SIMULATE_RF  Simulated transient-elastography RF acquisition (port of python_ref/rf_sim.py).
%
%   rf = te_simulate_rf(c)
%   [rf, truth] = te_simulate_rf(c, 'n_lines', 120, 'model', 'kv', 'probe_um', 1500, 'seed', 7, ...)
%
%   Point scatterers (fully developed speckle, density_per_mm per mm of depth) are displaced by a
%   known shear-wave field (peak amp_um) and observed by a probe that moves rigidly with the
%   vibrator (single-period 50 Hz sine of peak probe_um). Each A-line is the sum of Gaussian-modulated
%   pulses (centre f0, fractional -6 dB bandwidth bw) from all scatterers, plus white electronic
%   noise at snr_db, quantised to a 12-bit ADC range and returned as int16.
%
%   Inputs
%     c        shear-wave speed (m/s)
%   Options (defaults)
%     'n_lines' 160, 'n_samples' 2048, 'cfg' te_config() (fs, f0, c_us, prf, n_pre, z0 used),
%     'seed' [] (if given, rng(seed) is called first), 'model' 'plane' | 'spherical' | 'kv',
%     'amp_um' 30 (peak shear displacement, um), 'probe_um' 1000 (peak probe motion, um),
%     'snr_db' 30 (RF SNR, dB), 'density_per_mm' 20, 'bw' 0.6, 'eta' 2.0 (KV viscosity, mm^2/ms)
%   Outputs
%     rf     n_samples x n_lines int16 RF matrix (line n acquired at t = (n-1-n_pre)/prf ms)
%     truth  struct: c, t (ms), probe (mm, 1 x n_lines), zs (scatterer depths, mm), model
%
%   Note: numpy's random generator cannot be reproduced in MATLAB/Octave, so the realisations differ
%   from rf_sim.py for the same seed (the statistics are the same). For bit-exact comparisons use the
%   RF files in testdata/.
%
%   Example
%     rf = te_simulate_rf(2.0, 'n_lines', 160, 'seed', 1);     % 2048 x 160 int16
%     res = te_process(rf, te_config());  disp(res.final.c)

opts = struct('n_lines', 160, 'n_samples', 2048, 'cfg', [], 'seed', [], 'model', 'plane', ...
              'amp_um', 30.0, 'probe_um', 1000.0, 'snr_db', 30.0, 'density_per_mm', 20.0, ...
              'bw', 0.6, 'eta', 2.0);
opts = te_parse_opts(opts, varargin, 'te_simulate_rf');
cfg = opts.cfg;
if isempty(cfg)
    cfg = te_config();
end
if ~isempty(opts.seed)
    rng(opts.seed);
end
fs = cfg.fs_mhz; f0 = cfg.f0_mhz; cus = cfg.c_us;
ns_ = opts.n_samples;
nl = opts.n_lines;
zmax = cfg.z0_mm + ns_ * cus / (2 * fs);
nsc = floor(opts.density_per_mm * (zmax + 4));
zs = (cfg.z0_mm - 2) + ((zmax + 2) - (cfg.z0_mm - 2)) * rand(nsc, 1);
amp = randn(nsc, 1);
t = te_time_axis(nl, cfg);
zc = max(zs, 1.0);
switch lower(opts.model)
    case {'plane', 'spherical'}
        u = te_wave_field(opts.model, zc, t, c);
    case 'kv'
        zg = (0:ceil(max(85.0, max(zs) + 1) / 0.2) - 1)' * 0.2;      % numpy arange(0, zmax, 0.2)
        ug = te_wave_field('kv', zg, t, c, 'eta', opts.eta, 'dz', 0.2);
        u = interp1(zg, ug, min(max(zc, zg(1)), zg(end)), 'linear');
    otherwise
        error('te_simulate_rf:model', 'unknown model ''%s''', opts.model);
end
u = opts.amp_um * 1e-3 * u / max(max(abs(u(:))), 1e-30);           % mm, nsc x nl
src = te_wave_field('source', [], t);
p = opts.probe_um * 1e-3 * src / max(max(abs(src)), 1e-30);       % probe motion (mm)
sig_f = opts.bw * f0 / (2 * sqrt(2 * log(2)));
sig_t = 1.0 / (2 * pi * sig_f);                                    % us
half = ceil(3.5 * sig_t * fs);
tk = (0:ns_ - 1)' / fs + 2 * cfg.z0_mm / cus;                      % fast time (us)
off = -half:half;
rf = zeros(ns_, nl);
for n = 1:nl
    tau = 2 * (zs + u(:, n) - p(n)) / cus;
    k0 = te_rint((tau - tk(1)) * fs);
    idx = k0 + off;                                                % nsc x (2 half + 1), 0-based
    good = idx >= 0 & idx < ns_;
    dtk = tk(min(max(idx, 0), ns_ - 1) + 1) - tau;
    if isvector(dtk) && size(idx, 1) == 1
        dtk = reshape(dtk, size(idx));
    end
    val = amp .* exp(-0.5 * (dtk / sig_t) .^ 2) .* cos(2 * pi * f0 * dtk);
    rf(:, n) = accumarray(idx(good) + 1, val(good), [ns_ 1]);
end
rms = sqrt(mean(rf(:) .^ 2));
rf = rf + randn(size(rf)) * rms * 10 ^ (-opts.snr_db / 20);
scale = 0.5 * 2047 / max(abs(rf(:)));
rf = int16(min(max(te_rint(rf * scale), -2048), 2047));
truth = struct('c', c, 't', t, 'probe', p, 'zs', zs, 'model', opts.model, 'amp_um', opts.amp_um, ...
               'probe_um', opts.probe_um, 'snr_db', opts.snr_db);
end
