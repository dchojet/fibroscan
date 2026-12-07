function r = te_stm32_result(res)
%TE_STM32_RESULT  Board result record (SPEC section 4 payload fields) from a te_process output.
%
%   r = te_stm32_result(res)
%
%   Fields: status (bit0 W1-CUE ok, bit1 XCorr ok, bit2 CI valid = finite jackknife CI,
%   bit3 baseline present = noise covariance estimated from >= 8 pre-push lines), M, c, c_lo, c_hi
%   (m/s), E, E_lo, E_hi (kPa), c_xcorr (m/s), se_jk (m/s), fbar (MHz), probe_max_mm (max |P|, mm),
%   ms_rf_stage, ms_estimation (ms). Used by te_stm32_emulator and to compare a host-side result
%   with what the board returns.
%
%   Example
%     res = te_process(rf, te_config('bank', 'compact'));  r = te_stm32_result(res);

f = res.final;
status = 0;
if f.ok
    status = status + 1;
end
if res.xcorr.ok
    status = status + 2;
end
if isfinite(f.lo) && isfinite(f.hi)
    status = status + 4;
end
if ~strcmp(f.noise, 'white-fallback')
    status = status + 8;
end
r = struct('status', status, 'M', res.M, 'c', f.c, 'c_lo', f.lo, 'c_hi', f.hi, 'E', f.E, ...
           'E_lo', f.E_lo, 'E_hi', f.E_hi, 'c_xcorr', res.xcorr.c, 'se_jk', f.se_jk, ...
           'fbar', res.map.fbar, 'probe_max_mm', max(abs(res.map.probe)), ...
           'ms_rf_stage', res.timing.ms_rf_stage, 'ms_estimation', res.timing.ms_estimation);
end
