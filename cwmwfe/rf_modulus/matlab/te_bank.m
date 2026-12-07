function bank = te_bank(z, t, roi_z, roi_t, hz_list, ht_list, step_frac, q)
%TE_BANK  Separable test-function bank phi(z,t) = psi((z-zc)/hz) * psi((t-tc)/ht), psi(s) = (1-s^2)^q.
%
%   bank = te_bank(z, t, roi_z, roi_t, hz_list, ht_list)
%   bank = te_bank(z, t, roi_z, roi_t, hz_list, ht_list, step_frac, q)
%
%   Port of core.build_bank (time_shift = 0, all (z,t) combinations). Support centres are spaced
%   step_frac*h with [c-h, c+h] inside the ROI, the grid centred in the window. Each 1-D function and
%   its first two derivatives are multiplied by the trapezoid quadrature weights.
%
%   Inputs
%     z, t        depth (mm) and time (ms) axes of the map (uniform or not)
%     roi_z       [lo hi] depth ROI (mm);  roi_t  [lo hi] time ROI (ms)
%     hz_list     depth half-widths (mm), e.g. [4 7 12];  ht_list  time half-widths (ms), e.g. [3 6 10]
%     step_frac   centre spacing as a fraction of h (default 1.0)
%     q           bump order (default 6)
%   Output struct bank
%     Pz{d+1}     Nz x Kz matrix, d-th derivative psi^(d)((z-zc)/hz)/hz^d .* w_z   (d = 0,1,2)
%     Pt{d+1}     Nt x Kt matrix (same for time)
%     iz, it      M x 1 indices (1-based) of the depth / time function of every moment
%                 (moment order: depth function slowest, as numpy meshgrid 'ij' + ravel)
%     hz, ht, zc, tc   half-widths and centres of the depth / time functions
%     M           number of moments
%
%   Example
%     cfg = te_config();  b = cfg.banks.full;
%     bank = te_bank(m.z, m.t, cfg.roi_z, [0 min(90, m.t(end))], b{1}, b{2});   % M = 555 for 160 lines

if nargin < 7 || isempty(step_frac)
    step_frac = 1.0;
end
if nargin < 8 || isempty(q)
    q = 6;
end
[Pz, HZ, ZC] = fun_bank(z(:), roi_z, hz_list, step_frac, q);
[Pt, HT, TC] = fun_bank(t(:), roi_t, ht_list, step_frac, q);
kz = numel(HZ);
kt = numel(HT);
iz = kron((1:kz)', ones(kt, 1));
it = repmat((1:kt)', kz, 1);
bank = struct('Pz', {Pz}, 'Pt', {Pt}, 'iz', iz, 'it', it, 'hz', HZ, 'ht', HT, ...
              'zc', ZC, 'tc', TC, 'M', numel(iz));
end

function [P, H, C] = fun_bank(x, roi, h_list, step_frac, q)
w = trapezoid_weights(x);
H = [];
C = [];
cols = {[], [], []};
for h = h_list(:)'
    cs = support_centers(roi(1), roi(2), h, step_frac);
    for c = cs
        s = (x - c) / h;
        for d = 0:2
            cols{d + 1}(:, end + 1) = te_bump(s, d, q) / h ^ d .* w;
        end
        H(end + 1, 1) = h; %#ok<AGROW>
        C(end + 1, 1) = c; %#ok<AGROW>
    end
end
P = cols;
for d = 1:3
    if isempty(P{d})
        P{d} = zeros(numel(x), 0);
    end
end
end

function w = trapezoid_weights(x)
w = zeros(size(x));
dx = diff(x);
w(1:end - 1) = w(1:end - 1) + dx / 2;
w(2:end) = w(2:end) + dx / 2;
end

function c = support_centers(lo, hi, h, step_frac)
first = lo + h;
last = hi - h;
if last < first - 1e-12
    c = zeros(1, 0);
    return;
end
step = step_frac * h;
n = floor((last - first) / step + 1e-9) + 1;
c = first + step * (0:n - 1);
c = c + 0.5 * ((last - first) - (c(end) - first));
end
