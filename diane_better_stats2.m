function [lmetf,lmetf_] = diane_better_stats2(bigtable, options)
% DIANE_BETTER_STATS2 - Perform statistical analysis on xpro-treated animals and their controls
%
% [LME, LME_] = DIANE_BETTER_STATS2(BIGTABLE, OPTIONS)
%
% Inputs:
%   BIGTABLE - Table containing the data
%   OPTIONS - Name-value pair arguments:
%       'minimumCellsPerSubject' - Minimum number of cells required for a subject to be included (default: 20)
%
% This function filters out subjects with fewer cells than 'minimumCellsPerSubject' 
% and prints the names of excluded subjects to the standard output.

    arguments
        bigtable
        options.minimumCellsPerSubject (1,1) {mustBeNumeric} = 20
    end

 % remember to use



I = find( (bigtable.Subject~="Ai14-255@turrigianolab.org") & ...
   (bigtable.Subject~="Ai14-263@turrigianolab.org") & ...
   (bigtable.Subject~="Ai14-262@turrigianolab.org") & ...
   (bigtable.Subject~="Ai14-273@turrigianolab.org") & ...
   (bigtable.Subject~="Ai14-280@turrigianolab.org"));

bigtable = bigtable(I,:);

colors = [0 0 0 ; 1 0 0 ]; 
group_line_color = [ 1 1 0];

I = find(~strcmp('crap',bigtable.condition_name));
bigtable = bigtable(I,:);

   % TEMPORAL FREQUENCY

I = find(bigtable.best_tf_visual_response_anova_p<0.05);
bigtable_tf = bigtable(I,:);

Y_values = {'best_tf_empirical_low_pass_index','best_tf_ultimate_Pref','best_tf_fitless_bandwidth','best_tf_empirical_high_pass_index','best_tf_empirical_max_response_value'};
Y_labels = {'TF low pass index','TF Pref (Hz)','TF Bandwidth (rank)','TF high pass index','TF Max Response (dF/F)'};

[unq_subs,~,subs_idx] = unique(bigtable_tf.Subject);
counts = accumarray(subs_idx,1);
bad_subs = unq_subs(counts < options.minimumCellsPerSubject);
if ~isempty(bad_subs)
    fprintf('Excluded due to too few cells (< %d): %s\n', options.minimumCellsPerSubject, ...
    strjoin(cellstr(bad_subs), ', '));
end
bigtable_tf = bigtable_tf(~ismember(bigtable_tf.Subject, bad_subs),:);

log_type = [ 0 1 0 0 0];
plot_type = [1 1 2 1 1];
stat_type = [ 1 1 2 1 1];

figlist_exist = get(0,'children');

[lmetf,lmetf_]=vlt.stats.plot_lme_array(bigtable_tf, 'condition_name', Y_values, Y_labels, {'Y','Y','vlt.math.clip(Y,[0 8])','Y','Y'}, 'control_xpro', 'subject_name', log_type, plot_type, stat_type,...
    'colors',colors,'category_mean_color',[0.5 0.5 0.5],'group_mean_color',group_line_color,'point_marker_size',2,'within_category_space',2,'across_category_space',4);

new_figs = setdiff(get(0,'children'),figlist_exist);
for i=1:numel(new_figs),
    set(new_figs(i),'tag',['TF_' int2str(i)]);
end;
figlist_exist = get(0,'children');

