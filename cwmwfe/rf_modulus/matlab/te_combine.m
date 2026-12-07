function s = te_combine(results, min_valid, max_iqr_over_m)
%TE_COMBINE  Examination summary over repeated acquisitions: median E and IQR/median (te_ref.combine).
%
%   s = te_combine(results)
%   s = te_combine(results, min_valid, max_iqr_over_m)
%
%   Uses the acquisitions whose final (W1-CUE) estimate is valid (ok and finite E). Quartiles are
%   computed with linear interpolation between order statistics (numpy.percentile default, no
%   Statistics Toolbox). Clinical practice: >= 10 valid acquisitions and IQR/median <= 0.30.
%
%   Inputs
%     results          cell array or struct array of te_process outputs (field .final with .E, .ok),
%                      or a numeric vector of E values (kPa; all taken as valid)
%     min_valid        minimum number of valid acquisitions (default 10)
%     max_iqr_over_m   reliability threshold on IQR/median (default 0.30)
%   Output struct s
%     n_valid, n_total, E_median (kPa), IQR (kPa), IQR_over_M, E_all (valid E values),
%     c_median (m/s, from E_median), reliable (n_valid >= min_valid and IQR/M <= threshold)
%
%   Example
%     for k = 1:10, R{k} = te_process(rf_k{k}, cfg); end
%     s = te_combine(R);  fprintf('E = %.1f kPa, IQR/M = %.0f %%\n', s.E_median, 100*s.IQR_over_M);

if nargin < 2 || isempty(min_valid)
    min_valid = 10;
end
if nargin < 3 || isempty(max_iqr_over_m)
    max_iqr_over_m = 0.30;
end
rho = 1000;
if isnumeric(results)
    E = results(:)';
    E = E(isfinite(E));
    n_total = numel(results);
else
    if isstruct(results)
        results = num2cell(results);
    end
    n_total = numel(results);
    E = [];
    for k = 1:n_total
        f = results{k}.final;
        if f.ok && isfinite(f.E)
            E(end + 1) = f.E; %#ok<AGROW>
        end
    end
end
s = struct('n_valid', numel(E), 'n_total', n_total, 'E_median', NaN, 'IQR', NaN, ...
           'IQR_over_M', NaN, 'E_all', E, 'c_median', NaN, 'reliable', false);
if isempty(E)
    return;
end
qv = quantile_lin(E, [0.25 0.5 0.75]);
s.E_median = qv(2);
s.IQR = qv(3) - qv(1);
s.IQR_over_M = s.IQR / qv(2);
s.c_median = sqrt(qv(2) * 1000 / (3 * rho));
s.reliable = s.n_valid >= min_valid && s.IQR_over_M <= max_iqr_over_m;
end

function q = quantile_lin(x, p)
x = sort(x(:));
n = numel(x);
q = zeros(size(p));
for i = 1:numel(p)
    pos = (n - 1) * p(i);
    lo = floor(pos);
    hi = min(lo + 1, n - 1);
    f = pos - lo;
    q(i) = x(lo + 1) + f * (x(hi + 1) - x(lo + 1));
end
end
