%P4_BENCHMARK_DEMO  Paper P4 (estimator benchmark): six speed estimators on simulated RF acquisitions.
%
%   Conditions: shear-wave speed (1, 2, 4 m/s) x record length (160 vs 120 A-lines at 2 kHz) x probe
%   motion (none vs 1.5 mm peak). Each acquisition is simulated (te_simulate_rf), converted to a strain
%   map (te_strain_map) and analysed by te_compare_estimators (Peak-TOF, RANSAC-TOF, Radon-TOF,
%   XCorr-TOF, Phase-50Hz, W1-CUE). The script prints the relative RMSE (%) per condition and
%   estimator and the mean run time per estimator. Increase n_rep for publication-grade numbers.
%
%   Run:  cd rf_modulus/matlab/papers;  P4_benchmark_demo

here = fileparts(mfilename('fullpath'));
addpath(fullfile(here, '..'));
rng(4);
n_rep = 3;                                   % replicates per condition (paper: >= 30)
speeds = [1 2 4];
nlines = [160 120];
probes = [0 1500];                           % peak probe motion (um)
cfg = te_config();
methods = {'Peak-TOF', 'RANSAC-TOF', 'Radon-TOF', 'XCorr-TOF', 'Phase-50Hz', 'W1-CUE'};
nm = numel(methods);
cond = zeros(0, 3);                          % [c, nl, probe]
relerr = zeros(0, nm);
rt = zeros(1, nm);
k = 0;
for c = speeds
    for nl = nlines
        for pr = probes
            for r = 1:n_rep
                rf = te_simulate_rf(c, 'n_lines', nl, 'probe_um', pr, 'snr_db', 25, 'amp_um', 30);
                m = te_strain_map(rf, cfg);
                Rk = te_compare_estimators(m.e, m.z, m.t, cfg, 'methods', methods, 'seed', r);
                k = k + 1;
                cond(k, :) = [c, nl, pr];
                relerr(k, :) = [Rk.c] / c - 1;
                rt = rt + [Rk.ms];
            end
        end
    end
end

fprintf('\nP4 benchmark: relative RMSE (%%) of the speed, %d replicates per condition\n', n_rep);
fprintf('%5s %5s %7s |', 'c', 'lines', 'probe');
fprintf(' %10s', methods{:});
fprintf('\n');
[uc, ~, ic] = unique(cond, 'rows', 'stable');
% RMSE over the finite estimates; failures (NaN speed, e.g. Peak-TOF when the slow wave does not cross
% the ROI within a 120-line record) are counted separately
rmse = @(E) 100 * sqrt(arrayfun(@(j) mean(E(isfinite(E(:, j)), j) .^ 2), 1:size(E, 2)));
nfail = @(E) sum(~isfinite(E), 1);
tab = zeros(size(uc, 1), nm);
for i = 1:size(uc, 1)
    E = relerr(ic == i, :);
    tab(i, :) = rmse(E);
    fprintf('%5.1f %5d %5.1fmm |', uc(i, 1), uc(i, 2), uc(i, 3) / 1000);
    fprintf(' %10.2f', tab(i, :));
    fprintf('\n');
end
fprintf('%19s |', 'all conditions');
fprintf(' %10.2f', rmse(relerr));
fprintf('\n%19s |', 'failures (NaN)');
fprintf(' %10d', nfail(relerr));
fprintf('\n%19s |', 'mean run time (ms)');
fprintf(' %10.1f', rt / k);
fprintf('\n');
for nl = nlines
    sel = cond(:, 2) == nl;
    fprintf('%9s %3d lines |', 'RMSE', nl);
    fprintf(' %10.2f', rmse(relerr(sel, :)));
    fprintf('\n');
end
tab(~isfinite(tab)) = 0;
figure('Name', 'P4 benchmark');
bar(tab');
set(gca, 'XTickLabel', methods);
ylabel('relative RMSE (%)');
lg = cell(1, size(uc, 1));
for i = 1:size(uc, 1)
    lg{i} = sprintf('%g m/s, %d lines, %.1f mm', uc(i, 1), uc(i, 2), uc(i, 3) / 1000);
end
legend(lg, 'Location', 'northeastoutside');
title(sprintf('P4: estimator benchmark on simulated RF (%d reps/condition)', n_rep));
