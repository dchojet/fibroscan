function rows = test_stm32_protocol(rf, verbose)
%TEST_STM32_PROTOCOL  Unit / loopback tests of the PC <-> STM32 protocol (SPEC section 4).
%
%   rows = test_stm32_protocol()          uses testdata/rf_n120_c4.bin for the loopback
%   rows = test_stm32_protocol(rf)
%
%   Checks: CRC-16/CCITT-FALSE check value, header byte layout, result and strain-map packing
%   round trips, CRC error detection, and a full loopback through te_stm32_send and the MATLAB board
%   emulator (te_stm32_emulator, 'mid' bank) incl. ACK counting, NAK and CRC-error paths.
%   Output: cell array of rows {name, value, tolerance, pass} for run_tests.

here = fileparts(mfilename('fullpath'));
addpath(fileparts(here));
if nargin < 1 || isempty(rf)
    rf = te_read_rf(fullfile(here, '..', '..', 'testdata', 'rf_n120_c4.bin'), 2048);
end
if nargin < 2
    verbose = false;
end
rows = {};

% 1. CRC check values
crc = te_crc16_ccitt(uint8('123456789'));
rows(end + 1, :) = {'crc16("123456789")=0x29B1', abs(crc - hex2dec('29B1')), 0, crc == hex2dec('29B1')};
rows(end + 1, :) = {'crc16(empty)=0xFFFF', abs(te_crc16_ccitt(uint8([])) - 65535), 0, ...
                    te_crc16_ccitt(uint8([])) == 65535};

% 2. header layout
cfg = te_config();
hdr = te_stm32_pack('header', cfg, 2048, 160);
expect = [uint8('TERF'), 1 0, 0 8, 160 0, 20 0, 0 0 160 65, 0 0 96 64, 0 0 0 64, 0 0 0 0];
okh = numel(hdr) == 36 && isequal(hdr(1:28), expect) && isequal(hdr(33:36), uint8([0 0 122 68]));
h = te_stm32_unpack('header', hdr);
okh = okh && h.valid && h.Ns == 2048 && h.Nl == 160 && h.n_pre == 20 && ...
      abs(h.c_us - 1.54) < 1e-6 && h.rho == 1000;
rows(end + 1, :) = {'header 36 B layout/round trip', double(~okh), 0, okh};

% 3. result packet round trip + CRC error detection
r0 = struct('status', 13, 'M', 60, 'c', 2.0123, 'c_lo', 1.99, 'c_hi', 2.03, 'E', 12.15, 'E_lo', 11.9, ...
            'E_hi', 12.4, 'c_xcorr', 2.02, 'se_jk', 0.0055, 'fbar', 3.467, 'probe_max_mm', 1.0, ...
            'ms_rf_stage', 41.5, 'ms_estimation', 12.25);
pk = te_stm32_pack('result', r0);
r1 = te_stm32_unpack('result', pk);
fn = {'c', 'c_lo', 'c_hi', 'E', 'E_lo', 'E_hi', 'c_xcorr', 'se_jk', 'fbar', 'probe_max_mm', ...
      'ms_rf_stage', 'ms_estimation'};
d = 0;
for k = 1:numel(fn)
    d = max(d, abs(r1.(fn{k}) - double(single(r0.(fn{k})))));
end
okr = numel(pk) == 58 && r1.crc_ok && r1.status == 13 && r1.M == 60 && d == 0 && ...
      r1.w1_ok && ~r1.xcorr_ok && r1.ci_valid && r1.baseline;
rows(end + 1, :) = {'result 58 B round trip (f32 exact)', d, 0, okr};
bad = pk;
bad(10) = bitxor(bad(10), uint8(1));
r2 = te_stm32_unpack('result', bad);
rows(end + 1, :) = {'result CRC detects 1-bit error', double(r2.crc_ok), 0, ~r2.crc_ok};
crc_le = double(pk(57)) + 256 * double(pk(58));
rows(end + 1, :) = {'result CRC field = u16 LE', abs(crc_le - te_crc16_ccitt(pk(5:56))), 0, ...
                    crc_le == te_crc16_ccitt(pk(5:56))};

% 4. strain-map dump: row-major float32
e = [1 2 3; 4 5 6];
b = te_stm32_pack('strainmap', e);
f = typecast(b(5:end), 'single');
oks = isequal(b(1:4), uint8([2 0 3 0])) && isequal(double(f), [1 2 3 4 5 6]) && ...
      isequal(te_stm32_unpack('strainmap', b), e);
rows(end + 1, :) = {'strain map dump row-major f32', double(~oks), 0, oks};

% 5. loopback through te_stm32_send and the board emulator ('mid' bank, recommended on the MCU)
cfgc = te_config('bank', 'mid');
te_stm32_emulator('reset', 'bank', 'mid');
[rb, eb, st] = te_stm32_send(te_stm32_emulator('io'), rf, cfgc, 'dump', true);
host = te_process(rf, cfgc);
dc = max(abs([rb.c - host.final.c, rb.c_lo - host.final.lo, rb.c_hi - host.final.hi, ...
              rb.c_xcorr - host.xcorr.c]));
rows(end + 1, :) = {'loopback c/CI/xcorr vs host (f32)', dc, 1e-4, dc <= 1e-4};
de = max(abs(eb(:) - host.map.e(:))) / max(abs(host.map.e(:)));
rows(end + 1, :) = {'loopback strain map (rel, f32)', de, 1e-5, de <= 1e-5};
oka = st.n_ack == size(rf, 2) + 1 && rb.crc_ok && rb.M == host.M && ...
      rb.status == te_stm32_result(host).status;
rows(end + 1, :) = {'loopback ACKs/CRC/M/status', double(~oka), 0, oka};
if verbose
    fprintf('  loopback: %d bytes sent, %d received, c = %.4f m/s, E = %.3f kPa\n', ...
            st.bytes_sent, st.bytes_received, rb.c, rb.E);
end

% 6. error paths: NAK on the header, corrupted CRC on the result
te_stm32_emulator('reset', 'nak', true);
id = '';
try
    te_stm32_send(te_stm32_emulator('io'), rf(:, 1:30), cfgc);
catch err
    id = err.identifier;
end
rows(end + 1, :) = {'NAK on header -> error', double(~strcmp(id, 'te_stm32_send:nak')), 0, ...
                    strcmp(id, 'te_stm32_send:nak')};
te_stm32_emulator('reset', 'corrupt_crc', true);
id = '';
try
    te_stm32_send(te_stm32_emulator('io'), rf, cfgc);
catch err
    id = err.identifier;
end
rows(end + 1, :) = {'corrupted CRC -> error', double(~strcmp(id, 'te_stm32_send:crc')), 0, ...
                    strcmp(id, 'te_stm32_send:crc')};
te_stm32_emulator('reset');
end
