function O = behaviorCreNoCreEffectSizes()
% behaviorCreNoCreEffectSizes - Calculate pairwise Hedges' g for behavior data
%
% O = bissenEtAl2026.behaviorCreNoCreEffectSizes()
%
% Calculates pairwise Hedges' g effect size for groups in the
% bissenEtAl2026.data.behaviorCreNoCre.csv table.
%
% The dependent variable is 'Time_To_Capture'.
% The factors are 'Genotype' and 'Day'.

mypath = bissenEtAl2026.path();
% The data is in +data folder inside +bissenEtAl2026
filename = fullfile(mypath, '+data', 'behaviorCreNoCre.csv');

T = readtable(filename);

O = vlt.stats.pairwiseHedgesG(T, 'Time_To_Capture', {'Genotype', 'Day'});

end
