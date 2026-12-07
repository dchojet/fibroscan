function [r, e, stats] = te_stm32_send(port, rf, cfg, varargin)
%TE_STM32_SEND  Send one RF acquisition to the STM32 board and receive its result (SPEC section 4).
%
%   r = te_stm32_send('COM5', rf, cfg)
%   [r, e] = te_stm32_send('COM5', rf, cfg, 'dump', true)          also fetch the strain map ('D')
%   r = te_stm32_send(io, rf, cfg)                                  io = struct('write', @(bytes) ...,
%                                                                   'read', @(n) ...) (loopback/tests)
%
%   Protocol (ST-LINK V3 virtual COM port, 8N1, default 2 000 000 baud):
%     1. host -> board: 36-byte header "TERF" (te_stm32_pack('header')); board answers 0x06 (ACK)
%        or 0x15 (NAK -> error);
%     2. Nl lines, each Ns x int16 LE; the board answers 0x06 after every line;
%     3. board -> host: "TERS" + 52-byte payload + CRC-16/CCITT-FALSE (u16 LE) over the payload;
%     4. optional: host sends 'D' and receives u16 Nz, u16 Nl, Nz*Nl f32 row-major strain map.
%   With a port name, MATLAB's serialport (R2019b+) is used; in Octave the instrument-control
%   package provides serialport (pkg load instrument-control). A serialport object may also be passed.
%
%   Inputs
%     port  'COMx' / '/dev/ttyACM0', a serialport object, or an io struct with write/read handles
%     rf    Ns x Nl RF matrix (int16 or double; converted to int16 with saturation)
%     cfg   te_config: n_pre, fs_mhz, f0_mhz, prf_khz, z0_mm, c_us, rho are sent in the header (the
%           bank is chosen by the firmware: 'mid' recommended, 'compact' fast; r.M identifies it)
%   Options
%     'baud' 2000000, 'timeout' 20 (s, per read), 'dump' false, 'verbose' false
%   Outputs
%     r    decoded result (te_stm32_unpack('result')): c, c_lo, c_hi (m/s), E, E_lo, E_hi (kPa), ...,
%          crc_ok; an error is raised if the CRC does not match
%     e    Nz x Nl strain map (only with 'dump', true), [] otherwise
%     stats  struct: bytes_sent, bytes_received, n_ack, seconds
%
%   Example
%     cfg = te_config('bank', 'mid');                     % host-side reference uses the board's bank
%     rf  = te_read_rf('rf_n120_c2.bin', 2048);
%     r   = te_stm32_send('COM5', rf, cfg);              % real board
%     te_stm32_emulator('reset');                         % or: MATLAB board emulator (loopback)
%     r   = te_stm32_send(te_stm32_emulator('io'), rf, cfg);
%     fprintf('board: c = %.3f m/s, E = %.2f kPa\n', r.c, r.E);

opts = struct('baud', 2000000, 'timeout', 20, 'dump', false, 'verbose', false);
opts = te_parse_opts(opts, varargin, 'te_stm32_send');
ACK = 6; NAK = 21;
[io, cleanup] = open_io(port, opts); %#ok<ASGLU>
tstart = tic;
[Ns, Nl] = size(rf);
if Ns > 65535 || Nl > 65535
    error('te_stm32_send:size', 'Ns and Nl must fit in u16');
end
nsent = 0; nrecv = 0; nack = 0;

% 1. header
hdr = te_stm32_pack('header', cfg, Ns, Nl);
io.write(hdr); nsent = nsent + numel(hdr);
a = rd(io, 1); nrecv = nrecv + 1;
if a == NAK
    error('te_stm32_send:nak', 'board rejected the header (NAK)');
elseif a ~= ACK
    error('te_stm32_send:proto', 'unexpected answer 0x%02X to the header', a);
end
nack = nack + 1;

% 2. lines, one ACK per line
for n = 1:Nl
    x = rf(:, n);
    if ~isa(x, 'int16')
        x = int16(min(max(round(double(x)), -32768), 32767));
    end
    b = te_stm32_pack('line', x);
    io.write(b); nsent = nsent + numel(b);
    a = rd(io, 1); nrecv = nrecv + 1;
    if a ~= ACK
        error('te_stm32_send:proto', 'no ACK after line %d (got 0x%02X)', n, a);
    end
    nack = nack + 1;
    if opts.verbose && mod(n, 20) == 0
        fprintf('  sent %d/%d lines\n', n, Nl);
    end
end

% 3. result packet
magic = rd(io, 4); nrecv = nrecv + 4;
if ~isequal(char(magic), 'TERS')
    error('te_stm32_send:proto', 'result packet does not start with "TERS"');
end
rest = rd(io, 54); nrecv = nrecv + 54;
r = te_stm32_unpack('result', [magic, rest]);
if ~r.crc_ok
    error('te_stm32_send:crc', 'result CRC mismatch (computed 0x%04X, received 0x%04X)', r.crc, r.crc_rx);
end

% 4. optional strain-map dump
e = [];
if opts.dump
    io.write(uint8('D')); nsent = nsent + 1;
    h = rd(io, 4); nrecv = nrecv + 4;
    nz = double(h(1)) + 256 * double(h(2));
    nl = double(h(3)) + 256 * double(h(4));
    body = rd(io, 4 * nz * nl); nrecv = nrecv + numel(body);
    e = te_stm32_unpack('strainmap', [h, body]);
end
stats = struct('bytes_sent', nsent, 'bytes_received', nrecv, 'n_ack', nack, 'seconds', toc(tstart));
end

function b = rd(io, n)
b = uint8(io.read(n));
b = b(:)';
if numel(b) ~= n
    error('te_stm32_send:timeout', 'timeout: expected %d bytes, received %d', n, numel(b));
end
end

function [io, cleanup] = open_io(port, opts)
cleanup = [];
if isstruct(port)
    io = port;
    return;
end
if ischar(port)
    if exist('OCTAVE_VERSION', 'builtin')
        pkg('load', 'instrument-control');
    end
    s = serialport(port, opts.baud);
    cleanup = onCleanup(@() delete_port(s));
else
    s = port;                                   % an open serialport object
end
try
    s.Timeout = opts.timeout;
catch
    set(s, 'Timeout', opts.timeout);
end
try
    flush(s);
catch
end
io = struct('write', @(b) write(s, uint8(b), 'uint8'), 'read', @(n) read(s, n, 'uint8'));
end

function delete_port(s)
try
    delete(s);
catch
end
end
