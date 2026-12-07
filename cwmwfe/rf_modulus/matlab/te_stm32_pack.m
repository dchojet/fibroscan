function bytes = te_stm32_pack(kind, varargin)
%TE_STM32_PACK  Build the byte packets of the PC <-> STM32 protocol (SPEC section 4), little-endian.
%
%   bytes = te_stm32_pack('header', cfg, Ns, Nl)   36-byte host header:
%           "TERF", u16 version = 1, u16 Ns, u16 Nl, u16 n_pre,
%           f32 fs_mhz, f32 f0_mhz, f32 prf_khz, f32 z0_mm, f32 c_us, f32 rho
%   bytes = te_stm32_pack('line', x)               one A-line: Ns x int16 LE (2*Ns bytes)
%   bytes = te_stm32_pack('result', r)             board result: "TERS" + 52-byte payload + CRC
%           payload = u16 status, u16 M, f32 c, c_lo, c_hi, E, E_lo, E_hi, c_xcorr, se_jk, fbar,
%           probe_max_mm, ms_rf_stage, ms_estimation;  CRC-16/CCITT-FALSE over the payload, sent as
%           u16 little-endian (SPEC section 4; cross-checked against the C firmware, c/build/fw_sim.exe).
%           r is a struct with these fields (see te_stm32_result) or a te_process output.
%   bytes = te_stm32_pack('strainmap', e)          'D' dump: u16 Nz, u16 Nl, Nz*Nl f32 row-major
%
%   Status bits: bit0 W1-CUE ok, bit1 XCorr ok, bit2 CI valid, bit3 baseline present.
%   Output: uint8 row vector.
%
%   Example
%     hdr = te_stm32_pack('header', te_config(), 2048, 160);   numel(hdr)   % 36

switch lower(kind)
    case 'header'
        cfg = varargin{1}; Ns = varargin{2}; Nl = varargin{3};
        bytes = [uint8('TERF'), le(1, 'uint16'), le(Ns, 'uint16'), le(Nl, 'uint16'), ...
                 le(cfg.n_pre, 'uint16'), ...
                 le([cfg.fs_mhz, cfg.f0_mhz, cfg.prf_khz, cfg.z0_mm, cfg.c_us, cfg.rho], 'single')];
    case 'line'
        bytes = le(varargin{1}(:)', 'int16');
    case 'result'
        r = varargin{1};
        if isfield(r, 'final')
            r = te_stm32_result(r);
        end
        payload = te_stm32_pack('payload', r);
        crc = te_crc16_ccitt(payload);
        bytes = [uint8('TERS'), payload, le(crc, 'uint16')];
    case 'payload'
        r = varargin{1};
        bytes = [le(r.status, 'uint16'), le(r.M, 'uint16'), ...
                 le([r.c, r.c_lo, r.c_hi, r.E, r.E_lo, r.E_hi, r.c_xcorr, r.se_jk, r.fbar, ...
                     r.probe_max_mm, r.ms_rf_stage, r.ms_estimation], 'single')];
    case 'strainmap'
        e = varargin{1};
        [nz, nl] = size(e);
        et = e.';                                    % row-major: depth slowest
        bytes = [le(nz, 'uint16'), le(nl, 'uint16'), le(et(:)', 'single')];
    otherwise
        error('te_stm32_pack:kind', 'unknown packet kind ''%s''', kind);
end
end

function b = le(x, cls)
if strcmp(cls, 'single')
    v = single(x);
else
    v = cast(round(x), cls);
end
b = typecast(v(:)', 'uint8');
[~, ~, endian] = computer();
if endian == 'B'
    w = numel(typecast(v(1), 'uint8'));
    b = reshape(fliplr(reshape(b, w, []).'), 1, []);
end
end
