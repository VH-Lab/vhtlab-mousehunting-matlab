function dd = inspect_suss_tf_data(D,big_tf_table, subject_number)

unique_subjects = unique(big_tf_table.subject_name);

J = find(strcmp(unique_subjects(subject_number),big_tf_table.subject_name));
session_id = big_tf_table.element_session_id{J(1)};

unique_subjects(subject_number),

I = find(big_tf_table.best_tf_visual_response_anova_p<0.05 & strcmp(session_id,big_tf_table.element_session_id));

S = D.open_session(session_id);

c_t = ndi.calc.vis.temporal_frequency_tuning(S);

docs = big_tf_table.best_tf_tuning_curve_doc(I);
dd = ndi.database.fun.docs_from_ids(S,docs);

mean(big_tf_table.best_tf_empirical_max_response_value(I))
median(big_tf_table.best_tf_ultimate_Pref(I))


f=figure;
for i=1:numel(dd),
    supersubplot(f,4,4,i);
    c_t.plot(dd{i});
end; 
