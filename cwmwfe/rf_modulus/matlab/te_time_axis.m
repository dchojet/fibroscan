function t = te_time_axis(nl, cfg)
%TE_TIME_AXIS  Slow time of the A-lines (ms): t_n = (n - n_pre)/prf for n = 0..nl-1 (row vector).
%
%   t = te_time_axis(nl, cfg)
%
%   Inputs: nl number of A-lines, cfg (n_pre, prf_khz [kHz]).  Output: 1 x nl times (ms); the
%   vibrator push starts at t = 0, lines with t < 0 form the noise baseline.
%
%   Example:  t = te_time_axis(160, te_config());   % -10 ... 69.5 ms
t = ((0:nl - 1) - cfg.n_pre) / cfg.prf_khz;
end
