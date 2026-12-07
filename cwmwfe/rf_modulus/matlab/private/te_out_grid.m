function z = te_out_grid(cfg)
%TE_OUT_GRID  Output depth grid (column, mm): numpy round(arange(a, b + 1e-9, s), 10).
a = cfg.z_out(1);
b = cfg.z_out(2);
s = cfg.z_out(3);
n = ceil((b + 1e-9 - a) / s);
z = a + (0:n - 1)' * s;
z = round(z * 1e10) / 1e10;
end
