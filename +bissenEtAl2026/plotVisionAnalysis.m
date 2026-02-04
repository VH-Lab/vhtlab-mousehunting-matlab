function [lme,lme_] = plotVisionAnalysis(primaryTable)
% PLOTVISIONANALYSIS - Plot vision analysis figures
%
% [lme, lme_] = bissenEtAl2026.plotVisionAnalysis(primaryTable)
%
% Inputs:
%   primaryTable - Table with primary data.
%
% Outputs:
%   lme - Cell array of linear mixed effects models for TF, SF, DIR, CONTRAST, and OD.
%   lme_ - Cell array of statistics for the models.

    arguments
        primaryTable table
    end

    colors = [0 0 0 ; 1 0 0 ];
    group_line_color = [ 1 1 0];

    I = find(~strcmp('crap',primaryTable.condition_name));
    primaryTable = primaryTable(I,:);

       % TEMPORAL FREQUENCY

    I = find(primaryTable.best_tf_visual_response_anova_p<0.05);
    primaryTable_tf = primaryTable(I,:);

    Y_values = {'best_tf_empirical_low_pass_index','best_tf_ultimate_Pref','best_tf_fitless_bandwidth','best_tf_empirical_high_pass_index','best_tf_empirical_max_response_value'};
    Y_labels = {'TF low pass index','TF Pref (Hz)','TF Bandwidth (rank)','TF high pass index','TF Max Response (dF/F)'};

    log_type = [ 0 1 0 0 0];
    plot_type = [1 1 2 1 1];
    stat_type = [ 1 1 2 1 1];

    figlist_exist = get(0,'children');

    [lmetf,lmetf_]=vlt.stats.plot_lme_array(primaryTable_tf, 'condition_name', Y_values, Y_labels, {'Y','Y','vlt.math.clip(Y,[0 8])','Y','Y'}, 'control', 'subject_name', log_type, plot_type, stat_type,...
        'colors',colors,'category_mean_color',[0.5 0.5 0.5],'group_mean_color',group_line_color,'point_marker_size',2,'within_category_space',2,'across_category_space',4);

    new_figs = setdiff(get(0,'children'),figlist_exist);
    for i=1:numel(new_figs),
        set(new_figs(i),'tag',['TF_' int2str(i)]);
    end;
    figlist_exist = get(0,'children');


       % SPATIAL FREQUENCY

    I = find(primaryTable.best_sf_visual_response_anova_p<0.05);
    primaryTable_sf = primaryTable(I,:);

    Y_values = {'best_sf_empirical_low_pass_index','best_sf_ultimate_Pref','best_sf_fitless_bandwidth','best_sf_empirical_high_pass_index','best_sf_empirical_max_response_value'};
    Y_labels = {'SF low pass index','SF Pref (Hz)','SF Bandwidth (rank)','SF high pass index','SF Max Response (dF/F)'};

    [lmesf,lmesf_]=vlt.stats.plot_lme_array(primaryTable_sf, 'condition_name', Y_values, Y_labels, {'Y','Y','vlt.math.clip(Y,[0 8])','Y','Y'}, 'control', 'subject_name', log_type, plot_type, stat_type,...
        'colors',colors,'category_mean_color',[0.5 0.5 0.5],'group_mean_color',group_line_color,'point_marker_size',2,'within_category_space',2,'across_category_space',4);

    new_figs = setdiff(get(0,'children'),figlist_exist);
    for i=1:numel(new_figs),
        set(new_figs(i),'tag',['SF_' int2str(i)]);
    end;
    figlist_exist = get(0,'children');

     % DIRECTION / ORIENTATION

    I = find(primaryTable.best_DIR_visual_response_anova_p<0.05);
    primaryTable_dir = primaryTable(I,:);

    Y_values = {'best_DIR_vector_circular_variance','best_DIR_vector_direction_circular_variance','best_DIR_empirical_max_response_value'};
    Y_labels = {'1 - CircVar (best SF)','1 -DirCircVar (best SF)','DIR (best SF) Max Response (dF/F)'};

    log_type = [ 0 0 0];
    plot_type = [1 1 1];
    stat_type = [ 1 1 1];

    [lmedir,lmedir_]=vlt.stats.plot_lme_array(primaryTable_dir, 'condition_name', Y_values, Y_labels, {'1-Y','1-Y','Y'}, 'control', 'subject_name', log_type, plot_type, stat_type,...
        'colors',colors,'category_mean_color',[0.5 0.5 0.5],'group_mean_color',group_line_color,'point_marker_size',2,'within_category_space',2,'across_category_space',4);


    new_figs = setdiff(get(0,'children'),figlist_exist);
    for i=1:numel(new_figs),
        set(new_figs(i),'tag',['DIR_' int2str(i)]);
    end;
    figlist_exist = get(0,'children');


    I = find(primaryTable.CONTRASTvisual_response_anova_p<0.05);
    primaryTable_c = primaryTable(I,:);

    Y_values = {'CONTRASTfit_naka_rushton_RBNS_empirical_c50','CONTRASTfit_naka_rushton_RBNS_relative_max_gain'};
    Y_labels = {'C50','Relative max gain'};

    [lmec,lmec_]=vlt.stats.plot_lme_array(primaryTable_c, 'condition_name', Y_values, Y_labels, 'Y', 'control', 'subject_name', log_type, plot_type, stat_type,...
        'colors',colors,'category_mean_color',[0.5 0.5 0.5],'group_mean_color',group_line_color,'point_marker_size',2,'within_category_space',2,'across_category_space',4);

    new_figs = setdiff(get(0,'children'),figlist_exist);
    for i=1:numel(new_figs),
        set(new_figs(i),'tag',['CONTRAST_' int2str(i)]);
    end;
    figlist_exist = get(0,'children');


    I = find(  ((primaryTable.LEBvisual_response_anova_p<0.05) | (primaryTable.LEBvisual_response_anova_p<0.05)) & (~isnan(primaryTable.ODi)));
    primaryTable_od = primaryTable(I,:);

    Y_values = {'ODi'};
    Y_labels = {'OD index'};

    [lmeod,lmeod_]=vlt.stats.plot_lme_array(primaryTable_od, 'condition_name', Y_values, Y_labels, 'Y', 'control', 'subject_name', log_type, plot_type, stat_type,...
        'colors',colors,'category_mean_color',[0.5 0.5 0.5],'group_mean_color',group_line_color,'point_marker_size',2,'within_category_space',2,'across_category_space',4);

    new_figs = setdiff(get(0,'children'),figlist_exist);
    for i=1:numel(new_figs),
        set(new_figs(i),'tag',['OD_' int2str(i)]);
    end;
    figlist_exist = get(0,'children');

    lme = {lmetf lmesf lmedir lmec lmeod};
    lme_ = {lmetf_ lmesf_ lmedir_ lmec_ lmeod_};
end
