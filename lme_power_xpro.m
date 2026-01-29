function [mdes, power_curve] = lme_power_xpro(t, options)
% LME_POWER_XPRO - A specific wrapper for the XPro LME power analysis.
%
%   [mdes, power_curve] = LME_POWER_XPRO(t, options)
%
%   This function runs a pre-configured Linear Mixed-Effects (LME) power analysis
%   for the "XPro" experimental design. It is specifically set up to test the
%   'Condition' factor while accounting for 'Hunting_day' and the 'Animal'
%   random effect.
%
%   INPUTS:
%   t - The input data table. It must contain the columns 'Condition',
%       'Hunting_day', 'Data', and 'Animal'.
%
%   OPTIONAL NAME-VALUE PAIRS:
%   'target_power' (0.80) - The desired statistical power.
%   'plot' (true)         - Whether to generate the power curve plot.
%   'NumSimulations' (500)- The number of simulations to run per step.
%

    arguments
        t table
        options.target_power (1,1) double = 0.80
        options.plot (1,1) logical = true
        options.NumSimulations (1,1) double = 500
    end

    % 1. Define the parameters for your experiment.
    %    These are fixed for this specific analysis function.
    categories_name = {'Condition', 'Hunting_day'}; 
    y_name = 'Data';
    reference_category = 'Hunting No-Xpro';   % The control group for 'Condition'
    group_name = 'Animal';                    % The random effect (subjects)
    category_to_test = 'Hunting XPro';      % The experimental group for 'Condition'

    % 2. Run the LME power analysis function.
    [mdes, power_curve] = vlt.stats.power.run_lme_power_analysis( ...
        t, ...
        categories_name, ...
        y_name, ...
        reference_category, ...
        group_name, ...
        category_to_test, ...
        options.target_power, ...
        'ShufflePredictor', 'Condition', ... % Shuffle the 'Condition' column for robust simulation
        'plot', options.plot, ...
        'NumSimulations', options.NumSimulations ...
    );

    % 3. View the results.
    % The plot will show the full power curve if plotting is enabled.
    % The variables in your workspace will give you the details:
    fprintf('The Minimum Detectable Effect Size for %.0f%% power is: %.3f\n', options.target_power*100, mdes);
    disp('Full Power Curve Data:');
    disp(power_curve);

end
