function diane_ndi_pipeline(S, varargin)
% DIANE_NDI_PIPELINE - pipeline for Sophie's contrast sensitivity analysis
%
% DIANE_NDI_PIPELINE(S, ...)
% Performs Diane's analysis pipeline on ndi.session S
%
% Accepts name/value pairs that turn on/off parts of the pipeline
% 
% -----------------------------------------------------------
% Parameter (default)      | Description
% -----------------------------------------------------------
% VERBOSE (1)              | 0/1 tell what is going on
% STIM_DECODE (1)          | 0/1 run stimulus decoding?
% STIM_DECODE_FORCE (0)    | 0/1 re-run stimulus decoding?
% STIM_RESPONSE (1)        | 0/1 run stimulus response calculations?
% STIM_RESPONSE_FORCE(0)   | 0/1 re-run stimulus response calculations?
% CONTRAST_TUNING_CURVES   | 0/1 Segment big stimulus runs into smaller
%  (1)                     |       tuning curves?
% CONT_TC_FORCE (0)        | 0/1 Force re-run of contrast tuning curves?
% CONTRAST_FITS (1)        | 0/1 Perform contrast tuning curve fits?
% CONTRAST_FITS_FORCE(0)   | 0/1 Redo contrast tuning curve fits?
% CSENSITIVITY_GROUPING(1) | 0/1 Group analyses of contrast sensitivity? 
% ""_FORCE (0)             | 0/1 Force re-run of group analyses of contrast
%                          |       sensitivity?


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


CONTRAST_TC = 1;
CT_TC_FORCE = 1;
CONTRAST_FITS = 1;
CONTRAST_FITS_FORCE = 1;


OD_DIR_TC = 1; OD_DIR_FITS = 1; OD_DIR_FITS_FORCE = 1; OD_DIR_TC_FORCE = 1;

assign(varargin{:}); % set the user's preferences

workspace2struct,

if DIR_TUNING_CURVES,
    c_t = ndi.calc.stimulus.tuningcurve(S);
    % find direction tuning curves labeled with 'Purpose: Assessing direction of motion tuning'
    clear parameters;
    parameters.input_parameters.independent_label='Direction';
    parameters.input_parameters.independent_parameter = 'angle';
    parameters.input_parameters.best_algorithm = 'empirical_maximum';
    parameters.input_parameters.depends_on = struct('name','stimulus_response_scalar_id','value','');
    parameters.input_parameters.selection(1) = struct('property','angle','operation','hasfield','value','varies');
    parameters.input_parameters.selection(2) = struct('property','sFrequency','operation','exact_number','value','best');
    parameters.input_parameters.selection(3) = struct('property','tFrequency','operation','exact_number','value','best');
    parameters.input_parameters.selection(4) = struct('property','contrast','operation','exact_number','value','greatest');
    parameters.input_parameters.selection(5) = struct('property','angle','operation','hasnumericvalue','value',270);
    parameters.input_parameters.selection(6) = struct('property','loops','operation','hasnumericvalue','value',0);
    parameters.depends_on = vlt.data.emptystruct('name','value');
    parameters.query = c_t.default_parameters_query(parameters);
    dir_motion_d = S.database_search(ndi.query('openminds.fields.name','exact_string','Purpose: Assessing direction of motion tuning')&ndi.query('openminds.openminds_type','exact_string','https://openminds.ebrains.eu/controlledTerms/StimulationApproach'));
    if ~isempty(dir_motion_d),
        q1 = ndi.query('stimulus_response.stimulator_epochid','exact_string',dir_motion_d{1}.document_properties.epochid.epochid);
        for i=2:numel(dir_motion_d),
            q1 = q1|ndi.query('stimulus_response.stimulator_epochid','exact_string',dir_motion_d{i}.document_properties.epochid.epochid);
        end;
    else,
        q1 = ndi.query('','isa','nothing');
    end;
    parameters.query.query = parameters.query.query & q1;
    docs = c_t.run(vlt.data.conditional(DIR_TC_FORCE,'NoAction','Replace'),parameters);
end;

