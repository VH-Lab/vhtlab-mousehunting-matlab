function diane_fix(S)

h = S.database_search(ndi.query('','isa','spatial_frequency_tuning'));
g = S.database_search(ndi.query('','isa','temporal_frequency_tuning'));

S.database_rm(h);
S.database_rm(g);

VERBOSE = 1;

DIR_TUNING_CURVES = 1;
DIR_TC_FORCE = 1;

DIR_FITS = 1;
DIR_FITS_FORCE = 1;

TF_TUNING_CURVES = 1;
TF_TC_FORCE = 1;
TF_FITS = 1;
TF_FITS_FORCE = 1;

SF_TUNING_CURVES = 1;
SF_TC_FORCE = 1;
SF_FITS = 1;
SF_FITS_FORCE = 1;

if TF_FITS,
    c_tft = ndi.calc.vis.temporal_frequency_tuning(S);
    parameters = c_tft.default_search_for_input_parameters();
    parameters.query.query = ndi.query('stimulus_tuningcurve.independent_variable_label','contains_string','Temporal_Frequency (best DIR)','');
    docs = c_tft.run(vlt.data.conditional(TF_FITS_FORCE,'NoAction','Replace'),parameters);
end;


if SF_FITS,
    c_sft = ndi.calc.vis.spatial_frequency_tuning(S);
    parameters = c_sft.default_search_for_input_parameters();
    parameters.query.query = ndi.query('stimulus_tuningcurve.independent_variable_label','contains_string','Spatial Frequency (best DIR)','');
    docs = c_sft.run(vlt.data.conditional(SF_FITS_FORCE,'NoAction','Replace'),parameters);
end;
