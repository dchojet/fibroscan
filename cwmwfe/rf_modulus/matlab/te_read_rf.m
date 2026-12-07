function [rf, info] = te_read_rf(filename, Ns, Nl, varname)
%TE_READ_RF  Read an RF acquisition from a line-major int16 .bin file or a .mat file.
%
%   rf = te_read_rf('rf_n160_c2.bin')                 Ns = 2048 assumed, Nl from the file size
%   rf = te_read_rf('acq.bin', Ns, Nl)                checks the size
%   rf = te_read_rf('acq.mat')                        variable 'rf' (else the first numeric matrix)
%   rf = te_read_rf('acq.mat', [], [], 'RF')          named variable
%
%   .bin format (SPEC section 1): int16 little-endian, line-major (all Ns samples of line 1, then
%   line 2, ...), no header. The result is Ns x Nl (samples x A-lines), class int16.
%
%   Inputs
%     filename  path to .bin/.raw or .mat;  Ns samples per A-line (default 2048);  Nl A-lines (optional)
%     varname   variable name in a .mat file (optional)
%   Outputs
%     rf    Ns x Nl int16 (a .mat variable keeps its class)
%     info  struct: file, format, Ns, Nl
%
%   Example
%     rf = te_read_rf('d:/data/acq_001.bin', 2048, 120);   res = te_process(rf, cfg);

if nargin < 2 || isempty(Ns)
    Ns = 2048;
end
if nargin < 3
    Nl = [];
end
if nargin < 4
    varname = '';
end
[~, ~, ext] = fileparts(filename);
switch lower(ext)
    case '.mat'
        s = load(filename);
        if ~isempty(varname)
            rf = s.(varname);
        elseif isfield(s, 'rf')
            rf = s.rf;
        else
            fn = fieldnames(s);
            rf = [];
            for k = 1:numel(fn)
                v = s.(fn{k});
                if isnumeric(v) && ismatrix(v) && min(size(v)) > 1
                    rf = v;
                    break;
                end
            end
            if isempty(rf)
                error('te_read_rf:mat', 'no RF matrix found in %s', filename);
            end
        end
        fmt = 'mat';
    otherwise
        fid = fopen(filename, 'r', 'ieee-le');
        if fid < 0
            error('te_read_rf:open', 'cannot open %s', filename);
        end
        x = fread(fid, Inf, 'int16=>int16');
        fclose(fid);
        if mod(numel(x), Ns) ~= 0
            error('te_read_rf:size', '%d samples is not a multiple of Ns = %d', numel(x), Ns);
        end
        rf = reshape(x, Ns, []);
        fmt = 'bin-int16-le-line-major';
end
if ~isempty(Nl) && size(rf, 2) ~= Nl
    error('te_read_rf:size', 'expected %d A-lines, found %d', Nl, size(rf, 2));
end
info = struct('file', filename, 'format', fmt, 'Ns', size(rf, 1), 'Nl', size(rf, 2));
end
