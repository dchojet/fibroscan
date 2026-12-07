function all_ok = run_tests(varargin)
%RUN_TESTS  Conformance tests of the MATLAB/Octave toolbox against the Python reference (SPEC section 6).
%
%   run_tests              all sections, prints a PASS/FAIL table with the max differences
%   ok = run_tests('quick') reference cases only (skips options/comparators and STM32 sections)
%
%   Section 1 (testdata/, every case in manifest.json): RF .bin reader, probe track P, fbar,
%   displacement u, strain e, moments A/B (both banks), noise covariance Cz/Ct, and the final W1-CUE
%   speed, jackknife CI and XCorr-TOF speed for both banks (+ flags), with the SPEC tolerances:
%     P <= 1e-4 mm;  u, e <= 1e-3 * max|ref|;  A, B relative L2 <= 1e-3;  Cz, Ct relative Frobenius
%     <= 1e-3;  c <= 1e-3 m/s;  CI ends <= 5e-3 m/s;  XCorr c <= 1e-3 m/s.
%   Section 2 (tests/extra_refs.mat from make_extra_refs.py): 'incremental' displacement, 'white' and
%   'nonparametric' noise models, CUE kind 'diag' / loss 'huber', comparators (Peak, Phase, Radon,
%   XCorr) and the forward models (plane, spherical, Kelvin-Voigt FDTD, layered FDTD).
%   Section 3: STM32 protocol (test_stm32_protocol: CRC, packing, loopback via the board emulator).
%
%   Example (Octave):  octave-cli --eval "cd('rf_modulus/matlab/tests'); run_tests"

quick = any(strcmpi(varargin, 'quick'));
here = fileparts(mfilename('fullpath'));
root = fileparts(here);
addpath(root);
tdir = fullfile(root, '..', 'testdata');
man = jsondecode(fileread(fullfile(tdir, 'manifest.json')));
cases = fieldnames(man.cases);
rows = cell(0, 5);                                   % {case, quantity, maxdiff, tol, pass}
tstart = tic;
times = zeros(numel(cases), 4);

fprintf('\n=== Section 1: reference cases (testdata/) ===\n');
for ic = 1:numel(cases)
    cn = cases{ic};
    mc = man.cases.(cn);
    ref = load(fullfile(tdir, ['ref_' cn '.mat']));
    rf = te_read_rf(fullfile(tdir, ['rf_' cn '.bin']), mc.n_samples, mc.n_lines);
    rows = add(rows, cn, 'rf .bin == .mat (int16)', max(abs(double(rf(:)) - double(ref.rf(:)))), 0);
    cfg = te_config();
    t0 = tic;
    m = te_strain_map(rf, cfg);
    times(ic, 1) = toc(t0);
    rows = add(rows, cn, 'probe track P (mm)', maxabs(m.probe, ref.P), 1e-4);
    rows = add(rows, cn, 'fbar (MHz)', abs(m.fbar - mc.fbar), 1e-6);
    rows = add(rows, cn, 'u / max|u|', maxabs(m.u, ref.u) / max(abs(ref.u(:))), 1e-3);
    rows = add(rows, cn, 'e / max|e|', maxabs(m.e, ref.e) / max(abs(ref.e(:))), 1e-3);
    rows = add(rows, cn, 'z, t axes', max(maxabs(m.z, ref.z), maxabs(m.t, ref.t)), 1e-12);
    base = m.t < 0;
    [Cz, Ct] = te_noise_cov(m.e(:, base), numel(m.t), 'separable');
    rows = add(rows, cn, 'Cz rel. Frobenius', relfro(Cz, ref.Cz), 1e-3);
    rows = add(rows, cn, 'Ct rel. Frobenius', relfro(Ct, ref.Ct), 1e-3);
    banks = {'full', 'mid', 'compact'};
    for ib = 1:numel(banks)
        bk = banks{ib};
        cfgb = te_config('bank', bk);
        roi_t = [0, min(cfgb.roi_t_max, m.t(end))];
        hb = cfgb.banks.(bk);
        bank = te_bank(m.z, m.t, cfgb.roi_z, roi_t, hb{1}, hb{2}, 1.0, cfgb.q);
        [A, B] = te_moments(m.e, bank, 'wave1');
        Ar = ref_array(ref, tdir, cn, ['A_' bk], mc);
        Br = ref_array(ref, tdir, cn, ['B_' bk], mc);
        rows = add(rows, cn, sprintf('A_%s rel. L2 (M=%d)', bk, bank.M), relfro(A, Ar), 1e-3);
        rows = add(rows, cn, sprintf('B_%s rel. L2', bk), relfro(B, Br), 1e-3);
        t1 = tic;
        out = te_estimate(m.e, m.z, m.t, cfgb);
        times(ic, 1 + ib) = toc(t1);
        es = mc.estimates.(bk);
        w = out.w1cue; wr = es.w1cue;
        rows = add(rows, cn, sprintf('%s W1-CUE c (m/s)', bk), abs(w.c - wr.c), 1e-3);
        rows = add(rows, cn, sprintf('%s W1-CUE CI ends (m/s)', bk), max(abs([w.lo - wr.lo, w.hi - wr.hi])), 5e-3);
        rows = add(rows, cn, sprintf('%s W1 sandwich CI (m/s)', bk), ...
                   max(abs([w.lo_noise - wr.lo_noise, w.hi_noise - wr.hi_noise])), 5e-3);
        rows = add(rows, cn, sprintf('%s W1 c_jk (m/s)', bk), maxabs(w.c_jk, wr.c_jk), 5e-3);
        rows = add(rows, cn, sprintf('%s E (kPa, rel)', bk), abs(w.E - wr.E) / wr.E, 1e-3);
        rows = add(rows, cn, sprintf('%s XCorr c (m/s)', bk), abs(out.xcorr.c - es.xcorr.c), 1e-3);
        fl = [out.M == es.M, w.ok == wr.ok, w.n_jk == wr.n_jk, out.xcorr.ok == es.xcorr.ok, ...
              out.xcorr.window_ok == es.xcorr.window_ok, strcmp(w.noise, wr.noise)];
        rows = add(rows, cn, sprintf('%s M / flags equal', bk), sum(~fl), 0);
    end
