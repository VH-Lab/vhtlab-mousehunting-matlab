function diane_contrast_analysis(ContrastTable)

sig = (ContrastTable.CONTRASTvisual_response_anova_p<0.05);

CT = ContrastTable(find(sig),:);

ec50 = CT.CONTRASTfit_naka_rushton_RBNS_empirical_c50;
rmg = CT.CONTRASTfit_naka_rushton_RBNS_relative_max_gain;

condition_name = CT.Condition;

subplot(2,2,1);
violinplot(ec50(:),condition_name(:),'ViolinColor',[0 0 0; 1 0 0],'ShowData',true);
ylabel('Empirical C50');
box off;

subplot(2,2,2);
violinplot(rmg(:),condition_name(:),'ViolinColor',[0 0 0; 1 0 0],'ShowData',true);
ylabel('Relative maximum gain')
box off;


