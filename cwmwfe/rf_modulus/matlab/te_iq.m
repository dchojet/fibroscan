function [Y, h] = te_iq(rf, cfg)
%TE_IQ  Full-rate complex baseband (IQ) of RF A-lines (SPEC section 3, stage 1).
%
%   [Y, h] = te_iq(rf, cfg)
%
%   Y[k] = 2 * LPF{ rf[k] * exp(-j*2*pi*f0*k/fs) }, LPF = Hann-windowed sinc of cfg.lpf_taps taps,
%   cut-off cfg.lpf_cut_mhz, unit DC gain, zero-padded 'same' convolution (no decimation here).
%
%   Inputs
%     rf   Ns x Nl RF matrix (int16 or double; Ns fast-time samples per A-line, Nl A-lines)
%     cfg  configuration from te_config (uses fs_mhz [MHz], f0_mhz [MHz], lpf_taps, lpf_cut_mhz [MHz])
%   Outputs
%     Y    Ns x Nl complex baseband (same amplitude units as rf)
%     h    1 x lpf_taps low-pass kernel (unit sum)
%
%   Example
%     cfg = te_config();  rf = te_read_rf('rf_n160_c2.bin', 2048);
%     Y = te_iq(rf, cfg);  imagesc(20*log10(abs(Y) + 1));

if nargin < 2
    cfg = te_config();
end
rf = double(rf);
ns = size(rf, 1);
h = lpf_kernel(cfg);
L = numel(h);
half = (L - 1) / 2;
k = (0:ns - 1)';
mix = exp(-2i * pi * cfg.f0_mhz * k / cfg.fs_mhz);
x = rf .* mix;                                       % implicit expansion over columns
xp = [zeros(half, size(x, 2)); x; zeros(half, size(x, 2))];
Y = zeros(size(x));
for j = 1:L                                          % same summation order as the reference
    Y = Y + h(j) * xp(L - j + 1:L - j + ns, :);
end
Y = 2.0 * Y;
end

function h = lpf_kernel(cfg)
% Hann-windowed sinc low-pass, unit DC gain (te_ref.lpf_kernel)
n = cfg.lpf_taps;
k = (0:n - 1) - (n - 1) / 2;
fc = cfg.lpf_cut_mhz / cfg.fs_mhz;                   % cycles / sample
x = 2 * fc * k;
s = ones(size(x));
nz = x ~= 0;
s(nz) = sin(pi * x(nz)) ./ (pi * x(nz));             % numpy.sinc (no Signal Toolbox)
h = 2 * fc * s .* (0.5 - 0.5 * cos(2 * pi * ((0:n - 1) + 0.5) / n));
h = h / sum(h);
end
