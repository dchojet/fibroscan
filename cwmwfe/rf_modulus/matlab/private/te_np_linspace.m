function y = te_np_linspace(a, b, n)
%TE_NP_LINSPACE  numpy.linspace(a, b, n) evaluated in the same order (i*step + a, last = b), so that
%   grids (CUE speeds, Matern ranges, jackknife edges) are bit-identical to the Python reference.
if n == 1
    y = a;
    return;
end
step = (b - a) / (n - 1);
y = (0:n - 1) * step + a;
y(end) = b;
end
