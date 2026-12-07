function e = te_strain(u, z, cfg)
%TE_STRAIN  Axial strain = local least-squares depth slope of the displacement (SPEC section 3, stage 4).
%
%   e = te_strain(u, z, cfg)
%
%   Slope over +-cfg.strain_half_mm (window clamped at the grid edges). Rigid (probe) motion that is
%   common to all depths cancels.
%
%   Inputs
%     u    Nz x Nl displacement (mm)
%     z    Nz x 1 depths (mm), uniform
%     cfg  configuration (strain_half_mm [mm])
%   Output
%     e    Nz x Nl strain (dimensionless, mm/mm)
%
%   Example
%     e = te_strain(u, z, te_config('strain_half_mm', 3));

z = z(:);
hw = te_rint(cfg.strain_half_mm / (z(2) - z(1)));
nz = numel(z);
e = zeros(size(u));
for i = 1:nz
    a = max(1, i - hw);
    b = min(nz, i + hw);
    zz = z(a:b) - mean(z(a:b));
    e(i, :) = (zz' * u(a:b, :)) / (zz' * zz);
end
end
