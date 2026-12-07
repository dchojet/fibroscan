function [A, B] = te_moments(U, bank, form)
%TE_MOMENTS  Weak-form moments of a depth-time map for every test function of the bank.
%
%   [A, B] = te_moments(U, bank)            form 'wave1' (default)
%   [A, B] = te_moments(U, bank, form)
%
%   'wave1':  u_t + c u_z = 0      ->  A = int u phi_z,  B = int u phi_t,  B - theta*A = 0, theta = -c
%   'wave2':  u_tt - p u_zz = 0    ->  A = int u phi_zz, B = int u phi_tt, theta = p = c^2
%   (port of core.moments; the quadrature weights are inside the bank matrices)
%
%   Inputs
%     U     Nz x Nt map (strain or displacement), same grid as the bank
%     bank  struct from te_bank
%     form  'wave1' or 'wave2'
%   Outputs
%     A, B  M x 1 moment vectors
%
%   Example
%     [A, B] = te_moments(m.e, bank, 'wave1');  c_ls = -(A' * B) / (A' * A);   % naive LS speed

if nargin < 3
    form = 'wave1';
end
[ad, bd] = form_orders(form);
GA = bank.Pz{ad(1) + 1}' * U * bank.Pt{ad(2) + 1};
GB = bank.Pz{bd(1) + 1}' * U * bank.Pt{bd(2) + 1};
idx = sub2ind(size(GA), bank.iz, bank.it);
A = GA(idx);
B = GB(idx);
A = A(:);
B = B(:);
end

function [ad, bd] = form_orders(form)
switch lower(form)
    case 'wave1'
        ad = [1 0]; bd = [0 1];
    case 'wave2'
        ad = [2 0]; bd = [0 2];
    otherwise
        error('te_moments:form', 'unknown weak form ''%s''', form);
end
end
