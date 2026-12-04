function stats = bigDataAnalysis()
% bigDataAnalysis - Linear mixed effects analysis of spine density and spine size
%
% STATS = bissenEtAl2026.bigDataAnalysis()
%
% Runs the linear mixed effects (LME) analyses of dendritic spine density and
% spine size using vlt.stats.plot_lme_array, plotting each one.
%
% This function was originally the script Big_data_analysis.m. It was left out
% of release v1.0.0 and added afterwards. The analysis code is unchanged,
% except that:
%   - the tables are loaded from the +data folder of this package, so the
%     function can be run from any folder;
%   - each analysis stores its results in its own field of STATS (the script
%     wrote two of them to the same field, so the second replaced the first);
%   - the y-axis label of the L2/3 XPro size plot reads ' Size (\mum)' (the
%     script labelled it 'Spine density per 10um');
%   - the final probability-of-superiority example, which used a variable from
%     the workspace, is left as a comment at the end of this file.
%
% The tables read (all in bissenEtAl2026/+data/) are:
%   Big_data_spine_density_rat_DREADDs.xlsx
%   Big_data_spine_size_SC_XPro.xlsx
%   Big_data_spine_size_SC_DREADD_mock_quintiles.xlsx
%   Big_data_spine_size_L23_XPro.xlsx
%
% Outputs:
%  STATS - a structure with one field per analysis:
%      .ratDREADDDensity       - spine density, rat DREADDs (ctrl reference)
%      .SCXProSize             - spine size, SC XPro (Mock reference)
%      .SCDREADDMockQuintile5  - spine size, SC DREADD/Mock, quintile 5 only
%      .L23XProSize            - spine size, L2/3 XPro (Mock reference)
%    Each field has .lme and .lme_ (outputs of vlt.stats.plot_lme_array).
%    The last two also have .es, the effect sizes from
%    vlt.stats.get_lme_effect_sizes. In .es, find Cohen's D and StdBeta: the
%    first value is the intercept (the baseline), and the second describes the
%    difference between the distributions.
%
% You can adjust the plot options by adding inputs to
% vlt.stats.plot_lme_array as described here:
%  help vlt.stats.plot_lme_category_options
%
% See also: vlt.stats.plot_lme_array, vlt.stats.get_lme_effect_sizes

dataPath = fullfile(bissenEtAl2026.path(), '+data');

stats = struct();

%% Spine density, rat DREADDs

spine_density_tbl = readtable(fullfile(dataPath, "Big_data_spine_density_rat_DREADDs.xlsx"));
spine_density_tbl.AnimalID = string(spine_density_tbl.AnimalID);


categories_name = 'Condition';

Y_name_array = { 'Density' };
Y_label_array = {['Spine density per 10um - Apical hunt Neuron'] };
Y_op = [];

 %index = find(spine_density_tbl.Quintile==5);
 %newtbl = spine_density_tbl(index,:);

reference_category = 'ctrl';

group_name = ['NeuronID'];

log_type = [0];
plot_type = [2];
stat_type = [2];

[lme,lme_] = vlt.stats.plot_lme_array(spine_density_tbl, categories_name, ...
    Y_name_array, Y_label_array, Y_op, reference_category, group_name, ...
    log_type, plot_type, stat_type, 'sort_random_effects',0);

stats.ratDREADDDensity.lme = lme;
stats.ratDREADDDensity.lme_ = lme_;

%% Spine size, SC XPro

spine_density_tbl = readtable(fullfile(dataPath, "Big_data_spine_size_SC_XPro.xlsx"));
spine_density_tbl.AnimalID = string(spine_density_tbl.AnimalID);


categories_name = 'Condition';

Y_name_array = { 'Size' };
Y_label_array = { ' Size (\mum)' };
Y_op = [];

% index = find(spine_density_tbl.quintile==1);
% newtbl = spine_density_tbl(index,:);

reference_category = 'Mock';

group_name = 'AnimalID';

log_type = [0];
plot_type = [2];
stat_type = [2];

[lme,lme_] = vlt.stats.plot_lme_array(spine_density_tbl, categories_name, ...
    Y_name_array, Y_label_array, Y_op, reference_category, group_name, ...
    log_type, plot_type, stat_type, 'sort_random_effects',0);

stats.SCXProSize.lme = lme;
stats.SCXProSize.lme_ = lme_;

%% Spine size, SC DREADD/Mock, one quintile

spine_density_tbl = readtable(fullfile(dataPath, "Big_data_spine_size_SC_DREADD_mock_quintiles.xlsx"));
spine_density_tbl.AnimalID = string(spine_density_tbl.AnimalID);


categories_name = 'Condition';

Y_name_array = { 'Size' };
Y_label_array = { ' Size (\mum)' };
Y_op = [];

index = find(spine_density_tbl.quintiles==5);% change # to quintile
newtbl = spine_density_tbl(index,:);

reference_category = 'Mock';

group_name = 'NeuronID';

log_type = [0];
plot_type = [2];
stat_type = [2];

[lme,lme_] = vlt.stats.plot_lme_array(newtbl, categories_name, ...
    Y_name_array, Y_label_array, Y_op, reference_category, group_name, ...
    log_type, plot_type, stat_type, 'sort_random_effects',1);

stats.SCDREADDMockQuintile5.lme = lme;
stats.SCDREADDMockQuintile5.lme_ = lme_;
stats.SCDREADDMockQuintile5.es = vlt.stats.get_lme_effect_sizes(lme{1});

%% Spine size, L2/3 XPro, with effect sizes after LME

spine_density_tbl = readtable(fullfile(dataPath, "Big_data_spine_size_L23_XPro.xlsx"));
spine_density_tbl.AnimalID = string(spine_density_tbl.AnimalID);


categories_name = 'Condition';

Y_name_array = { 'Size' };
Y_label_array = { ' Size (\mum)' };
Y_op = [];

 %index = find(spine_density_tbl.Quintile==5);
 %newtbl = spine_density_tbl(index,:);

reference_category = 'Mock';

group_name = ['NeuronID'];

log_type = [0];
plot_type = [2];
stat_type = [2];

[lme,lme_] = vlt.stats.plot_lme_array(spine_density_tbl, categories_name, ...
    Y_name_array, Y_label_array, Y_op, reference_category, group_name, ...
    log_type, plot_type, stat_type, 'sort_random_effects',0);

stats.L23XProSize.lme = lme;
stats.L23XProSize.lme_ = lme_;
stats.L23XProSize.es = vlt.stats.get_lme_effect_sizes(lme{1});

%% Effect size calculation (probability of superiority)
% The original script ended with this example. SCDREADDdensitysizemockS1 was
% a variable in the MATLAB workspace, not one of the tables above, so the
% example is kept here as a comment. See EffectSizes.md for vlt.stats.probOfSuper.
%
% A = SCDREADDdensitysizemockS1 (1:1573,2);
% B = SCDREADDdensitysizemockS1 (:,3);
%
% p = vlt.stats.probOfSuper(A, B);
% disp(p);

end