end

if ~quick
    fprintf('=== Section 2: options, comparators, forward models (tests/extra_refs.mat) ===\n');
    xf = fullfile(here, 'extra_refs.mat');
    if exist(xf, 'file')
        rows = [rows; extra_tests(xf, tdir)];
    else
        fprintf('  (extra_refs.mat missing: run make_extra_refs.py with the project venv)\n');
    end
    fprintf('=== Section 3: STM32 protocol (CRC, packing, loopback) ===\n');
    pr = test_stm32_protocol([], true);
    for k = 1:size(pr, 1)
        rows = add(rows, 'stm32', pr{k, 1}, pr{k, 2}, pr{k, 3}, pr{k, 4});
    end
end

% ---------------------------------------------------------------------------------- report
fprintf('\n%-9s %-36s %12s %10s  %s\n', 'case', 'quantity', 'max diff', 'tol', 'result');
fprintf('%s\n', repmat('-', 1, 78));
for k = 1:size(rows, 1)
    if rows{k, 5}
        res = 'PASS';
    else
        res = 'FAIL';
    end
    fprintf('%-9s %-36s %12.3e %10.1e  %s\n', rows{k, 1}, rows{k, 2}, rows{k, 3}, rows{k, 4}, res);
end
npass = sum([rows{:, 5}]);
fprintf('%s\n', repmat('-', 1, 78));
fprintf('%d / %d checks PASS  (%s)\n', npass, size(rows, 1), ternary(npass == size(rows, 1), 'ALL PASS', 'FAILURES'));
fprintf('Octave/MATLAB timing per case (s): strain map | estimate full | mid | compact\n');
for ic = 1:numel(cases)
    fprintf('  %-8s %6.2f | %6.2f | %6.2f | %6.2f\n', cases{ic}, times(ic, 1), times(ic, 2), times(ic, 3), times(ic, 4));
end
fprintf('total run_tests time %.1f s\n', toc(tstart));
all_ok = npass == size(rows, 1);
if nargout == 0
    clear all_ok;
end
end

% ------------------------------------------------------------------------------- helpers
function rows = add(rows, cn, name, d, tol, pass)
if nargin < 6
    pass = isfinite(d) && d <= tol;
end
rows(end + 1, :) = {cn, name, d, tol, logical(pass)};
end

function v = ref_array(ref, tdir, cn, key, mc)
% reference array from ref_<case>.mat, else from <case>_<key>.bin (float64 LE, row-major, manifest shape)
if isfield(ref, key)
    v = ref.(key);
    return;
end
fid = fopen(fullfile(tdir, [cn '_' key '.bin']), 'r', 'ieee-le');
v = fread(fid, Inf, 'double');
fclose(fid);
sh = mc.shapes.(key)(:)';
if numel(sh) == 2
    v = reshape(v, sh(2), sh(1)).';
end
end

function d = maxabs(a, b)
d = max(abs(a(:) - b(:)));
end

