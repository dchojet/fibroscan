function m = te_strain_map(rf, cfg)
%TE_STRAIN_MAP  RF acquisition -> displacement and strain maps (SPEC section 3, stages 1-5).
%
%   m = te_strain_map(rf, cfg)
%
%   IQ demodulation (te_iq), probe-motion tracking/alignment (te_align), Loupas displacement
%   (te_displacement), strain (te_strain), then baseline subtraction: the per-depth median over the
%   lines with t < 0 is removed from strain and displacement (if at least 4 such lines exist).
%
%   Inputs
%     rf   Ns x Nl RF matrix (int16/double), e.g. 2048 x 160 or 2048 x 120
%     cfg  configuration from te_config
%   Output struct m
%     z      Nz x 1 depths (mm)              t      1 x Nl slow time (ms), t_n = (n-1-n_pre)/prf
%     u      Nz x Nl displacement (mm)       e      Nz x Nl strain (mm/mm)
%     probe  1 x Nl rigid probe motion (mm)  fbar   mean RF frequency (MHz)
%     fc     Nz x 1 local centre frequency (MHz)    n_base  number of baseline lines (t < 0)
%
%   Example
%     cfg = te_config();  m = te_strain_map(te_read_rf('rf_n120_c2.bin', 2048), cfg);
%     imagesc(m.t, m.z, m.e);  xlabel('t (ms)');  ylabel('z (mm)');

if nargin < 2
    cfg = te_config();
end
Y = te_iq(rf, cfg);
[X, P, fbar, zd] = te_align(Y, cfg);
[u, z, fc] = te_displacement(X, zd, cfg);
e = te_strain(u, z, cfg);
t = te_time_axis(size(e, 2), cfg);
base = t < 0;
if sum(base) >= 4
    e = e - median(e(:, base), 2);
    u = u - median(u(:, base), 2);
end
m = struct('z', z, 't', t, 'u', u, 'e', e, 'probe', P, 'fbar', fbar, 'fc', fc, ...
           'n_base', sum(base));
end
