function out = te_bump(s, d, q)
%TE_BUMP  Test-function profile psi(s) = (1-s^2)^q on |s| < 1 (0 outside) and its derivatives.
%
%   out = te_bump(s, d, q)
%
%   Inputs: s normalised coordinate (any size), d derivative order 0..3, q order (default 6).
%   Output: psi^(d)(s), same size as s.
%     psi'   = -2q s (1-s^2)^(q-1)
%     psi''  = -2q (1-s^2)^(q-1) + 4q(q-1) s^2 (1-s^2)^(q-2)
%     psi''' = 12q(q-1) s (1-s^2)^(q-2) - 8q(q-1)(q-2) s^3 (1-s^2)^(q-3)
%
%   Example:  s = linspace(-1.2, 1.2, 241);  plot(s, te_bump(s, 0, 6), s, te_bump(s, 1, 6));
if nargin < 3
    q = 6;
end
out = zeros(size(s));
m = abs(s) < 1.0;
x = s(m);
y = 1.0 - x .* x;
switch d
    case 0
        out(m) = y .^ q;
    case 1
        out(m) = -2 * q * x .* y .^ (q - 1);
    case 2
        out(m) = -2 * q * y .^ (q - 1) + 4 * q * (q - 1) * x .* x .* y .^ (q - 2);
    case 3
        out(m) = 12 * q * (q - 1) * x .* y .^ (q - 2) - 8 * q * (q - 1) * (q - 2) * x .^ 3 .* y .^ (q - 3);
    otherwise
        error('te_bump:order', 'derivative order must be 0..3');
end
end
