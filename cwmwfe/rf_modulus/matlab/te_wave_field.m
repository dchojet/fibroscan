function u = te_wave_field(model, z, t, c, varargin)
%TE_WAVE_FIELD  Shear-wave displacement fields of the forward models (port of forward.py).
%
%   u = te_wave_field(model, z, t, c)
%   u = te_wave_field(model, z, t, c, 'eta', 2.0, 'd', 10, 'c2', 1.2*c, 'z_if', 45, 'dz', 0.2)
%
%   model
%     'plane'      exact d'Alembert solution u = s(t - z/c)                 (forward.plane_elastic)
%     'spherical'  u = s(t - r/c) * (25 + d)/r, r = z + d (d = 10 mm)       (forward.spherical_elastic)
%     'kv'         Kelvin-Voigt medium u_tt = c^2 u_zz + eta u_zzt, explicit FDTD on a dz grid
%                  (forward.fdtd_1d, boundary u(0,t) = s(t), length 420 mm), linear interpolation
%     'layered'    elastic two-layer medium (speed c above z_if, c2 below), same FDTD solver
%   s(t) = single-period 50 Hz sine (te_wave_field('source', [], t) returns it).
%
%   Inputs
%     z  depths (mm), vector;  t  times (ms), uniform and containing t = 0 for the FDTD models
%     c  shear-wave speed (m/s = mm/ms)
%   Options: 'eta' viscosity (mm^2/ms, default 2.0 = 2 Pa s at 1000 kg/m^3), 'd' spherical source
%            distance (mm, 10), 'c2' lower-layer speed (1.2*c), 'z_if' interface (mm, 45),
%            'dz' FDTD grid step (mm, 0.2), 'L' FDTD domain length (mm, 420), 'f_khz' source (0.05)
%   Output: u  numel(z) x numel(t) displacement (source amplitude 1, not normalised)
%
%   Example
%     z = (20:0.5:70)';  t = -10:1/6:90;
%     u = te_wave_field('kv', z, t, 2.0, 'eta', 2.0);  imagesc(t, z, u);

opts = struct('eta', 2.0, 'd', 10.0, 'c2', [], 'z_if', 45.0, 'dz', 0.2, 'L', 420.0, 'f_khz', 0.05);
opts = te_parse_opts(opts, varargin, 'te_wave_field');
t = t(:)';
switch lower(model)
    case 'source'
        u = source(t, opts.f_khz);
    case 'plane'
        z = z(:);
        u = source(t - z / c, opts.f_khz);
    case 'spherical'
        z = z(:);
        r = z + opts.d;
        u = source(t - r / c, opts.f_khz) .* ((25.0 + opts.d) ./ r);
    case 'kv'
        u = fdtd_1d(z(:), t, @(zz) c * ones(size(zz)), opts.eta, opts.L, opts.dz, opts.f_khz);
    case 'layered'
        c2 = opts.c2;
        if isempty(c2)
            c2 = 1.2 * c;
        end
        zif = opts.z_if;
        u = fdtd_1d(z(:), t, @(zz) c * (zz < zif) + c2 * (zz >= zif), 0.0, opts.L, 0.1, opts.f_khz);
    otherwise
        error('te_wave_field:model', 'unknown model ''%s''', model);
end
end

function s = source(tau, f)
s = sin(2 * pi * f * tau);
s(~(tau >= 0 & tau <= 1.0 / f)) = 0;
end

function out = fdtd_1d(z_out, t_out, c_of_z, eta, L, dz, f)
% u_tt = d/dz(c^2 du/dz) + d/dz(eta du_t/dz), u(0,t) = s(t), u(L,t) = 0; leapfrog + backward viscous
zg = (0:floor((L + 1e-9) / dz))' * dz;
c2 = c_of_z(zg) .^ 2;
c2h = 0.5 * (c2(2:end) + c2(1:end - 1));
dt_out = t_out(2) - t_out(1);
cmax = sqrt(max(c2));
dt_cfl = 0.5 * dz / cmax;
if eta > 0
    dt_visc = 0.2 * dz * dz / eta;
else
    dt_visc = Inf;
end
sub = ceil(dt_out / min(dt_cfl, dt_visc));
dt = dt_out / sub;
n_out = numel(t_out);
u_prev = zeros(size(zg));
u = zeros(size(zg));
out = zeros(numel(z_out), n_out);
j = find(t_out >= -1e-9, 1);                     % numpy searchsorted(t_out, -1e-9)
t_now = 0.0;
if abs(t_out(j)) < 1e-9
    j = j + 1;
end
if abs(t_out(j) - dt_out) > 1e-6 || any(abs(diff(t_out(j:end)) - dt_out) > 1e-9)
    error('te_wave_field:grid', 'export time grid must contain t = 0 and be uniform');
end
r = (dt / dz) ^ 2;
rv = eta * dt / dz ^ 2;
lap = zeros(size(u));
vis = zeros(size(u));
zq = min(max(z_out, zg(1)), zg(end));
while j <= n_out
    for k = 1:sub
        flux = c2h .* diff(u);
        lap(2:end - 1) = flux(2:end) - flux(1:end - 1);
        vflux = diff(u - u_prev);
        vis(2:end - 1) = vflux(2:end) - vflux(1:end - 1);
        u_next = 2 * u - u_prev + r * lap + rv * vis;
        t_now = t_now + dt;
        u_next(1) = source(t_now, f);
        u_next(end) = 0.0;
        u_prev = u;
        u = u_next;
    end
    if t_now + 1e-9 >= t_out(j)
        out(:, j) = interp1(zg, u, zq, 'linear');
        j = j + 1;
    end
end
end
