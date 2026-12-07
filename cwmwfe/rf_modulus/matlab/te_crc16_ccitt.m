function crc = te_crc16_ccitt(bytes)
%TE_CRC16_CCITT  CRC-16/CCITT-FALSE (poly 0x1021, init 0xFFFF, no reflection, xorout 0).
%
%   crc = te_crc16_ccitt(bytes)
%
%   Input: bytes, uint8 vector (or doubles 0..255).  Output: crc as double 0..65535.
%   Check value: te_crc16_ccitt(uint8('123456789')) == hex2dec('29B1').
%
%   Example
%     crc = te_crc16_ccitt(uint8('123456789'));  fprintf('%04X\n', crc);   % 29B1
persistent T
if isempty(T)
    T = zeros(256, 1);
    for b = 0:255
        r = b * 256;
        for k = 1:8
            if r >= 32768
                r = bitxor(mod(r * 2, 65536), 4129);   % 0x1021
            else
                r = mod(r * 2, 65536);
            end
        end
        T(b + 1) = r;
    end
end
crc = 65535;
bytes = double(bytes(:));
for i = 1:numel(bytes)
    idx = bitxor(floor(crc / 256), bytes(i));
    crc = bitxor(mod(crc * 256, 65536), T(idx + 1));
end
end
