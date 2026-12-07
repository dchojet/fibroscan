function [A, P, fbar, zd] = te_align(Y, cfg)
%TE_ALIGN  Rigid (probe) motion tracking and re-alignment of every A-line to the frame of line 1.
%
%   [A, P, fbar, zd] = te_align(Y, cfg)
%
%   SPEC section 3, stage 2 (te_ref.align). fbar is estimated from line 1 (lag-1 depth autocorrelation
%   of the decimated IQ). For line n >= 2 the shift is predicted by constant-velocity extrapolation;
%   candidates P + j*lambda/2 (j = -cfg.align_ncand..cfg.align_ncand, lambda/2 = c/(2*fbar)) are each
%   refined by cfg.align_nfine phase steps delta = -c*angle(sum_K C.*conj(ref))/(4*pi*fbar), where C is
%   the shifted line, ref the previous aligned line and K the decimated samples without a
%   cfg.align_margin_mm margin; the candidate with the largest |sum_K C.*conj(ref)| is kept.
%   The shift is a Keys cubic (a = -0.5) interpolation of the full-rate IQ at k*dec + P/dz_rf times
%   exp(j*2*pi*f0*2P/c) (local function shift_line).
%
%   Inputs
%     Y    Ns x Nl full-rate complex baseband from te_iq
%     cfg  configuration (c_us [mm/us], fs_mhz, f0_mhz [MHz], dec, z0_mm [mm], align_*)
%   Outputs
%     A     Nd x Nl decimated, motion-aligned baseband (Nd = ceil(Ns/dec))
%     P     1 x Nl rigid displacement of the probe/medium (mm), P(1) = 0
%     fbar  mean received frequency (MHz)
%     zd    Nd x 1 depth of the decimated samples (mm)
%
%   Example
%     cfg = te_config();  Y = te_iq(rf, cfg);
%     [A, P, fbar] = te_align(Y, cfg);  plot(P);  ylabel('probe motion (mm)');

if nargin < 2
    cfg = te_config();
end
dec = cfg.dec;
dz_rf = cfg.c_us / (2 * cfg.fs_mhz);
dzd = dec * dz_rf;
Yd = Y(1:dec:end, :);
[nd, nl] = size(Yd);
q = sum(Yd(2:end, 1) .* conj(Yd(1:end - 1, 1)));       % from line 1 only (streaming-compatible)
fbar = cfg.f0_mhz + angle(q) * (cfg.fs_mhz / dec) / (2 * pi);
half_wl = cfg.c_us / (2 * fbar);
m = ceil(cfg.align_margin_mm / dzd);
K = (m + 1:nd - m)';
A = zeros(nd, nl);
P = zeros(1, nl);
A(:, 1) = Yd(:, 1);
k_ph = -cfg.c_us / (4 * pi * fbar);
xbase = (0:dec:size(Y, 1) - 1)';
for n = 2:nl
    if n >= 3
        pp = P(n - 1) + (P(n - 1) - P(n - 2));
    else
        pp = P(n - 1);
    end
    ref = A(K, n - 1);
    best = -1.0;
    Pbest = pp;
    Cbest = [];
    y = Y(:, n);
    for j = -cfg.align_ncand:cfg.align_ncand
        Pt = pp + j * half_wl;
        for it = 1:cfg.align_nfine
            C = shift_line(y, Pt, xbase, dz_rf, cfg);
            Pt = Pt + k_ph * angle(sum(C(K) .* conj(ref)));
        end
        C = shift_line(y, Pt, xbase, dz_rf, cfg);
        v = abs(sum(C(K) .* conj(ref)));
        if v > best
            best = v;
            Pbest = Pt;
            Cbest = C;
        end
    end
    P(n) = Pbest;
    A(:, n) = Cbest;
end
zd = cfg.z0_mm + (0:nd - 1)' * dec * cfg.c_us / (2 * cfg.fs_mhz);
end

function out = shift_line(y, P, xbase, dz_rf, cfg)
% Baseband of the A-line re-sampled as if the medium were moved back by P mm (decimated output):
% A_al(k) = Y(k*dec + s) * exp(j*2*pi*f0*tau), s = P/dz_rf samples, tau = 2P/c (te_ref.shift_line).
ns = numel(y);
x = xbase + P / dz_rf;
i0 = floor(x);
f = x - i0;
W = keys_weights(f);
out = zeros(size(x));
offs = [-1 0 1 2];
for j = 1:4
    ii = i0 + offs(j);                                  % 0-based sample index
    ok = ii >= 0 & ii < ns;
    out(ok) = out(ok) + W(ok, j) .* y(ii(ok) + 1);
end
out = out * exp(2i * pi * cfg.f0_mhz * 2 * P / cfg.c_us);
end

function W = keys_weights(f)
% Keys cubic-convolution weights (a = -0.5) for offsets f in [0,1): taps at -1, 0, 1, 2 (columns).
W = [kw(f + 1), kw(f), kw(f - 1), kw(f - 2)];
end

function w = kw(x)
a = -0.5;
x = abs(x);
w = zeros(size(x));
m1 = x <= 1;
m2 = ~m1 & x < 2;
w(m1) = (a + 2) * x(m1) .^ 3 - (a + 3) * x(m1) .^ 2 + 1;
w(m2) = a * x(m2) .^ 3 - 5 * a * x(m2) .^ 2 + 8 * a * x(m2) - 4 * a;
end
