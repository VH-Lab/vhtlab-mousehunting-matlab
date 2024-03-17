function dd = inspect_suss_sf_data(D,big_sf_table, subject_number)

unique_subjects = unique(big_sf_table.subject_name);

J = find(strcmp(unique_subjects(subject_number),big_sf_table.subject_name));
session_id = big_sf_table.element_session_id{J(1)};

unique_subjects(subject_number),

I = find(big_sf_table.best_sf_visual_response_anova_p<0.05 & strcmp(session_id,big_sf_table.element_session_id));

S = D.open_session(session_id);

c_s = ndi.calc.vis.spatial_frequency_tuning(S);

docs = big_sf_table.best_sf_tuning_curve_doc(I);
dd = ndi.database.fun.docs_from_ids(S,docs);

mean(big_sf_table.best_sf_empirical_max_response_value(I))
median(big_sf_table.best_sf_ultimate_Pref(I))


f=figure;
for i=1:numel(dd),
    supersubplot(f,4,4,i);
    c_s.plot(dd{i});
end; 
