function diane_plot_tf(big_tf_table)

condnames = {'control','hunting'};

for i=1:2,
    indexes{i} = find(strcmp(condnames{i},big_tf_table.condition_name) & big_tf_table.best_tf_visual_response_anova_p<0.05);
end;

for i=1:2,
    best_tf_ultimate_Pref{i} = big_tf_table.best_tf_ultimate_Pref(indexes{i});
    best_tf_empirical_low_pass_index{i} = big_tf_table.best_tf_empirical_low_pass_index;
    best_tf_empirical_max_response_value{i} = big_tf_table.best_tf_empirical_max_response_value(indexes{i});
end;

colors = {'r','b'};

figure;

subplot(2,2,1);

dbl_data = [best_tf_ultimate_Pref{1}; best_tf_ultimate_Pref{2}];
condition_names = [repmat(condnames(1),numel(best_tf_ultimate_Pref{1}),1); repmat(condnames(2),numel(best_tf_ultimate_Pref{2}),1)];

violinplot(dbl_data(:),condition_names(:),'ViolinColor',[0 0 0; 1 0 0],'ShowData',true);

% for i=1:2,
%     plot(i+0.3*(rand(size(best_tf_ultimate_Pref{i}))-0.5),  best_tf_ultimate_Pref{i}, [colors{i} 'o']);
%     mn = median(best_tf_ultimate_Pref{i});
%     hold on;
%     plot([i-0.2 i+0.2],[mn mn],'k-','linewidth',2);
% end;
set(gca,'yscale','log');
p=kruskal_wallis_test(best_tf_ultimate_Pref{:})
box off;
ylabel({'Temporal Frequency Preference' '(best DIR)'})
title(['Comparison: p < ' num2str(p)])
axis([0 3 0.1 32])

subplot(2,2,2);

dbl_data = [best_tf_empirical_low_pass_index{1}; best_tf_empirical_low_pass_index{2}];
condition_names = [repmat(condnames(1),numel(best_tf_empirical_low_pass_index{1}),1); repmat(condnames(2),numel(best_tf_empirical_low_pass_index{2}),1)];

violinplot(dbl_data(:),condition_names(:),'ViolinColor',[0 0 0; 1 0 0],'ShowData',true);

% for i=1:2,
%     plot(i+0.3*(rand(size(best_tf_empirical_low_pass_index{i}))-0.5),  best_tf_empirical_low_pass_index{i}, [colors{i} 'o']);
%     mn = mean(best_tf_empirical_low_pass_index{i});
%     hold on;
%     plot([i-0.2 i+0.2],[mn mn],'k-','linewidth',2);
% end;
p=kruskal_wallis_test(best_tf_empirical_low_pass_index{:})
box off;
ylabel({'Low-pass index'})
title(['Comparison: p < ' num2str(p)])
A=axis;
axis([A(1) A(2) 0 1]);


subplot(2,2,3);

dbl_data = [best_tf_empirical_max_response_value{1}; best_tf_empirical_max_response_value{2}];
condition_names = [repmat(condnames(1),numel(best_tf_empirical_max_response_value{1}),1); repmat(condnames(2),numel(best_tf_empirical_max_response_value{2}),1)];

violinplot(dbl_data(:),condition_names(:),'ViolinColor',[0 0 0; 1 0 0],'ShowData',true);

% for i=1:2,
%     plot(i+0.3*(rand(size(best_tf_empirical_max_response_value{i}))-0.5),  best_tf_empirical_max_response_value{i}, [colors{i} 'o']);
%     mn = mean(best_tf_empirical_max_response_value{i});
%     hold on;
%     plot([i-0.2 i+0.2],[mn mn],'k-','linewidth',2);
% end;
p=kruskal_wallis_test(best_tf_empirical_max_response_value{:})
title(['Comparison: p < ' num2str(p)])
box off;
ylabel({'Best TF Response (dF/F)'})


