function stats = generateOPhysFigures(primaryTable, XProTable, options)
% GENERATEOPHYSFIGURES - Generate optical physiology figures
%
% stats = bissenEtAl2026.generateOPhysFigures(primaryTable, XProTable, 'verbose', true)
%
% optional arguments:
%   primaryTable - Table with primary data. If empty, loaded from loadTables(1).
%   XProTable - Table with XPro data. If empty, loaded from loadTables(1).
%   'verbose' - (Name-Value) Logical, default true. If true, prints progress.
%
% Returns:
%   stats - Structure containing statistics from the analysis functions.

    arguments
        primaryTable table = table.empty
        XProTable table = table.empty
        options.verbose (1,1) logical = true
    end

    if isempty(primaryTable) || isempty(XProTable)
        [pT, xT] = bissenEtAl2026.loadTables(1);
        if isempty(primaryTable)
            primaryTable = pT;
        end
        if isempty(XProTable)
            XProTable = xT;
        end
    end

    stats = struct();

    if options.verbose
        disp('Performing LPI power analysis');
    end

    [p, x] = bissenEtAl2026.powerAnalysisLPI(primaryTable, XProTable);
    stats.powerAnalysisLPI.primary = p;
    stats.powerAnalysisLPI.XPro = x;

end
