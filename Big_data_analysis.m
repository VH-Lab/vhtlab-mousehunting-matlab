
% Using:  which vlt.stats.plot_lme_array
% C:\Users\dianebissen\Documents\MATLAB\tools\vhlab-toolbox-matlab\+vlt\+stats\plot_lme_array.m  % static method or package function

% You can adjust the plot options by adding inputs to
% vlt.stats.plot_lme_array as described here:
%  help vlt.stats.plot_lme_category_options

% First we read in the table

spine_density_tbl = readtable("Big_data_spine_density_rat_DREADDs.xlsx");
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

%%
% Using:  which vlt.stats.plot_lme_array
% C:\Users\dianebissen\Documents\MATLAB\tools\vhlab-toolbox-matlab\+vlt\+stats\plot_lme_array.m  % static method or package function

% You can adjust the plot options by adding inputs to
% vlt.stats.plot_lme_array as described here:
%  help vlt.stats.plot_lme_category_options

% First we read in the table

spine_density_tbl = readtable("Big_data_spine_size_SC_XPro.xlsx");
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
%% 
% Using:  which vlt.stats.plot_lme_array
% C:\Users\dianebissen\Documents\MATLAB\tools\vhlab-toolbox-matlab\+vlt\+stats\plot_lme_array.m  % static method or package function

% You can adjust the plot options by adding inputs to
% vlt.stats.plot_lme_array as described here:
%  help vlt.stats.plot_lme_category_options

% First we read in the table

spine_density_tbl = readtable("Big_data_spine_size_SC_DREADD_mock_quintiles.xlsx");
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

stats.spine_density_tbl.lme = lme;
    stats.spine_density_tbl.lme_ = lme_;
   stats.spine_density_tbl.es= vlt.stats.get_lme_effect_sizes(lme{1}); 

%% Effect sizes after LME
% Using:  which vlt.stats.plot_lme_array
% C:\Users\dianebissen\Documents\MATLAB\tools\vhlab-toolbox-matlab\+vlt\+stats\plot_lme_array.m  % static method or package function

% You can adjust the plot options by adding inputs to
% vlt.stats.plot_lme_array as described here:
%  help vlt.stats.plot_lme_category_options

% First we read in the table

spine_density_tbl = readtable("Big_data_spine_size_L23_XPro.xlsx");
spine_density_tbl.AnimalID = string(spine_density_tbl.AnimalID);


categories_name = 'Condition';

Y_name_array = { 'Size' };
Y_label_array = {['Spine density per 10um'] };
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

    stats.spine_density_tbl.lme = lme;
    stats.spine_density_tbl.lme_ = lme_;
   stats.spine_density_tbl.es= vlt.stats.get_lme_effect_sizes(lme{1}); 

   % To see the relevant stats, open "stats" in the workspace, click on
   % "spine_density_tbl", then "es" (for "effect size") and find Cohen's D
   % and the StdBeta (the first value is the intercept, for the baseline,
   % while the second value describes the difference between the
   % distributions).


   %%
   % Effect size calculation (probability of superiority)
A = SCDREADDdensitysizemockS1 (1:1573,2);
B = SCDREADDdensitysizemockS1 (:,3);

p = vlt.stats.probOfSuper(A, B);
disp(p);


