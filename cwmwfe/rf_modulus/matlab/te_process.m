function res = te_process(rf, cfg, varargin)
%TE_PROCESS  One acquisition: RF matrix -> shear-wave speed and Young's modulus (te_ref.process).
%
%   res = te_process(rf)
%   res = te_process(rf, cfg)
%   res = te_process(rf, cfg, 'name', value, ...)    (name/value pairs override cfg fields)
%
%   Runs te_strain_map (IQ, motion alignment, displacement, strain, baseline) and te_estimate
%   (W1-CUE with jackknife CI = final estimate, XCorr-TOF secondary). cfg.bank selects the
%   test-function bank:
%     'full'     (PC default, M = 555/375 for 160/120 lines)
%     'mid'      (recommended on the STM32, M = 225/150)
%     'compact'  (STM32 fast option, M = 90/60)
%     'both'     = {'full', 'compact'};  'all' = {'full', 'mid', 'compact'};  or a cell array of names:
%                every listed bank is evaluated (res.by_bank.<name>) and the final estimate is the
%                first one's.
%
%   Inputs
%     rf   Ns x Nl RF matrix (int16 or double), Ns = 2048 samples per A-line, Nl = 160 or 120 A-lines
%     cfg  configuration from te_config (fs_mhz, f0_mhz, prf_khz, n_pre, z0_mm MUST match the device)
%   Output struct res
%     final  W1-CUE estimate: c, lo, hi (m/s, 95 % jackknife CI), E, E_lo, E_hi (kPa), ok, ...
%     w1cue, xcorr, M, roi_t, bank, cue   as returned by te_estimate (first bank)
%     map    struct from te_strain_map (z, t, u, e, probe, fbar, ...)
%     by_bank  (several banks only) te_estimate output for each bank
%     timing   ms_rf_stage, ms_estimation (wall-clock, ms)
%
%   Example
%     rf  = te_read_rf('rf_n160_c2.bin', 2048);         % 2048 x 160
%     res = te_process(rf, te_config());
%     fprintf('E = %.2f kPa  [%.2f, %.2f]\n', res.final.E, res.final.E_lo, res.final.E_hi);
%     res = te_process(rf, te_config('bank', 'all'));  disp(res.by_bank.mid.w1cue.c)

if nargin < 2 || isempty(cfg)
    cfg = te_config();
end
if ~isempty(varargin)
    cfg = te_config(cfg, varargin{:});
end
banks = cfg.bank;
if ischar(banks)
    switch lower(banks)
        case 'both'
            banks = {'full', 'compact'};
        case 'all'
            banks = {'full', 'mid', 'compact'};
        otherwise
            banks = {banks};
    end
end
t0 = tic;
m = te_strain_map(rf, cfg);
ms_rf = 1e3 * toc(t0);
t1 = tic;
by = struct();
for k = 1:numel(banks)
    cb = cfg;
    cb.bank = banks{k};
    by.(banks{k}) = te_estimate(m.e, m.z, m.t, cb);
end
ms_est = 1e3 * toc(t1);
res = by.(banks{1});
if numel(banks) > 1
    res.by_bank = by;
end
res.final = res.w1cue;
res.map = m;
res.timing = struct('ms_rf_stage', ms_rf, 'ms_estimation', ms_est);
end
