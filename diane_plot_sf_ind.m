function diane_plot_sf_ind(big_sf_table)

condnames = {'control','hunting'};

unique_subjects = unique(big_sf_table.subject_name);

% create a vector for each variable and each condition

for i=1:2,
    best_sf_ultimate_Pref{i} = [];
    best_sf_empirical_low_pass_index{i} = [];
    best_sf_empirical_max_response_value{i} = [];
end;

for u=1:numel(unique_subjects),

    for i=1:2,
        indexes{i} = find(strcmp(condnames{i},big_sf_table.condition_name) & big_sf_table.best_sf_visual_response_anova_p<0.05 & ...
            strcmp(unique_subjects{u},big_sf_table.subject_name));
    end;

    for i=1:2,
        best_sf_ultimate_Pref{i}(end+1) = median(big_sf_table.best_sf_ultimate_Pref(indexes{i}));
        best_sf_empirical_low_pass_index{i}(end+1) = median(big_sf_table.best_sf_empirical_low_pass_index);
        best_sf_empirical_max_response_value{i}(end+1) = median(big_sf_table.best_sf_empirical_max_response_value(indexes{i}));
    end;

end;


colors = {'k','r'};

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
ylabel({'Temporal Frequency Preference' '(best DIR)'})
xlabel(['Control  /  Hunting (IND)']);
title(['Comparison: p < ' num2str(p)])
axis([0 3 0.001 2])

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
xlabel(['Control  /  Hunting (IND)']);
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
ylabel({'Best sf Response (dF/F)'})
xlabel(['Control / Hunting (IND)']);
A=axis;
axis([0 3 A(3) A(4)]);

