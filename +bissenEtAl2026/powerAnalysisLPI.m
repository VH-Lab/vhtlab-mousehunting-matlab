function [statsExperiencePrimary, statsExperienceXPro] = powerAnalysisLPI(primaryTable, XProTable)
% POWERANALYSISLPI - Perform LPI power analysis on primary and XPro tables
%
% [statsExperiencePrimary, statsExperienceXPro] = bissenEtAl2026.powerAnalysisLPI(primaryTable, XProTable)
%
% Performs power analysis using vlt.stats.power.simpleLMEM.
% The first analysis uses primaryTable, checking 'experience' factor.
% The second analysis uses XProTable, checking 'experience' and 'drug' factors.

    arguments
        primaryTable table
        XProTable table
    end

    % --- Analysis 1: Primary Table ---
    varsToKeep = ["subject_name", "condition_name", "best_tf_empirical_low_pass_index"];
    % Extract variables
    bT = primaryTable(:, varsToKeep);
    bT = renamevars(bT, ["subject_name", "condition_name"], ["Subject", "experience"]);

    % Ensure categorical types for factors
    bT.Subject = categorical(bT.Subject);
    bT.experience = categorical(bT.experience);

    maskExperience = true;
    factors = "experience";
    obs     = "best_tf_empirical_low_pass_index";
    subj    = "Subject";

    statsExperiencePrimary = vlt.stats.power.simpleLMEM(bT, ...
        obs, ...           % Y Variable
        subj, ...          % Replicate
        factors, ...       % Fixed Factors
        maskExperience, ...          % Mask [Shuffle Exp, Keep Drug]
        "experience", ...  % Target Factor
        "hunting", ...     % Target Level
        0:0.1:1, ...
        'Simulations', 1000);

    figure;
    set(gcf, 'Tag', 'PowerAnalysis_LPI');
    plot(statsExperiencePrimary.effectSize, statsExperiencePrimary.power, 'ko-');
    box off;
    xlabel('Effect size');
    ylabel('Power');
    title('Hunting vs control (Black=NO Xpro, blue=Xpro)');

    % --- Analysis 2: XPro Table ---
    T = XProTable;

    % Split Condition into experience and drug
    parts = split(string(T.Condition), '_');
    T.experience = parts(:, 1);
    T.drug = parts(:, 2);

    maskExperience = [true, false];
    factors = ["experience", "drug"];
    obs     = "best_tf_empirical_low_pass_index";
    subj    = "Subject";

    statsExperienceXPro = vlt.stats.power.simpleLMEM(T, ...
        obs, ...           % Y Variable
        subj, ...          % Replicate
        factors, ...       % Fixed Factors
        maskExperience, ...          % Mask [Shuffle Exp, Keep Drug]
        "experience", ...  % Target Factor
        "hunting", ...     % Target Level
        0:0.1:1, ...
        'Simulations', 1000);

    hold on;
    plot(statsExperienceXPro.effectSize, statsExperienceXPro.power, 'bo-');

end