if DIR_FITS,
    co = ndi.calc.vis.oridir_tuning(S);
    parameters = co.default_search_for_input_parameters();
    parameters.query.query = ndi.query('stimulus_tuningcurve.independent_variable_label','contains_string','Direction','');
    co.run(vlt.data.conditional(DIR_FITS_FORCE,'NoAction','Replace'),parameters);
end;


if TF_TUNING_CURVES,
    c_tf = ndi.calc.stimulus.tuningcurve(S);
    % break out contrast tuning curves
    clear parameters;
    parameters.input_parameters.independent_label='Temporal_Frequency (best DIR)';
    parameters.input_parameters.independent_parameter = 'tFrequency';
    parameters.input_parameters.best_algorithm = 'empirical_maximum';
    parameters.input_parameters.depends_on = struct('name','stimulus_response_scalar_id','value','');
    parameters.input_parameters.selection = struct('property','angle','operation','exact_number','value','best');
    parameters.input_parameters.selection(2) = struct('property','angle','operation','hasfield','value','varies');
    parameters.input_parameters.selection(3) = struct('property','tFrequency','operation','hasfield','value','varies');
    parameters.input_parameters.selection(4) = struct('property','angle','operation','hasnumericvalue','value',270);
    parameters.input_parameters.selection(5) = struct('property','loops','operation','hasnumericvalue','value',0);    
    parameters.depends_on = vlt.data.emptystruct('name','value');
    docs = c_tf.run(vlt.data.conditional(TF_TC_FORCE,'NoAction','Replace'),parameters);
end;

if TF_FITS,
    c_tft = ndi.calc.vis.temporal_frequency_tuning(S);
    parameters = c_tft.default_search_for_input_parameters();
    parameters.query.query = ndi.query('stimulus_tuningcurve.independent_variable_label','contains_string','Temporal_Frequency (best DIR)','');
    docs = c_tft.run(vlt.data.conditional(TF_FITS_FORCE,'NoAction','Replace'),parameters);
end;


if SF_TUNING_CURVES,
    c_sf = ndi.calc.stimulus.tuningcurve(S);
    % break out contrast tuning curves
    clear parameters;
    parameters.input_parameters.independent_label='Spatial Frequency (best DIR)';
    parameters.input_parameters.independent_parameter = 'sFrequency';
    parameters.input_parameters.best_algorithm = 'empirical_maximum';
    parameters.input_parameters.depends_on = struct('name','stimulus_response_scalar_id','value','');
    parameters.input_parameters.selection = struct('property','angle','operation','exact_number','value','best');
    parameters.input_parameters.selection(2) = struct('property','angle','operation','hasfield','value','varies');
    parameters.input_parameters.selection(3) = struct('property','sFrequency','operation','hasfield','value','varies');
    parameters.input_parameters.selection(4) = struct('property','loops','operation','hasnumericvalue','value',0);    
    parameters.input_parameters.selection(5) = struct('property','contrast','operation','exact_number','value',1);
    parameters.depends_on = vlt.data.emptystruct('name','value');
    docs = c_sf.run(vlt.data.conditional(SF_TC_FORCE,'NoAction','Replace'),parameters);
end;

if SF_FITS,
    c_sft = ndi.calc.vis.spatial_frequency_tuning(S);
    parameters = c_sft.default_search_for_input_parameters();
    parameters.query.query = ndi.query('stimulus_tuningcurve.independent_variable_label','contains_string','Spatial Frequency (best DIR)','');
    docs = c_sft.run(vlt.data.conditional(SF_FITS_FORCE,'NoAction','Replace'),parameters);
end;

