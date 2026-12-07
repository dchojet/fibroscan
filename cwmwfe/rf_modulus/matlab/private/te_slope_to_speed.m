function [c, ci, ok] = te_slope_to_speed(slope, se)
%TE_SLOPE_TO_SPEED  Slowness (ms/mm) and its s.e. -> speed (m/s), 95 % CI and validity flag, as
%   comparators._slope_to_speed (speed clipped to [0.5, 6] m/s, ok if strictly inside).
CB = [0.5 6.0];
zq = 1.959964;
if ~isfinite(slope) || slope <= 0
    c = NaN; ci = [NaN NaN]; ok = false;
    return;
end
c = 1.0 / slope;
lo_s = slope - zq * se;
hi_s = slope + zq * se;
if lo_s > 0
    ci = [1.0 / hi_s, 1.0 / lo_s];
else
    ci = [1.0 / hi_s, Inf];
end
ok = (CB(1) < c) && (c < CB(2));
c = min(max(c, CB(1)), CB(2));
end
