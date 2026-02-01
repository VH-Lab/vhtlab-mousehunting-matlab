function [lmetf,lmetf_] = plotXProTFAnalysis(XProTable, options)
% PLOTXPROTFANALYSIS - Perform statistical analysis on xpro-treated animals and their controls
%
% [LME, LME_] = bissenEtAl2026.plotXProTFAnalysis(XPROTABLE, OPTIONS)
%
% Inputs:
%   XPROTABLE - Table containing the data
%   OPTIONS - Name-value pair arguments:
%       'minimumCellsPerSubject' - Minimum number of cells required for a subject to be included (default: 20)
%
% This function filters out subjects with fewer cells than 'minimumCellsPerSubject'
% and prints the names of excluded subjects to the standard output.

    arguments
        XProTable
        options.minimumCellsPerSubject (1,1) {mustBeNumeric} = 20
    end

 % remember to use



I = find( (XProTable.Subject~="Ai14-255@turrigianolab.org") & ...
   (XProTable.Subject~="Ai14-263@turrigianolab.org") & ...
   (XProTable.Subject~="Ai14-262@turrigianolab.org") & ...
   (XProTable.Subject~="Ai14-273@turrigianolab.org") & ...
   (XProTable.Subject~="Ai14-280@turrigianolab.org"));

XProTable = XProTable(I,:);

colors = [0 0 0 ; 1 0 0 ];
group_line_color = [ 1 1 0];

I = find(~strcmp('crap',XProTable.condition_name));
XProTable = XProTable(I,:);

   % TEMPORAL FREQUENCY

I = find(XProTable.best_tf_visual_response_anova_p<0.05);
XProTable_tf = XProTable(I,:);

Y_values = {'best_tf_empirical_low_pass_index','best_tf_ultimate_Pref','best_tf_fitless_bandwidth','best_tf_empirical_high_pass_index','best_tf_empirical_max_response_value'};
Y_labels = {'TF low pass index','TF Pref (Hz)','TF Bandwidth (rank)','TF high pass index','TF Max Response (dF/F)'};

[unq_subs,~,subs_idx] = unique(XProTable_tf.Subject);
counts = accumarray(subs_idx,1);
bad_subs = unq_subs(counts < options.minimumCellsPerSubject);
if ~isempty(bad_subs)
    fprintf('Excluded due to too few cells (< %d): %s\n', options.minimumCellsPerSubject, ...
    strjoin(cellstr(bad_subs), ', '));
end
XProTable_tf = XProTable_tf(~ismember(XProTable_tf.Subject, bad_subs),:);

log_type = [ 0 1 0 0 0];
plot_type = [1 1 2 1 1];
stat_type = [ 1 1 2 1 1];

figlist_exist = get(0,'children');

[lmetf,lmetf_]=vlt.stats.plot_lme_array(XProTable_tf, 'condition_name', Y_values, Y_labels, {'Y','Y','vlt.math.clip(Y,[0 8])','Y','Y'}, 'control_xpro', 'subject_name', log_type, plot_type, stat_type,...
    'colors',colors,'category_mean_color',[0.5 0.5 0.5],'group_mean_color',group_line_color,'point_marker_size',2,'within_category_space',2,'across_category_space',4);

new_figs = setdiff(get(0,'children'),figlist_exist);
for i=1:numel(new_figs),
    set(new_figs(i),'tag',['Xpro_TF_' int2str(i)]);
end;
figlist_exist = get(0,'children');
