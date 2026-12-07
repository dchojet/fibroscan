function cfg = te_config(varargin)
%TE_CONFIG  Default configuration of the RF -> elastic-modulus pipeline (SPEC.md section 2).
%
%   cfg = te_config()                      returns the defaults
%   cfg = te_config('name', value, ...)    overrides selected fields
%   cfg = te_config(cfg0, 'name', value)   starts from an existing struct cfg0
%
%   The acquisition values (fs_mhz, f0_mhz, prf_khz, n_pre, z0_mm) are ASSUMPTIONS and must be
%   replaced by the values of the device that recorded the RF data (see README.md).
%
%   Fields (units):
%     fs_mhz          RF sampling rate (MHz)                         20.0   (device)
%     f0_mhz          transducer centre frequency (MHz)              3.5    (device)
%     c_us            speed of sound (mm/us)                         1.54
%     prf_khz         A-line rate (kHz)                              2.0    (device)
%     z0_mm           depth of RF sample 0 (mm)                      0.0    (device)
%     n_pre           A-lines acquired before the push (t < 0)       20     (device)
%     dec             IQ decimation factor                           4
%     lpf_taps        IQ low-pass length (odd)                       31
%     lpf_cut_mhz     IQ low-pass cut-off (MHz)                      2.0
%     loupas_half_mm  Loupas depth half-window (mm)                  1.0
%     strain_half_mm  strain least-squares half-window (mm)          2.5
%     z_out           output depth grid [start stop step] (mm)       [20 70 0.5]
%     roi_z           estimation depth ROI [lo hi] (mm)              [25 65]
%     roi_t_max       end of the time ROI (ms); ROI = [0, min(roi_t_max, t_end)]   90
%     bank            test-function bank (SPEC section 2)                          'full'
%                       'full'    hz (4,7,12) mm x ht (3,6,10) ms, M = 555/375 (160/120 lines), PC
%                       'mid'     hz (4,7,12) x ht (6,10),  M = 225/150, recommended on the STM32
%                       'compact' hz (7,12) x ht (6,10),    M = 90/60,   STM32 fast option
%                     te_process also accepts 'both' (full + compact), 'all' (full, mid, compact)
%                     or a cell array of bank names; its final estimate is the first bank's.
%     disp            displacement mode: 'ref' (vs line 0) or 'incremental'        'ref'
%     noise_model     noise covariance: 'separable' (Matern), 'white', 'nonparametric'
%     lam             CUE shrinkage lambda                           0.1
%     q               test-function order, psi(s) = (1-s^2)^q        6
%     jk_groups       depth groups for the jackknife CI              5
%     rho             density (kg/m^3); E (kPa) = 3*rho*c^2/1000     1000
%     align_ncand     motion-tracking candidates P + j*lambda/2, j = -n..n          2
%     align_nfine     phase refinement steps per candidate           2
%     align_margin_mm depth margin excluded from the alignment correlation (mm)  1.5
%     banks           struct: banks.full / banks.mid / banks.compact = {hz_list (mm), ht_list (ms)}
%     c_grid          CUE grid: 20 log-spaced speeds 0.5..6 m/s
%     pulse_ms        duration of the vibrator push (ms), XCorr window check       20
%     t975            Student-t 0.975 quantiles for 1..9 degrees of freedom
%
%   Example:
%     cfg = te_config('fs_mhz', 50, 'f0_mhz', 3.5, 'prf_khz', 6, 'n_pre', 20);
%     res = te_process(rf, cfg);

cfg = struct();
cfg.fs_mhz = 20.0;
cfg.f0_mhz = 3.5;
cfg.c_us = 1.54;
cfg.prf_khz = 2.0;
cfg.z0_mm = 0.0;
cfg.n_pre = 20;
cfg.dec = 4;
cfg.lpf_taps = 31;
cfg.lpf_cut_mhz = 2.0;
cfg.loupas_half_mm = 1.0;
cfg.strain_half_mm = 2.5;
cfg.z_out = [20.0 70.0 0.5];
cfg.roi_z = [25.0 65.0];
cfg.roi_t_max = 90.0;
cfg.bank = 'full';
cfg.disp = 'ref';
cfg.noise_model = 'separable';
cfg.lam = 0.1;
cfg.q = 6;
cfg.jk_groups = 5;
cfg.rho = 1000.0;
cfg.align_ncand = 2;
cfg.align_nfine = 2;
cfg.align_margin_mm = 1.5;
cfg.banks = struct('full', {{[4.0 7.0 12.0], [3.0 6.0 10.0]}}, ...
                   'mid', {{[4.0 7.0 12.0], [6.0 10.0]}}, ...
                   'compact', {{[7.0 12.0], [6.0 10.0]}});
cfg.c_grid = exp(te_np_linspace(log(0.5), log(6.0), 20));
cfg.pulse_ms = 20.0;
cfg.t975 = [12.7062 4.3027 3.1824 2.7764 2.5706 2.4469 2.3646 2.3060 2.2622];

k = 1;
if nargin >= 1 && isstruct(varargin{1})
    base = varargin{1};
    fn = fieldnames(base);
    for i = 1:numel(fn)
        cfg.(fn{i}) = base.(fn{i});
    end
    k = 2;
end
if mod(nargin - k + 1, 2) ~= 0
    error('te_config:args', 'overrides must be name/value pairs');
end
for i = k:2:nargin
    name = varargin{i};
    if ~ischar(name)
        error('te_config:args', 'parameter names must be char');
    end
    if ~isfield(cfg, name)
        error('te_config:unknown', 'unknown configuration field ''%s''', name);
    end
    cfg.(name) = varargin{i + 1};
end
end
