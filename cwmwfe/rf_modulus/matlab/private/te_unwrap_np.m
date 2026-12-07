function up = te_unwrap_np(p, dim)
%TE_UNWRAP_NP  numpy.unwrap(p, axis=dim) with discont = pi, period = 2*pi (exact port, incl. the
%   boundary rule for differences of exactly +pi), for real matrices along dimension dim (1 or 2).
if nargin < 2
    if isvector(p) && size(p, 1) == 1
        dim = 2;
    else
        dim = 1;
    end
end
dd = diff(p, 1, dim);
ddmod = mod(dd + pi, 2 * pi) - pi;
ddmod(ddmod == -pi & dd > 0) = pi;
ph = ddmod - dd;
ph(abs(dd) < pi) = 0;
up = p;
if dim == 1
    up(2:end, :) = p(2:end, :) + cumsum(ph, 1);
else
    up(:, 2:end) = p(:, 2:end) + cumsum(ph, 2);
end
end
