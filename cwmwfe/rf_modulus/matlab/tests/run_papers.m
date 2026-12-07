function run_papers(names)
%RUN_PAPERS  Run the per-paper scripts headless and save their figures as PNG (papers/figures/).
%
%   run_papers()                          all of P1..P5
%   run_papers({'P1_methods_demo'})       selected scripts
%
%   Figures are created invisible and printed to rf_modulus/matlab/papers/figures/<script>_<k>.png;
%   the run time of every script is reported.

here = fileparts(mfilename('fullpath'));
root = fileparts(here);
pdir = fullfile(root, 'papers');
fdir = fullfile(pdir, 'figures');
if ~exist(fdir, 'dir')
    mkdir(fdir);
end
addpath(root);
if nargin < 1
    names = {'P1_methods_demo', 'P2_dataset_demo', 'P3_software_demo', 'P4_benchmark_demo', ...
             'P5_review_tutorial'};
end
isoct = exist('OCTAVE_VERSION', 'builtin') ~= 0;
set(0, 'DefaultFigureVisible', 'off');
tt = zeros(1, numel(names));
for i = 1:numel(names)
    close all;
    fprintf('\n##### %s\n', names{i});
    t0 = tic;
    run_one(fullfile(pdir, [names{i} '.m']));
    tt(i) = toc(t0);
    figs = sort(get(0, 'Children'));
    for k = 1:numel(figs)
        if isoct                             % fltk cannot print invisible figures in octave-cli
            ws = warning('off', 'all');
            graphics_toolkit(figs(k), 'gnuplot');
            warning(ws);
        end
        print(figs(k), fullfile(fdir, sprintf('%s_%d.png', names{i}, k)), '-dpng', '-r90');
    end
    fprintf('##### %s done in %.1f s (%d figure(s))\n', names{i}, tt(i), numel(figs));
end
close all;
end

function run_one(script)
% isolate the script workspace from the harness
run(script);
end