function r = relfro(a, b)
r = norm(a(:) - b(:)) / norm(b(:));
end

function s = ternary(c, a, b)
if c
    s = a;
else
    s = b;
end
end

function rows = extra_tests(xf, tdir)
x = load(xf);
rows = cell(0, 5);
cn = 'n160_c2';
ref = load(fullfile(tdir, ['ref_' cn '.mat']));
cfg = te_config();
mi = te_strain_map(ref.rf, te_config('disp', 'incremental'));
rows = add(rows, cn, 'incremental u / max|u|', maxabs(mi.u, x.u_inc) / max(abs(x.u_inc(:))), 1e-3);
rows = add(rows, cn, 'incremental e / max|e|', maxabs(mi.e, x.e_inc) / max(abs(x.e_inc(:))), 1e-3);
m = te_strain_map(ref.rf, cfg);
roi_t = [0, min(cfg.roi_t_max, m.t(end))];
hb = cfg.banks.full;
bank = te_bank(m.z, m.t, cfg.roi_z, roi_t, hb{1}, hb{2}, 1.0, cfg.q);
[A, B] = te_moments(m.e, bank, 'wave1');
base = m.t < 0;
models = {'white', 'white'; 'nonparametric', 'np'};
for k = 1:2
    [Cz, Ct] = te_noise_cov(m.e(:, base), numel(m.t), models{k, 1});
    rows = add(rows, cn, sprintf('Cz %s rel. Frobenius', models{k, 1}), relfro(Cz, x.(['Cz_' models{k, 2}])), 1e-3);
    rows = add(rows, cn, sprintf('Ct %s rel. Frobenius', models{k, 1}), relfro(Ct, x.(['Ct_' models{k, 2}])), 1e-3);
    cov = te_propagate_cov(bank, Cz, Ct, 'wave1');
    e = te_cue(A, B, cov, -cfg.c_grid, cfg.lam);
    rows = add(rows, cn, sprintf('W1-CUE c, %s noise', models{k, 1}), abs(e.c - x.(['c_' models{k, 2}])), 1e-3);
    rows = add(rows, cn, sprintf('W1 sandwich se rel, %s', models{k, 1}), ...
               abs(sqrt(e.var_p) / sqrt(x.(['var_' models{k, 2}])) - 1), 1e-3);
end
[Cz, Ct] = te_noise_cov(m.e(:, base), numel(m.t), 'separable');
cov = te_propagate_cov(bank, Cz, Ct, 'wave1');
e = te_cue(A, B, cov, -cfg.c_grid, cfg.lam);
rows = add(rows, cn, 'W1 sandwich se rel, separable', abs(sqrt(e.var_p) / sqrt(x.var_sep) - 1), 1e-3);
e = te_cue(A, B, cov, -cfg.c_grid, cfg.lam, 'kind', 'diag', 'want_var', false);
rows = add(rows, cn, 'W1-CUE c, kind diag', abs(e.c - x.c_diag), 1e-3);
e = te_cue(A, B, cov, -cfg.c_grid, cfg.lam, 'loss', 'huber', 'want_var', false);
rows = add(rows, cn, 'W1-CUE c, Huber loss', abs(e.c - x.c_huber), 1e-3);
R = te_compare_estimators(m.e, m.z, m.t, cfg, 'methods', {'Peak-TOF', 'Phase-50Hz', 'Radon-TOF', 'XCorr-TOF'});
keys = {'peak', 'phase', 'radon', 'xcorr'};
for k = 1:4
    r = x.(['cmp_' keys{k}]);
    rows = add(rows, cn, sprintf('%s c (m/s)', R(k).name), abs(R(k).c - r(1)), 1e-3);
    if all(isfinite(r(2:3)))
        rows = add(rows, cn, sprintf('%s CI ends (m/s)', R(k).name), max(abs([R(k).lo - r(2), R(k).hi - r(3)])), 5e-3);
    end
    rows = add(rows, cn, sprintf('%s ok flag', R(k).name), double(R(k).ok ~= logical(r(4))), 0);
end
z = x.fz(:); t = x.ft(:)';
flds = {'plane', 'f_plane', {}; 'spherical', 'f_spherical', {}; 'kv', 'f_kv', {'eta', 2.0, 'dz', 0.2}; ...
        'layered', 'f_layered', {'c2', 2.4, 'z_if', 45.0}};
for k = 1:size(flds, 1)
    u = te_wave_field(flds{k, 1}, z, t, 2.0, flds{k, 3}{:});
    rows = add(rows, 'forward', sprintf('%s field (max abs)', flds{k, 1}), maxabs(u, x.(flds{k, 2})), 1e-6);
end
end
