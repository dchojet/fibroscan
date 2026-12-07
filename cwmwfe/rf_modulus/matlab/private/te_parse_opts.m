function opts = te_parse_opts(opts, args, fname)
%TE_PARSE_OPTS  Override fields of the default struct opts with name/value pairs in cell args.
if nargin < 3
    fname = 'te';
end
if mod(numel(args), 2) ~= 0
    error([fname ':args'], 'options must be name/value pairs');
end
for i = 1:2:numel(args)
    name = args{i};
    if ~ischar(name) || ~isfield(opts, name)
        error([fname ':unknown'], 'unknown option ''%s''', num2str(name));
    end
    opts.(name) = args{i + 1};
end
end
