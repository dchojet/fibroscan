function i = te_roi_idx(x, lo, hi)
%TE_ROI_IDX  Indices of x inside [lo, hi] (1e-9 tolerance), as comparators._roi_idx.
i = find(x(:) >= lo - 1e-9 & x(:) <= hi + 1e-9);
end
