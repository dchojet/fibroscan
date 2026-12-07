function r = te_rint(x)
%TE_RINT  Round half to even (numpy.rint / Python round), unlike MATLAB round (half away from zero).
r = round(x);
tie = abs(x - fix(x)) == 0.5;
r(tie) = 2 * round(x(tie) / 2);
end
