function diane_plot_dir(big_dir_table)

condnames = {'control','hunting'};

for i=1:2,
    indexes{i} = find(strcmp(condnames{i},big_dir_table.condition_name) & big_dir_table.best_DIR_visual_response_anova_p<0.05);
end;

for i=1:2,
    best_DIR_vector_circular_variance{i} = big_dir_table.best_DIR_vector_circular_variance(indexes{i});
    best_DIR_vector_direction_circular_variance{i} = big_dir_table.best_DIR_vector_direction_circular_variance;
    best_DIR_empirical_max_response_value{i} = big_dir_table.best_DIR_empirical_max_response_value(indexes{i});
end;

colors = {'r','b'};

figure;

subplot(2,2,1);

for i=1:2,
    plot(i+0.3*(rand(size(best_DIR_vector_circular_variance{i}))-0.5),  1-best_DIR_vector_circular_variance{i}, [colors{i} 'o']);
    mn = mean(1-best_DIR_vector_circular_variance{i});
    hold on;
    plot([i-0.2 i+0.2],[mn mn],'k-','linewidth',2);
end;

p=kruskal_wallis_test(best_DIR_vector_circular_variance{:})
box off;
ylabel({'1 - CircVar (best SF)'})
xlabel(['Control  /  Hunting']);
title(['Comparison: p < ' num2str(p)])

subplot(2,2,2);

for i=1:2,
    plot(i+0.3*(rand(size(best_DIR_vector_direction_circular_variance{i}))-0.5), 1-best_DIR_vector_direction_circular_variance{i}, [colors{i} 'o']);
    mn = mean(1-best_DIR_vector_direction_circular_variance{i});
    hold on;
    plot([i-0.2 i+0.2],[mn mn],'k-','linewidth',2);
end;
p=kruskal_wallis_test(best_DIR_vector_direction_circular_variance{:})
box off;
ylabel({'1-DirCircVar (best SF)'})
xlabel(['Control  /  Hunting']);
title(['Comparison: p < ' num2str(p)])

subplot(2,2,3);

for i=1:2,
    plot(i+0.3*(rand(size(best_DIR_empirical_max_response_value{i}))-0.5), best_DIR_empirical_max_response_value{i}, [colors{i} 'o']);
    mn = mean(best_DIR_empirical_max_response_value{i});
    hold on;
    plot([i-0.2 i+0.2],[mn mn],'k-','linewidth',2);
end;
p=kruskal_wallis_test(best_DIR_empirical_max_response_value{:})
title(['Comparison: p < ' num2str(p)])
box off;
ylabel({'Best DIR Response (dF/F)'})
xlabel(['Control  /  Hunting']);

