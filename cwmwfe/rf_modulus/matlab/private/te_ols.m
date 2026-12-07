function [beta, se_slope] = te_ols(x, y)
%TE_OLS  Ordinary least squares y = b0 + b1*x; returns beta = [b0; b1] and the standard error of
%   the slope (residual variance / max(n-2,1)), as comparators._ols.
x = x(:);
y = y(:);
X = [ones(size(x)), x];
beta = X \ y;
n = numel(x);
r = y - X * beta;
s2 = (r' * r) / max(n - 2, 1);
C = s2 * inv(X' * X); %#ok<MINV>
se_slope = sqrt(C(2, 2));
end
