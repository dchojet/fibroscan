%P3_SOFTWARE_DEMO  Paper P3 (software paper): quick start of the RF -> modulus toolbox.
%
%   1. configuration from the device values (te_config)
%   2. process 10 acquisitions (te_process; here simulated 2048 x 160 RF, use te_read_rf for files)
%   3. examination summary over the acquisitions: median E and IQR/median (te_combine)
%   4. the same acquisition processed on the STM32 board through the serial protocol (te_stm32_send);
%      without hardware the MATLAB board emulator is used as a loopback.
%
%   Run:  cd rf_modulus/matlab/papers;  P3_software_demo

here = fileparts(mfilename('fullpath'));
addpath(fullfile(here, '..'));
rng(3);

%% 1. configuration: the acquisition values MUST come from the device (defaults are assumptions)
cfg = te_config('fs_mhz', 20.0, ...      % RF sampling rate (MHz)
                'f0_mhz', 3.5, ...       % transducer centre frequency (MHz)
                'prf_khz', 2.0, ...      % A-line rate (kHz): 160 lines = 80 ms, 120 lines = 60 ms
                'n_pre', 20, ...         % lines acquired before the push (t < 0, noise baseline)
                'z0_mm', 0.0, ...        % depth of RF sample 0 (mm)
                'bank', 'full');         % PC bank ('mid' = what the STM32 runs, 'compact' = fast MCU)

%% 2. ten acquisitions (simulated liver-like medium, c = 1.6 m/s -> E = 7.7 kPa)
c_true = 1.6;
n_acq = 10;
R = cell(1, n_acq);
fprintf('P3: %d acquisitions of 2048 x 160 RF (true c = %.2f m/s, E = %.2f kPa)\n', n_acq, c_true, 3 * c_true ^ 2);
for k = 1:n_acq
    rf = te_simulate_rf(c_true, 'n_lines', 160, 'probe_um', 500 + 1000 * rand(), ...
                        'snr_db', 20 + 10 * rand(), 'amp_um', 20 + 20 * rand());
    % rf = te_read_rf(sprintf('acq_%03d.bin', k), 2048, 160);   % <- real data (int16, line-major)
    R{k} = te_process(rf, cfg);
    f = R{k}.final;
    fprintf('  acq %2d: c = %.3f m/s [%.3f, %.3f]  E = %5.2f kPa  ok = %d  (%.0f ms RF + %.0f ms estimation)\n', ...
            k, f.c, f.lo, f.hi, f.E, f.ok, R{k}.timing.ms_rf_stage, R{k}.timing.ms_estimation);
end

%% 3. examination summary (clinical rule: >= 10 valid acquisitions, IQR/median <= 30 %)
s = te_combine(R);
fprintf('Summary: median E = %.2f kPa, IQR = %.2f kPa, IQR/M = %.1f %%, valid %d/%d, reliable = %d\n', ...
        s.E_median, s.IQR, 100 * s.IQR_over_M, s.n_valid, s.n_total, s.reliable);
te_plot_result(R{n_acq}, 'rf', rf, 'cfg', cfg, 'title', sprintf('P3 acq %d', n_acq));

%% 4. the STM32 board (SPEC section 4): header + 160 lines (ACK per line) -> "TERS" result + CRC
% The firmware runs the 'mid' bank (hz 4,7,12 mm x ht 6,10 ms; M = 225 for 160 lines, 150 for 120)
% by default ('compact' = fast option, M = 90/60); r.M tells which bank the board used.
use_board = false;                          % set true with the board connected (ST-LINK V3 VCP)
cfg_mcu = te_config(cfg, 'bank', 'mid');    % host-side reference with the board's bank
if use_board
    [r, e_board] = te_stm32_send('COM5', rf, cfg_mcu, 'dump', true, 'baud', 2000000);
else
    te_stm32_emulator('reset', 'bank', 'mid');                  % MATLAB emulation of the board
    [r, e_board, st] = te_stm32_send(te_stm32_emulator('io'), rf, cfg_mcu, 'dump', true);
    fprintf('Loopback: %d bytes sent, %d received, %d ACKs\n', st.bytes_sent, st.bytes_received, st.n_ack);
end
host = te_process(rf, cfg_mcu);
fprintf('Board result (M = %d, status 0x%X, CRC ok = %d): c = %.3f m/s [%.3f, %.3f], E = %.2f kPa\n', ...
        r.M, r.status, r.crc_ok, r.c, r.c_lo, r.c_hi, r.E);
fprintf('Host  result (bank mid)                     : c = %.3f m/s [%.3f, %.3f], E = %.2f kPa\n', ...
        host.final.c, host.final.lo, host.final.hi, host.final.E);
fprintf('Strain map from the board: %d x %d, max |difference to host| = %.2e\n', size(e_board, 1), ...
        size(e_board, 2), max(abs(e_board(:) - host.map.e(:))));

%% 120-line acquisitions work the same way (t_end = 49.5 ms; XCorr-TOF is then flagged invalid for
%% slow waves because the push cannot cross the ROI within the record):
rf120 = te_simulate_rf(c_true, 'n_lines', 120);
r120 = te_process(rf120, cfg);
fprintf('120 lines: c = %.3f m/s [%.3f, %.3f], E = %.2f kPa, XCorr valid = %d\n', r120.final.c, ...
        r120.final.lo, r120.final.hi, r120.final.E, r120.xcorr.ok);
