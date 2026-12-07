function S = mc_check(reps, speeds, lines, models, verbose)
%MC_CHECK  Small Monte Carlo check on simulated RF: accuracy and CI coverage of W1-CUE (+ XCorr-TOF).
%
%   mc_check()                         10 reps x speeds 1, 2, 4 m/s x 160/120 lines (plane wave)
%   S = mc_check(reps, speeds, lines)
%   S = mc_check(5, [1 2 4], [160 120], {'plane', 'kv'}, true)      (verbose: one line per acquisition)
%
%   Each acquisition is simulated with te_simulate_rf (random speckle, shear amplitude U(15,40) um,
%   probe motion U(0,2000) um, RF SNR U(15,35) dB, as python_ref/mc_calib.py) and processed with
%   te_process (bank 'all': full, mid, compact). Reported per model and record length: relative
%   RMSE and bias of W1-CUE (each bank) and XCorr-TOF, coverage of the 95 % jackknife CI, median CI
%   width, RMSE by speed, and the mean run time per acquisition. For 'kv' the reference speed is
%   the 50 Hz phase velocity of the Kelvin-Voigt medium (eta = 2 mm^2/ms).
%
%   Output struct S: rows (one per acquisition, see S.columns), summary text, timing.
%
%   Example:  S = mc_check(10, [1 2 4], [160 120]);

if nargin < 1 || isempty(reps), reps = 10; end
if nargin < 2 || isempty(speeds), speeds = [1 2 4]; end
if nargin < 3 || isempty(lines), lines = [160 120]; end
if nargin < 4 || isempty(models), models = {'plane'}; end
if nargin < 5 || isempty(verbose), verbose = false; end
here = fileparts(mfilename('fullpath'));
addpath(fileparts(here));
cfg = te_config('bank', 'all');
banks = {'full', 'mid', 'compact'};
rows = [];
tsim = 0; tproc = 0; n = 0;
t_all = tic;
for im = 1:numel(models)
    for nl = lines
        for c = speeds
            cref = c;
            if strcmp(models{im}, 'kv')
                cref = kv_phase_velocity(c, 2.0, 0.05);
            end
            for r = 1:reps
                rng(7000000 + 1000 * r + round(100 * c) + nl + 100000 * im);
                amp = 15 + 25 * rand();
                probe = 2000 * rand();
                snr = 15 + 20 * rand();
                t0 = tic;
                rf = te_simulate_rf(c, 'n_lines', nl, 'model', models{im}, 'amp_um', amp, ...
                                    'probe_um', probe, 'snr_db', snr);
                tsim = tsim + toc(t0);
                t0 = tic;
                res = te_process(rf, cfg);
                tproc = tproc + toc(t0);
                n = n + 1;
                row = [nl, cref, im, r];
                for b = 1:3
                    w = res.by_bank.(banks{b}).w1cue;
                    row = [row, w.c, w.lo, w.hi]; %#ok<AGROW>
                end
                rows(end + 1, :) = [row, res.xcorr.c, res.xcorr.ok]; %#ok<AGROW>
                if verbose
                    fprintf('  %s nl=%d c=%g rep=%d: full %.3f mid %.3f compact %.3f xcorr %.3f\n', ...
                            models{im}, nl, c, r, rows(end, 5), rows(end, 8), rows(end, 11), rows(end, 14));
                    if exist('OCTAVE_VERSION', 'builtin')
                        fflush(stdout);
                    end
                end
            end
        end
    end
end
ttot = toc(t_all);
txt = {};
txt{end + 1} = sprintf('Monte Carlo: %d reps x speeds [%s] m/s x lines [%s] x models {%s}', reps, ...
                       num2str(speeds), num2str(lines), strjoin(models, ','));
for im = 1:numel(models)
    for nl = lines
        R = rows(rows(:, 1) == nl & rows(:, 3) == im, :);
        txt{end + 1} = sprintf('--- %s, %d lines (N = %d)', models{im}, nl, size(R, 1)); %#ok<AGROW>
        for b = 1:3
            k = 5 + 3 * (b - 1);
            txt{end + 1} = line_of(sprintf('W1-CUE %-8s', banks{b}), R(:, 2), R(:, k), R(:, k + 1), R(:, k + 2)); %#ok<AGROW>
        end
        txt{end + 1} = line_of('XCorr-TOF      ', R(:, 2), R(:, 14), [], []); %#ok<AGROW>
        txt{end + 1} = sprintf('    XCorr valid (window check) in %d / %d', sum(R(:, 15)), size(R, 1)); %#ok<AGROW>
        v = R(:, 15) == 1;
        if any(v)
            txt{end + 1} = line_of('XCorr (valid)  ', R(v, 2), R(v, 14), [], []); %#ok<AGROW>
        end
        s = '    W1 full RMSE by speed:';
        for c = unique(R(:, 2))'
            q = R(R(:, 2) == c, :);
            s = sprintf('%s  %.3g: %.1f%%', s, c, 100 * sqrt(mean((q(:, 5) ./ q(:, 2) - 1) .^ 2)));
        end
        txt{end + 1} = s; %#ok<AGROW>
    end
end
txt{end + 1} = sprintf('timing: %d acquisitions, simulate %.2f s/acq, process (3 banks) %.2f s/acq, total %.1f s', ...
                       n, tsim / n, tproc / n, ttot);
for i = 1:numel(txt)
    fprintf('%s\n', txt{i});
end
S = struct('rows', rows, 'columns', {{'nl', 'c_ref', 'model', 'rep', 'c_full', 'lo_full', 'hi_full', ...
           'c_mid', 'lo_mid', 'hi_mid', 'c_comp', 'lo_comp', 'hi_comp', 'c_xc', 'ok_xc'}}, ...
           'summary', {txt}, 'sec_sim', tsim / n, 'sec_proc', tproc / n, 'sec_total', ttot);
if nargout == 0
    clear S;
end
end

function s = line_of(name, c, ch, lo, hi)
rel = ch ./ c - 1;
s = sprintf('  %s RMSE %5.2f%%  bias %+5.2f%%', name, 100 * sqrt(mean(rel .^ 2)), 100 * mean(rel));
if ~isempty(lo)
    cov = mean(c >= lo & c <= hi);
    w = median((hi - lo) ./ c);
    s = sprintf('%s  95%% CI coverage %3.0f%%  median width %4.1f%% of c', s, 100 * cov, 100 * w);
end
end

function v = kv_phase_velocity(c0, eta, f)
w = 2 * pi * f;
k = w / sqrt(c0 ^ 2 + 1i * w * eta);
v = w / real(k);
end
