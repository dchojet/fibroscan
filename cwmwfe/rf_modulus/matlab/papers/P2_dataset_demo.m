%P2_DATASET_DEMO  Paper P2 (data article): re-estimate stored P2 displacement maps in MATLAB/Octave.
%
%   The dataset (papers/p2_data/dataset/: 1,890 maps of 101 depths x 601 times in .npz archives,
%   metadata.csv, estimates.csv) is read through a small Python converter (tools/npz_to_mat.py,
%   project venv), because MATLAB has no native .npz reader. The selected maps (default: experiment
%   E1_snr, 20 dB, 5 speeds x 2 replicates) are estimated with te_estimate (bank 'full', W1-CUE) and
%   compared with the Python estimates stored in estimates.csv. The dataset stores the many-moment
%   sandwich 95 % interval for W1-CUE; it is compared with lo_noise/hi_noise. The jackknife CI of the
%   RF pipeline is reported in addition. Deterministic comparators (Peak-TOF, Phase-50Hz, Radon-TOF,
%   XCorr-TOF) are also re-run; RANSAC-TOF is not compared (different random generator).
%
%   Expected agreement: |dc| ~ 1e-6..1e-5 m/s (maps are stored as float32 and estimates.csv keeps 6
%   significant digits).
%
%   Run:  cd rf_modulus/matlab/papers;  P2_dataset_demo
%   Other maps:  python ../tools/npz_to_mat.py --experiment E3_mismatch --snr 15 --reps 0

here = fileparts(mfilename('fullpath'));
addpath(fullfile(here, '..'));
matfile = fullfile(here, 'data', 'p2_selected.mat');
if ~exist(matfile, 'file')                            % convert with the project venv
    repo = fullfile(here, '..', '..', '..');
    py = fullfile(repo, '.venv', 'Scripts', 'python.exe');
    if ~exist(py, 'file')
        py = fullfile(repo, '.venv', 'bin', 'python');
    end
    cmd = sprintf('"%s" "%s" --out "%s"', py, fullfile(here, '..', 'tools', 'npz_to_mat.py'), matfile);
    fprintf('converting P2 maps: %s\n', cmd);
    if system(cmd) ~= 0
        error('P2_dataset_demo:convert', 'conversion failed; run tools/npz_to_mat.py manually');
    end
end
D = load(matfile);
n = size(D.U, 3);
names = D.est_names;
iw = find(strcmp(names, 'W1-CUE'));
cfg = te_config('bank', 'full');
cmp_names = {'Peak-TOF', 'Phase-50Hz', 'Radon-TOF', 'XCorr-TOF'};
c_ml = zeros(n, 1); lo_n = zeros(n, 1); hi_n = zeros(n, 1); lo_j = zeros(n, 1); hi_j = zeros(n, 1);
d_cmp = zeros(n, numel(cmp_names));
fprintf('\nP2 maps (%d): W1-CUE, bank full -- MATLAB/Octave vs stored Python estimates\n', n);
fprintf('%8s %-9s %6s %6s | %9s %9s %9s | %-19s %-19s | %-19s\n', 'map_id', 'model', 'SNR', 'c_ref', ...
        'c_python', 'c_matlab', '|dc|', 'sandwich CI (py)', 'sandwich CI (ml)', 'jackknife CI (ml)');
for k = 1:n
    U = D.U(:, :, k);
    out = te_estimate(U, D.z_mm, D.t_ms, cfg);
    w = out.w1cue;
    c_ml(k) = w.c; lo_n(k) = w.lo_noise; hi_n(k) = w.hi_noise; lo_j(k) = w.lo; hi_j(k) = w.hi;
    fprintf('%8d %-9s %6g %6.3f | %9.6f %9.6f %9.2e | [%7.5f, %7.5f] [%7.5f, %7.5f] | [%7.4f, %7.4f]\n', ...
            D.map_id(k), D.forward_model{k}, D.snr_db(k), D.c_ref(k), D.est_c(k, iw), w.c, ...
            abs(w.c - D.est_c(k, iw)), D.est_lo(k, iw), D.est_hi(k, iw), w.lo_noise, w.hi_noise, w.lo, w.hi);
    R = te_compare_estimators(U, D.z_mm, D.t_ms, cfg, 'methods', cmp_names);
    for j = 1:numel(cmp_names)
        ip = find(strcmp(names, cmp_names{j}));
        if ~isempty(ip)
            d_cmp(k, j) = abs(R(j).c - D.est_c(k, ip));
        else
            d_cmp(k, j) = NaN;
        end
    end
end
dc = abs(c_ml - D.est_c(:, iw));
dci = max(abs([lo_n - D.est_lo(:, iw), hi_n - D.est_hi(:, iw)]), [], 2);
fprintf('\nAgreement W1-CUE: max |dc| = %.2e m/s (median %.2e), max |d CI| (sandwich) = %.2e m/s\n', ...
        max(dc), median(dc), max(dci));
for j = 1:numel(cmp_names)
    fprintf('Agreement %-10s: max |dc| = %.2e m/s\n', cmp_names{j}, max(d_cmp(:, j)));
end
cov_j = mean(D.c_ref >= lo_j & D.c_ref <= hi_j);
cov_s = mean(D.c_ref >= lo_n & D.c_ref <= hi_n);
fprintf('Coverage of c_ref on these %d maps: jackknife CI %.0f %%, sandwich CI %.0f %%\n', n, 100 * cov_j, 100 * cov_s);

figure('Name', 'P2 agreement');
subplot(1, 2, 1);
plot(D.est_c(:, iw), c_ml, 'o', [0.5 6], [0.5 6], 'k:');
xlabel('c Python (estimates.csv) (m/s)'); ylabel('c MATLAB/Octave (m/s)');
title(sprintf('W1-CUE, %d P2 maps', n)); axis square;
subplot(1, 2, 2);
k = 1;
imagesc(D.t_ms, D.z_mm, D.U(:, :, k)); hold on;
zl = [25 65];
plot(mean(zl) / c_ml(k) + (zl - mean(zl)) / c_ml(k), zl, 'k-', 'LineWidth', 2); hold off;
xlabel('t (ms)'); ylabel('depth (mm)');
title(sprintf('map %d (c_{ref} = %.1f m/s, %g dB): W1-CUE %.3f m/s', D.map_id(k), D.c_ref(k), D.snr_db(k), c_ml(k)));
