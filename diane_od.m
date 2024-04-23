function T = diane_od(S)


[t_stimtuneLEFTEYEBLOCK] = ndi.viz.fun.stimuluspurpose2tuning(S,...
	{'Purpose: Assessing ocular dominance or binocular matching','Left eye view blocked'},{'Measuring_OD','LeftEyeBlocked'},'irection','oridirtuning_calc',{'mean','F1'});
t_stimtuneLEFTEYEBLOCK = ndi.viz.bigtable.stimtunefitT2features(t_stimtuneLEFTEYEBLOCK,'ndi.viz.bigtable.dir_struct');
[t_stimtuneRIGHTEYEBLOCK] = ndi.viz.fun.stimuluspurpose2tuning(S,...
	{'Purpose: Assessing ocular dominance or binocular matching','Right eye view blocked'},{'Measuring_OD','RightEyeBlocked'},'irection','oridirtuning_calc',{'mean','F1'});
t_stimtuneRIGHTEYEBLOCK = ndi.viz.bigtable.stimtunefitT2features(t_stimtuneRIGHTEYEBLOCK,'ndi.viz.bigtable.dir_struct');


t_stimtuneLEFTEYEBLOCK = ndi.viz.bigtable.prependvarnames(t_stimtuneLEFTEYEBLOCK,"LEB");
t_stimtuneRIGHTEYEBLOCK = ndi.viz.bigtable.prependvarnames(t_stimtuneRIGHTEYEBLOCK,"REB");


ele_sub_T = ndi.viz.bigtable.element_subject(S,'roi');

t_stimtune_od = outerjoin(t_stimtuneLEFTEYEBLOCK,t_stimtuneRIGHTEYEBLOCK,'leftkey','LEBstim_resp_element_id','rightkey','REBstim_resp_element_id');

if ~isempty(t_stimtune_od),
    t_stimtune_od = outerjoin(ele_sub_T, t_stimtune_od, 'leftkey','element_doc_id','rightkey','LEBstim_resp_element_id','Type','Right');
else,
    t_stimetune_od = [];
end;

T = t_stimtune_od;
