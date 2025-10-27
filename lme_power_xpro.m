% 1. Define the parameters for your experiment.
%    The first item in the cell array is the primary factor you want to test.
categories_name = {'Condition', 'Hunting_day'}; 
y_name = 'Data';
reference_category = 'Hunting No-Xpro';   % The control group for 'Condition'
group_name = 'Animal';                    % The random effect (subjects)
category_to_test = 'Hunting XPro';      % The experimental group for 'Condition'
target_power = 0.80;                      % The desired power level (e.g., 80%)

% 2. Run the LME power analysis function.
[mdes, power_curve] = vlt.stats.power.run_lme_power_analysis( ...
    t, ...
    categories_name, ...
    y_name, ...
    reference_category, ...
    group_name, ...
    category_to_test, ...
    target_power, ...
    'Method', 'shuffle' ... % Using 'shuffle' is a robust, non-parametric choice
);

% 3. View the results.
% The plot will show the full power curve.
% The variables in your workspace will give you the details:
fprintf('The Minimum Detectable Effect Size for 80%% power is: %.3f\n', mdes);
disp('Full Power Curve Data:');
disp(power_curve);
