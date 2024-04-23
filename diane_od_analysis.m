function diane_od_analysis(ODTable)

sig = (ODTable.LEBvisual_response_anova_p<0.05)|...
	(ODTable.REBvisual_response_anova_p<0.05);

ODT = ODTable(find(sig),:);

LBv = rectify(ODT.LEBempirical_max_response_value);
RBv = rectify(ODT.REBempirical_max_response_value);

ODi = (LBv - RBv)./(LBv+RBv);
ODi(find(isnan(ODi))) = NaN; 
ODi(find(isinf(ODi))) = NaN;

condition_name = ODT.Condition;

subplot(2,2,1);
violinplot(ODi(:),condition_name(:),'ViolinColor',[0 0 0; 1 0 0],'ShowData',true);
ylabel('OD index (LB-RB)');
box off;

subplot(2,2,3);

c1 = find(strcmpi(ODT.Condition,'control'));
c2 = find(strcmpi(ODT.Condition,'hunting'));

plot(ODT.LEBfit_orientation_angle_preference(c1),ODT.REBfit_orientation_angle_preference(c1),'ko');
box off;
xlabel('ORI pref, LEB');
ylabel('ORI pref, REB');
title('Orientation angle matching - Control');

subplot(2,2,4);

plot(ODT.LEBfit_orientation_angle_preference(c2),ODT.REBfit_orientation_angle_preference(c2),'ro');

title('Orientation angle matching - hunting');

xlabel('ORI pref, LEB');
ylabel('ORI pref, REB');
box off;


