function out = te_stm32_unpack(kind, bytes)
%TE_STM32_UNPACK  Decode packets of the PC <-> STM32 protocol (SPEC section 4); inverse of te_stm32_pack.
%
%   h = te_stm32_unpack('header', bytes)      36 bytes -> struct magic, version, Ns, Nl, n_pre,
%                                             fs_mhz, f0_mhz, prf_khz, z0_mm, c_us, rho, valid
%   r = te_stm32_unpack('result', bytes)      58 bytes ("TERS" + payload + CRC) or 52-byte payload
%                                             + 2-byte CRC -> struct status, M, c, c_lo, c_hi, E, E_lo,
%                                             E_hi, c_xcorr, se_jk, fbar, probe_max_mm, ms_rf_stage,
%                                             ms_estimation, w1_ok, xcorr_ok, ci_valid, baseline,
%                                             crc, crc_rx, crc_ok
%   e = te_stm32_unpack('strainmap', bytes)   u16 Nz, u16 Nl, f32 row-major -> Nz x Nl double
%   x = te_stm32_unpack('line', bytes)        int16 LE -> column vector (int16)
%
%   Example
%     r = te_stm32_unpack('result', te_stm32_pack('result', te_stm32_result(res)));  r.crc_ok

bytes = uint8(bytes(:)');
switch lower(kind)
    case 'header'
        if numel(bytes) ~= 36
            error('te_stm32_unpack:size', 'header must be 36 bytes');
        end
        out = struct();
        out.magic = char(bytes(1:4));
        out.version = rd(bytes(5:6), 'uint16');
        out.Ns = rd(bytes(7:8), 'uint16');
        out.Nl = rd(bytes(9:10), 'uint16');
        out.n_pre = rd(bytes(11:12), 'uint16');
        f = rd(bytes(13:36), 'single');
        out.fs_mhz = f(1); out.f0_mhz = f(2); out.prf_khz = f(3);
        out.z0_mm = f(4); out.c_us = f(5); out.rho = f(6);
        out.valid = strcmp(out.magic, 'TERF') && out.version == 1;
    case 'result'
        if numel(bytes) == 58
            if ~strcmp(char(bytes(1:4)), 'TERS')
                error('te_stm32_unpack:magic', 'result packet does not start with "TERS"');
            end
            bytes = bytes(5:end);
        end
        if numel(bytes) ~= 54
            error('te_stm32_unpack:size', 'result packet must be 58 bytes (or payload 52 + CRC 2)');
        end
        payload = bytes(1:52);
        out = struct();
        out.status = rd(payload(1:2), 'uint16');
        out.M = rd(payload(3:4), 'uint16');
        f = rd(payload(5:52), 'single');
        names = {'c', 'c_lo', 'c_hi', 'E', 'E_lo', 'E_hi', 'c_xcorr', 'se_jk', 'fbar', ...
                 'probe_max_mm', 'ms_rf_stage', 'ms_estimation'};
        for k = 1:numel(names)
            out.(names{k}) = f(k);
        end
        out.w1_ok = bitand(out.status, 1) ~= 0;
        out.xcorr_ok = bitand(out.status, 2) ~= 0;
        out.ci_valid = bitand(out.status, 4) ~= 0;
        out.baseline = bitand(out.status, 8) ~= 0;
        out.crc = te_crc16_ccitt(payload);
        out.crc_rx = rd(bytes(53:54), 'uint16');
        out.crc_ok = out.crc == out.crc_rx;
    case 'strainmap'
        nz = rd(bytes(1:2), 'uint16');
        nl = rd(bytes(3:4), 'uint16');
        if numel(bytes) ~= 4 + 4 * nz * nl
            error('te_stm32_unpack:size', 'strain map dump has %d bytes, expected %d', ...
                  numel(bytes), 4 + 4 * nz * nl);
        end
        v = rd(bytes(5:end), 'single');
        out = reshape(v, nl, nz).';
    case 'line'
        out = typecast(swap_if_be(bytes, 2), 'int16')';
    otherwise
        error('te_stm32_unpack:kind', 'unknown packet kind ''%s''', kind);
end
end

function v = rd(b, cls)
w = numel(typecast(zeros(1, 1, cls), 'uint8'));
v = double(typecast(swap_if_be(b, w), cls));
end

function b = swap_if_be(b, w)
[~, ~, endian] = computer();
if endian == 'B'
    b = reshape(fliplr(reshape(b, w, []).'), 1, []);
end
end
