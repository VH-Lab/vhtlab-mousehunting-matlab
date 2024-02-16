function diane_plot_sf(big_sf_table)

condnames = {'control','hunting'};

for i=1:2,
    indexes{i} = find(strcmp(condnames{i},big_sf_table.condition_name) & big_sf_table.best_sf_visual_response_anova_p<0.05);
end;

for i=1:2,
    best_sf_ultimate_Pref{i} = big_sf_table.best_sf_ultimate_Pref(indexes{i});
    best_sf_empirical_low_pass_index{i} = big_sf_table.best_sf_empirical_low_pass_index;
    best_sf_empirical_max_response_value{i} = big_sf_table.best_sf_empirical_max_response_value(indexes{i});
end;

colors = {'r','b'};

figure;

subplot(2,2,1);

for i=1:2,
    plot(i+0.3*(rand(size(best_sf_ultimate_Pref{i}))-0.5),  best_sf_ultimate_Pref{i}, [colors{i} 'o']);
    mn = median(best_sf_ultimate_Pref{i});
    hold on;
    plot([i-0.2 i+0.2],[mn mn],'k-','linewidth',2);
end;
set(gca,'yscale','log');
p=kruskal_wallis_test(best_sf_ultimate_Pref{:})
box off;
ylabel({'Spatial Frequency Preference' '(best DIR)'})
xlabel(['Control  /  Hunting']);
title(['Comparison: p < ' num2str(p)])

subplot(2,2,2);

for i=1:2,
    plot(i+0.3*(rand(size(best_sf_empirical_low_pass_index{i}))-0.5),  best_sf_empirical_low_pass_index{i}, [colors{i} 'o']);
    mn = mean(best_sf_empirical_low_pass_index{i});
    hold on;
    plot([i-0.2 i+0.2],[mn mn],'k-','linewidth',2);
end;
p=kruskal_wallis_test(best_sf_empirical_low_pass_index{:})
box off;
ylabel({'Low-pass index'})
xlabel(['Control  /  Hunting']);
title(['Comparison: p < ' num2str(p)])

subplot(2,2,3);

for i=1:2,
    plot(i+0.3*(rand(size(best_sf_empirical_max_response_value{i}))-0.5),  best_sf_empirical_max_response_value{i}, [colors{i} 'o']);
    mn = mean(best_sf_empirical_max_response_value{i});
    hold on;
    plot([i-0.2 i+0.2],[mn mn],'k-','linewidth',2);
end;
p=kruskal_wallis_test(best_sf_empirical_max_response_value{:})
title(['Comparison: p < ' num2str(p)])
box off;
ylabel({'Best SF Response (dF/F)'})
xlabel(['Control  /  Hunting']);

