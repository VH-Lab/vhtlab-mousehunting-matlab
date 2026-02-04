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

    if options.verbose
        disp('Performing XPro TF Analysis');
    end
    [lmetf, lmetf_] = bissenEtAl2026.plotXProTFAnalysis(XProTable);
    stats.XproTF.lme = lmetf;
    stats.XproTF.lme_ = lmetf_;
    stats.XproTF.effectSizes = computeEffectSizes(lmetf);
    stats.XproTF.effectSizes_ = computeEffectSizes(lmetf_);

    if options.verbose
        disp('Performing Vision Analysis');
    end
    [lme, lme_] = bissenEtAl2026.plotVisionAnalysis(primaryTable);
    stats.VisionAnalysis.lme = lme;
    stats.VisionAnalysis.lme_ = lme_;
    stats.VisionAnalysis.effectSizes = computeEffectSizes(lme);
    stats.VisionAnalysis.effectSizes_ = computeEffectSizes(lme_);

end

function effectSizes = computeEffectSizes(lme_input)
    if iscell(lme_input)
        effectSizes = cell(size(lme_input));
        for i = 1:numel(lme_input)
            effectSizes{i} = computeEffectSizes(lme_input{i});
        end
    else
        if ~isempty(lme_input)
            effectSizes = vlt.stats.get_lme_effect_sizes(lme_input);
        else
            effectSizes = [];
        end
    end
end
