function T = diane_contrast(S)

[t_stimtunecontrast] = ndi.viz.fun.stimuluspurpose2tuning(S,...
	{'Purpose: Assessing contrast tuning'},{'Contrast_tuning'},'ontrast','contrasttuning_calc',{'mean','F1'});
t_stimtunecontrast = ndi.viz.bigtable.stimtunefitT2features(t_stimtunecontrast,'ndi.viz.bigtable.contrast_struct');

t_stimtunecontrast = ndi.viz.bigtable.prependvarnames(t_stimtunecontrast,"CONTRAST");

ele_sub_T = ndi.viz.bigtable.element_subject(S,'roi');

if ~isempty(t_stimtunecontrast),
    t_stimtunecontrast = outerjoin(ele_sub_T, t_stimtunecontrast, 'leftkey','element_doc_id','rightkey','CONTRASTstim_resp_element_id','Type','Right');
else,
    t_stimtunecontrast = [];
end;

T = t_stimtunecontrast;
