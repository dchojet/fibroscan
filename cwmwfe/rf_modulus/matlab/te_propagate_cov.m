function cov = te_propagate_cov(bank, Cz, Ct, form)
%TE_PROPAGATE_COV  Exact moment covariance for a separable map-noise covariance Cz (x) Ct.
%
%   cov = te_propagate_cov(bank, Cz, Ct)          form 'wave1' (default)
%   cov = te_propagate_cov(bank, Cz, Ct, form)
%
%   Cov(X_m, Y_n) = (Pz_X' Cz Pz_Y)(mz, nz) * (Pt_X' Ct Pt_Y)(mt, nt)  (port of core.propagate_cov):
%   every block is the element-wise product of two small 1-D Gram matrices.
%
%   Inputs
%     bank   struct from te_bank;  Cz  Nz x Nz;  Ct  Nt x Nt (te_noise_cov);  form 'wave1'|'wave2'
%   Output struct cov
%     S_AA = Cov(A,A), S_BB = Cov(B,B), S_AB = Cov(A,B) (entry (m,n) = Cov(A_m, B_n)),
%     S_X  = S_AB + S_AB' (symmetric cross term). All M x M.
%     Cov(g(theta)) with g = B - theta*A is S_BB - theta*S_X + theta^2*S_AA.
%
%   Example
%     cov = te_propagate_cov(bank, Cz, Ct, 'wave1');  Sg = cov.S_BB + 2*cov.S_X + 4*cov.S_AA; % theta=-2

if nargin < 4
    form = 'wave1';
end
switch lower(form)
    case 'wave1'
        ad = [1 0]; bd = [0 1];
    case 'wave2'
        ad = [2 0]; bd = [0 2];
    otherwise
        error('te_propagate_cov:form', 'unknown weak form ''%s''', form);
end
Pz = bank.Pz;
Pt = bank.Pt;
PzA = Pz{ad(1) + 1}; PzB = Pz{bd(1) + 1};
PtA = Pt{ad(2) + 1}; PtB = Pt{bd(2) + 1};
CzA = Cz * PzA; CzB = Cz * PzB;
CtA = Ct * PtA; CtB = Ct * PtB;
iz = bank.iz;
it = bank.it;
GzAA = PzA' * CzA; GtAA = PtA' * CtA;
GzBB = PzB' * CzB; GtBB = PtB' * CtB;
GzAB = PzA' * CzB; GtAB = PtA' * CtB;
cov = struct();
cov.S_AA = GzAA(iz, iz) .* GtAA(it, it);
cov.S_BB = GzBB(iz, iz) .* GtBB(it, it);
cov.S_AB = GzAB(iz, iz) .* GtAB(it, it);
cov.S_X = cov.S_AB + cov.S_AB';
end
