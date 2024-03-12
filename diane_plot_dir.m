function diane_plot_dir(big_dir_table)

condnames = {'Control','Hunting'};

for i=1:2,
    indexes{i} = find(strcmpi(condnames{i},big_dir_table.condition_name) & big_dir_table.best_DIR_visual_response_anova_p<0.05);
end;

for i=1:2,
    best_DIR_vector_circular_variance{i} = big_dir_table.best_DIR_vector_circular_variance(indexes{i});
    best_DIR_vector_direction_circular_variance{i} = big_dir_table.best_DIR_vector_direction_circular_variance;
    best_DIR_empirical_max_response_value{i} = big_dir_table.best_DIR_empirical_max_response_value(indexes{i});
end;

colors = {'r','b'};

figure;

subplot(2,2,1);

dbl_data = 1-[best_DIR_vector_circular_variance{1}; best_DIR_vector_circular_variance{2}];
condition_names = [repmat(condnames(1),numel(best_DIR_vector_circular_variance{1}),1); repmat(condnames(2),numel(best_DIR_vector_circular_variance{2}),1)];

violinplot(dbl_data(:),condition_names(:),'ViolinColor',[0 0 0; 1 0 0],'ShowData',true);

% for i=1:2,
%     plot(i+0.3*(rand(size(best_DIR_vector_circular_variance{i}))-0.5),  1-best_DIR_vector_circular_variance{i}, [colors{i} 'o']);
%     mn = mean(1-best_DIR_vector_circular_variance{i});
%     hold on;
%     plot([i-0.2 i+0.2],[mn mn],'k-','linewidth',2);
% end;

p=kruskal_wallis_test(best_DIR_vector_circular_variance{:})
box off;
ylabel({'1 - CircVar (best SF)'})
title(['Comparison: p < ' num2str(p)])
A=axis;
axis([A(1) A(2) 0 1]);

subplot(2,2,2);

dbl_data = 1-[best_DIR_vector_circular_variance{1}; best_DIR_vector_circular_variance{2}];
condition_names = [repmat(condnames(1),numel(best_DIR_vector_circular_variance{1}),1); repmat(condnames(2),numel(best_DIR_vector_circular_variance{2}),1)];

violinplot(dbl_data(:),condition_names(:),'ViolinColor',[0 0 0; 1 0 0],'ShowData',true);

% for i=1:2,
%     plot(i+0.3*(rand(size(best_DIR_vector_direction_circular_variance{i}))-0.5), 1-best_DIR_vector_direction_circular_variance{i}, [colors{i} 'o']);
%     mn = mean(1-best_DIR_vector_direction_circular_variance{i});
%     hold on;
%     plot([i-0.2 i+0.2],[mn mn],'k-','linewidth',2);
% end;
p=kruskal_wallis_test(best_DIR_vector_direction_circular_variance{:})
box off;
ylabel({'1-DirCircVar (best SF)'})
title(['Comparison: p < ' num2str(p)])
A=axis;
axis([A(1) A(2) 0 1]);

subplot(2,2,3);

dbl_data = [best_DIR_empirical_max_response_value{1}; best_DIR_empirical_max_response_value{2}];
condition_names = [repmat(condnames(1),numel(best_DIR_empirical_max_response_value{1}),1); repmat(condnames(2),numel(best_DIR_empirical_max_response_value{2}),1)];

violinplot(dbl_data(:),condition_names(:),'ViolinColor',[0 0 0; 1 0 0],'ShowData',true);


 % for i=1:2,
 %     plot(0.5+i+0.3*(rand(size(best_DIR_empirical_max_response_value{i}))-0.5), best_DIR_empirical_max_response_value{i}, [colors{i} 'o']);
 %     mn = mean(best_DIR_empirical_max_response_value{i});
 %     hold on;
 %     plot([i-0.2 i+0.2],[mn mn],'k-','linewidth',2);
 % end;
p=kruskal_wallis_test(best_DIR_empirical_max_response_value{:})
title(['Comparison: p < ' num2str(p)])
box off;
ylabel({'Best DIR Response (dF/F)'})

