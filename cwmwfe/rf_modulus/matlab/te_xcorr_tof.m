function [c, ci, ok] = te_xcorr_tof(U, z, t, roi_z, roi_t)
%TE_XCORR_TOF  Cross-correlation time-of-flight shear-wave speed (port of comparators.xcorr_tof).
%
%   [c, ci, ok] = te_xcorr_tof(U, z, t, roi_z, roi_t)
%
%   Delay of every depth trace relative to the trace at the ROI-centre depth (normalised
%   cross-correlation over the ROI time window, lags restricted to speeds 0.5..6 m/s +- 2 samples,
%   parabolic sub-sample interpolation), then OLS of delay on depth; c = 1/slope.
%
%   Inputs
%     U      Nz x Nt map (strain or displacement);  z (mm), t (ms) axes
%     roi_z  [lo hi] (mm);  roi_t  [lo hi] (ms)
%   Outputs
%     c   speed (m/s, clipped to [0.5, 6]);  ci  [lo hi] 95 % CI (m/s, hi may be Inf)
%     ok  true if 0.5 < c < 6
%
%   Example
%     [c, ci] = te_xcorr_tof(m.e, m.z, m.t, [25 65], [0 69.5]);

CB = [0.5 6.0];
zi = te_roi_idx(z, roi_z(1), roi_z(2));
ti = te_roi_idx(t, roi_t(1), roi_t(2));
sub = U(zi, ti);
sub = sub - mean(sub, 2);
z = z(:);
zr = z(zi);
dt = t(2) - t(1);
nz = numel(zi);
N = numel(ti);
k0 = floor(nz / 2) + 1;
n = 2 * N;
F = fft(sub, n, 2);
xf = real(ifft(F .* conj(F(k0, :)), n, 2));          % xf(k, L+1) = sum_t u_k(t+L) u_k0(t)
xc = [xf(:, n - (N - 1) + 1:n), xf(:, 1:N)];        % lags -(N-1)..(N-1)
lags = -(N - 1):(N - 1);
nrm = sqrt(sum(sub .^ 2, 2) * sum(sub(k0, :) .^ 2)) + 1e-300;
xc = xc ./ nrm;
dz = zr - zr(k0);
lo = min(dz / CB(1), dz / CB(2)) / dt - 2;
hi = max(dz / CB(1), dz / CB(2)) / dt + 2;
allowed = (lags >= lo) & (lags <= hi);
xm = xc;
xm(~allowed) = -Inf;
[~, j] = max(xm, [], 2);
jj = min(max(j, 2), numel(lags) - 1);
r = (1:nz)';
y0 = xc(sub2ind(size(xc), r, jj - 1));
y1 = xc(sub2ind(size(xc), r, jj));
y2 = xc(sub2ind(size(xc), r, jj + 1));
den = y0 - 2 * y1 + y2;
delta = zeros(nz, 1);
g = abs(den) > 1e-300;
delta(g) = 0.5 * (y0(g) - y2(g)) ./ den(g);
delta = min(max(delta, -0.5), 0.5);
delay = (reshape(lags(jj), [], 1) + delta) * dt;
[beta, se] = te_ols(zr, delay);
[c, ci, ok] = te_slope_to_speed(beta(2), se);
end
