function O = spineDREADMockGroupMeans()
% spineDREADMockGroupMeans - Calculate the mean of spine size data across groups
%
% O = bissenEtAl2026.spineDREADMockGroupMeans()
%
% This function loads the table at bissenEtAl2026.data.Big_data_spine_size_SC_DREADD_mock_quintiles.xlsx
% and calculates the mean of the dependent variable 'Size' across groups defined by
% 'Condition', 'Treatment', 'NeuronID', and 'quintiles'.
%
% Outputs:
%  O - A table with columns for each of the factor names and a column called 'Mean_Size'.
%      Rows correspond to unique combinations of the factor levels.

mypath = bissenEtAl2026.path();
% The data is in +data folder inside +bissenEtAl2026
filename = fullfile(mypath, '+data', 'Big_data_spine_size_SC_DREADD_mock_quintiles.xlsx');

T = readtable(filename);

O = vlt.stats.groupMeans(T, 'Size', {'Condition', 'Treatment', 'NeuronID', 'quintiles'});
end
