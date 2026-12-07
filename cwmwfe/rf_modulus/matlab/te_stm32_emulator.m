function varargout = te_stm32_emulator(cmd, varargin)
%TE_STM32_EMULATOR  MATLAB emulation of the STM32 board side of the protocol (loopback testing).
%
%   te_stm32_emulator('reset')                       clear the state (call before every acquisition)
%   te_stm32_emulator('reset', 'bank', 'mid', 'corrupt_crc', false, 'nak', false)
%   io = te_stm32_emulator('io')                     struct('write', @(b)..., 'read', @(n)...) to pass
%                                                    to te_stm32_send instead of a port name
%   te_stm32_emulator('write', bytes)                host -> board bytes
%   b  = te_stm32_emulator('read', n)                board -> host bytes (fewer than n = "timeout")
%   st = te_stm32_emulator('state')                  internal state (rf, header, last result, ...)
%
%   Behaviour (SPEC section 4): parses the 36-byte "TERF" header (ACK 0x06, or NAK 0x15 if the magic
%   or version is wrong), stores Nl lines of Ns int16 (ACK after each), then runs te_process with the
%   header parameters and the given bank (default 'mid', the recommended MCU bank; 'compact' is the
%   fast MCU option), and queues the "TERS" result
%   packet. A subsequent 'D' byte queues the strain-map dump. 'corrupt_crc' flips the CRC (to test
%   the host's CRC check); 'nak' forces a NAK for the header.
%
%   Example
%     te_stm32_emulator('reset');
%     [r, e] = te_stm32_send(te_stm32_emulator('io'), rf, te_config(), 'dump', true);

persistent st
if isempty(st)
    st = init_state(struct('bank', 'mid', 'corrupt_crc', false, 'nak', false));
end
switch lower(cmd)
    case 'reset'
        o = struct('bank', 'mid', 'corrupt_crc', false, 'nak', false);
        o = te_parse_opts(o, varargin, 'te_stm32_emulator');
        st = init_state(o);
    case 'io'
        varargout{1} = struct('write', @(b) te_stm32_emulator('write', b), ...
                              'read', @(n) te_stm32_emulator('read', n));
    case 'write'
        st.inbuf = [st.inbuf, uint8(varargin{1}(:)')];
        st = step(st);
    case 'read'
        n = varargin{1};
        k = min(n, numel(st.outbuf));
        varargout{1} = st.outbuf(1:k);
        st.outbuf = st.outbuf(k + 1:end);
    case 'state'
        varargout{1} = st;
    otherwise
        error('te_stm32_emulator:cmd', 'unknown command ''%s''', cmd);
end
end

function st = init_state(o)
st = struct('opts', o, 'phase', 'header', 'inbuf', uint8([]), 'outbuf', uint8([]), ...
            'hdr', [], 'rf', [], 'line', 0, 'res', [], 'packet', uint8([]));
end

function st = step(st)
ACK = uint8(6); NAK = uint8(21);
progress = true;
while progress
    progress = false;
    switch st.phase
        case 'header'
            if numel(st.inbuf) >= 36
                h = te_stm32_unpack('header', st.inbuf(1:36));
                st.inbuf = st.inbuf(37:end);
                if ~h.valid || st.opts.nak || h.Ns == 0 || h.Nl == 0
                    st.outbuf = [st.outbuf, NAK];
                else
                    st.hdr = h;
                    st.rf = zeros(h.Ns, h.Nl, 'int16');
                    st.line = 0;
                    st.phase = 'lines';
                    st.outbuf = [st.outbuf, ACK];
                end
                progress = true;
            end
        case 'lines'
            nb = 2 * st.hdr.Ns;
            if numel(st.inbuf) >= nb
                st.line = st.line + 1;
                st.rf(:, st.line) = te_stm32_unpack('line', st.inbuf(1:nb));
                st.inbuf = st.inbuf(nb + 1:end);
                st.outbuf = [st.outbuf, ACK];
                if st.line == st.hdr.Nl
                    st = run_processing(st);
                    st.phase = 'done';
                end
                progress = true;
            end
        case 'done'
            if ~isempty(st.inbuf)
                b = st.inbuf(1);
                st.inbuf = st.inbuf(2:end);
                if b == uint8('D')
                    st.outbuf = [st.outbuf, te_stm32_pack('strainmap', st.res.map.e)];
                end
                progress = true;
            end
    end
end
end

function st = run_processing(st)
h = st.hdr;
% the header carries float32 values: use them exactly as the board would
cfg = te_config('fs_mhz', h.fs_mhz, 'f0_mhz', h.f0_mhz, 'prf_khz', h.prf_khz, 'z0_mm', h.z0_mm, ...
                'c_us', h.c_us, 'rho', h.rho, 'n_pre', h.n_pre, 'bank', st.opts.bank);
res = te_process(st.rf, cfg);
st.res = res;
pk = te_stm32_pack('result', te_stm32_result(res));
if st.opts.corrupt_crc
    pk(end) = bitxor(pk(end), uint8(255));
end
st.packet = pk;
st.outbuf = [st.outbuf, pk];
end
