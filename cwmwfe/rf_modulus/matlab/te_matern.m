function r = te_matern(d, ell, nu)
%TE_MATERN  Matern correlation function rho(d) for nu in {0.5, 1.5, 2.5, Inf}.
%
%   r = te_matern(d, ell, nu)
%
%   Inputs: d lag (samples, any size), ell range (samples), nu smoothness (0.5, 1.5, 2.5 or Inf =
%   Gaussian).  Output: correlation, same size as d.
%
%   Example:  plot(0:20, te_matern(0:20, 3, 1.5));
x = abs(d) / ell;
if nu == 0.5
    r = exp(-x);
elseif nu == 1.5
    r = (1 + sqrt(3) * x) .* exp(-sqrt(3) * x);
elseif nu == 2.5
    r = (1 + sqrt(5) * x + 5 * x .* x / 3) .* exp(-sqrt(5) * x);
else
    r = exp(-0.5 * x .* x);
end
end
