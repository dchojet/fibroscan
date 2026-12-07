function [u, z, fc] = te_displacement(X, zd, cfg, mode)
%TE_DISPLACEMENT  Loupas 2-D autocorrelator -> axial tissue displacement map (SPEC section 3, stage 3).
%
%   [u, z, fc] = te_displacement(X, zd, cfg)
%   [u, z, fc] = te_displacement(X, zd, cfg, mode)      mode = 'ref' (default) or 'incremental'
%
%   For every output depth z_i (grid cfg.z_out) the correlation over a +-cfg.loupas_half_mm window is
%     'ref'        : R(n) = sum_window X_n .* conj(X_1)  (phase vs line 1, unwrapped along n)
%     'incremental': R(n) = sum_window X_n .* conj(X_{n-1})  (phase increments, then cumulative sum)
%   local centre frequency fc(i) = f0 + angle(sum_{lines,window} X[k+1] conj(X[k])) * (fs/dec)/(2*pi)
%   (replaced by f0 if fc <= f0/4), and u = -c * phase / (4*pi*fc), u(:,1) = 0.
%
%   Inputs
%     X     Nd x Nl motion-aligned decimated baseband (te_align)
%     zd    Nd x 1 depths of the decimated samples (mm)
%     cfg   configuration (z_out [mm], loupas_half_mm [mm], f0_mhz, fs_mhz, dec, c_us, disp)
%     mode  optional override of cfg.disp
%   Outputs
%     u     Nz x Nl axial displacement (mm), positive away from the probe, u(:,1) = 0
%     z     Nz x 1 output depths (mm)
%     fc    Nz x 1 local centre frequency (MHz)
%
%   Example
%     [X, P, fbar, zd] = te_align(te_iq(rf, cfg), cfg);
%     [u, z] = te_displacement(X, zd, cfg);  imagesc(1:size(u,2), z, 1e3*u);  % um

if nargin < 4 || isempty(mode)
    if isfield(cfg, 'disp')
        mode = cfg.disp;
    else
        mode = 'ref';
    end
end
z = te_out_grid(cfg);
zd = zd(:);
dzd = zd(2) - zd(1);
hw = te_rint(cfg.loupas_half_mm / dzd);
ki = te_rint((z - zd(1)) / dzd);                    % 0-based decimated sample index
if min(ki) - hw < 0 || max(ki) + hw + 1 >= size(X, 1)
    error('te_displacement:range', 'output depth grid + Loupas window exceeds the RF depth range');
end
nz = numel(z);
nl = size(X, 2);
fdec = cfg.fs_mhz / cfg.dec;
Q1 = X(2:end, :) .* conj(X(1:end - 1, :));          % depth lag 1 (local centre frequency)
isref = strcmpi(mode, 'ref');
if isref
    Pr = X .* conj(X(:, 1));
elseif strcmpi(mode, 'incremental')
    Pr = zeros(size(X));
    Pr(:, 2:end) = X(:, 2:end) .* conj(X(:, 1:end - 1));
else
    error('te_displacement:mode', 'unknown displacement mode ''%s''', mode);
end
R1 = zeros(nz, nl);
fc = zeros(nz, 1);
for i = 1:nz
    rows = ki(i) - hw + 1:ki(i) + hw + 1;             % 1-based rows of the window
    R1(i, :) = sum(Pr(rows, :), 1);
    qq = Q1(rows, :);
    fc(i) = cfg.f0_mhz + angle(sum(qq(:))) * fdec / (2 * pi);
end
fc(~(fc > 0.25 * cfg.f0_mhz)) = cfg.f0_mhz;
if isref
    ph = te_unwrap_np(angle(R1), 2);
    u = -cfg.c_us * ph ./ (4 * pi * fc);
    u = u - u(:, 1);
else
    du = -cfg.c_us * angle(R1) ./ (4 * pi * fc);
    du(:, 1) = 0;
    u = cumsum(du, 2);
end
end
