function [primaryTable, XProTable] = loadTables(line_number)
% LOADTABLES - Load primaryTable and XProTable from external paths
%
% [PRIMARYTABLE, XPROTABLE] = bissenEtAl2026.loadTables(LINE_NUMBER)
%
% Loads the tables from the path specified in the externalPaths.txt file
% at the given LINE_NUMBER.
%
% The tables are expected to be in:
%   <base_path>/tables/dianeBigTable-2024-06-28.mat
%   <base_path>/tables/XproTableDiane-2026-01-31.mat

arguments
    line_number (1,1) double {mustBeInteger, mustBePositive}
end

mypath = bissenEtAl2026.path();
externalPathsFile = fullfile(mypath, 'externalPaths.txt');

% Read lines from the file
fid = fopen(externalPathsFile, 'rt');
if fid == -1
    error('Could not open externalPaths.txt at %s', externalPathsFile);
end

C = textscan(fid, '%s', 'Delimiter', '\n');
fclose(fid);

lines = C{1};

if line_number > length(lines)
    error('Line number %d exceeds number of lines in externalPaths.txt (%d)', line_number, length(lines));
end

base_path = lines{line_number};
% Remove single quotes if they exist in the path string (likely shell escaping)
base_path = strrep(base_path, '''', '');

primaryTableFile = fullfile(base_path, 'tables', 'dianeBigTable-2024-06-28.mat');
XProTableFile = fullfile(base_path, 'tables', 'XproTableDiane-2026-01-31.mat');

if ~exist(primaryTableFile, 'file')
     warning('File not found: %s', primaryTableFile);
end

d = load(primaryTableFile);
% Try to find the variable. If there is one variable, take it. If 'bigtable' or 'primaryTable' exists, take it.
f = fieldnames(d);
if isscalar(f)
    primaryTable = d.(f{1});
elseif ismember('bigtable', f)
    primaryTable = d.bigtable;
elseif ismember('primaryTable', f)
    primaryTable = d.primaryTable;
else
     % fallback, return the struct
     primaryTable = d;
end

if ~exist(XProTableFile, 'file')
     warning('File not found: %s', XProTableFile);
end

d = load(XProTableFile);
f = fieldnames(d);
if isscalar(f)
    XProTable = d.(f{1});
elseif ismember('XProTable', f)
    XProTable = d.XProTable;
else
    XProTable = d;
end

end