if OD_DIR_TC,
    c_t = ndi.calc.stimulus.tuningcurve(S);
    % find direction tuning curves labeled with 'Purpose: Assessing ocular dominance or binocular matching'
    purpose_string = 'Purpose: Assessing ocular dominance or binocular matching';
    clear parameters;
    parameters.input_parameters.independent_label='Direction (OD)';
    parameters.input_parameters.independent_parameter = 'angle';
    parameters.input_parameters.best_algorithm = 'empirical_maximum';
    parameters.input_parameters.depends_on = struct('name','stimulus_response_scalar_id','value','');
    parameters.input_parameters.selection(1) = struct('property','angle','operation','hasfield','value','varies');
    parameters.input_parameters.selection(2) = struct('property','sFrequency','operation','exact_number','value','best');
    parameters.input_parameters.selection(3) = struct('property','tFrequency','operation','exact_number','value','best');
    parameters.input_parameters.selection(4) = struct('property','contrast','operation','exact_number','value','greatest');
    parameters.input_parameters.selection(5) = struct('property','angle','operation','hasnumericvalue','value',270);
    parameters.input_parameters.selection(6) = struct('property','loops','operation','hasnumericvalue','value',0);
    parameters.depends_on = vlt.data.emptystruct('name','value');
    parameters.query = c_t.default_parameters_query(parameters);
    dir_motion_d = S.database_search(ndi.query('openminds.fields.name','exact_string',purpose_string) & ...
        ndi.query('openminds.openminds_type','exact_string','https://openminds.ebrains.eu/controlledTerms/StimulationApproach'));
    if ~isempty(dir_motion_d),
        q1 = ndi.query('stimulus_response.stimulator_epochid','exact_string',dir_motion_d{1}.document_properties.epochid.epochid);
        for i=2:numel(dir_motion_d),
            q1 = q1|ndi.query('stimulus_response.stimulator_epochid','exact_string',dir_motion_d{i}.document_properties.epochid.epochid);
        end;
    else,
        q1 = ndi.query('','isa','nothing');
    end;
    parameters.query.query = parameters.query.query & q1;
    docs = c_t.run(vlt.data.conditional(OD_DIR_TC_FORCE,'NoAction','Replace'),parameters);
end;

if OD_DIR_FITS,
    co = ndi.calc.vis.oridir_tuning(S);
    parameters = co.default_search_for_input_parameters();
    parameters.query.query = ndi.query('stimulus_tuningcurve.independent_variable_label','contains_string','Direction (OD)','');
    co.run(vlt.data.conditional(OD_DIR_FITS_FORCE,'NoAction','Replace'),parameters);
end;

if CONTRAST_TC,
    c_t = ndi.calc.stimulus.tuningcurve(S);
    % find direction tuning curves labeled with 'Purpose: Assessing contrast tuning'
    purpose_string = 'Purpose: Assessing contrast tuning';
    clear parameters;
    parameters.input_parameters.independent_label='Contrast';
    parameters.input_parameters.independent_parameter = 'contrast';
    parameters.input_parameters.best_algorithm = 'empirical_maximum';
    parameters.input_parameters.depends_on = struct('name','stimulus_response_scalar_id','value','');
    parameters.input_parameters.selection(1) = struct('property','contrast','operation','hasfield','value','varies');
    parameters.input_parameters.selection(2) = struct('property','sFrequency','operation','exact_number','value','best');
    parameters.input_parameters.selection(3) = struct('property','tFrequency','operation','exact_number','value','best');
    parameters.input_parameters.selection(4) = struct('property','angle','operation','exact_number','value','best');
    parameters.input_parameters.selection(5) = struct('property','loops','operation','hasnumericvalue','value',0);
    parameters.depends_on = vlt.data.emptystruct('name','value');
    parameters.query = c_t.default_parameters_query(parameters);
    contrast_d = S.database_search(ndi.query('openminds.fields.name','exact_string',purpose_string) & ...
        ndi.query('openminds.openminds_type','exact_string','https://openminds.ebrains.eu/controlledTerms/StimulationApproach'));
    if ~isempty(contrast_d),
        q1 = ndi.query('stimulus_response.stimulator_epochid','exact_string',contrast_d{1}.document_properties.epochid.epochid);
        for i=2:numel(contrast_d),
            q1 = q1|ndi.query('stimulus_response.stimulator_epochid','exact_string',contrast_d{i}.document_properties.epochid.epochid);
        end;
    else,
        q1 = ndi.query('','isa','nothing');
    end;
    parameters.query.query = parameters.query.query & q1;
    docs = c_t.run(vlt.data.conditional(CT_TC_FORCE,'NoAction','Replace'),parameters);
end;

if CONTRAST_FITS,
    cc = ndi.calc.vis.contrast_tuning(S);
    cc.run(vlt.data.conditional(CONTRAST_FITS_FORCE,'NoAction','Replace'));
end;

