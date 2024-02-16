

%Control: SCN1-722 and 723, Ai14-3 (138)
%Hunting: SCN1-727 and 729, Ai14-1 (136)

prefix = '/Volumes/van-hooser-lab/Users/Diane/Analyzed/'

diane_dirnames = { '2136-05-05','2138-05-05','2722-05-05','2723-05-05','2727-05-05','2729-05-05'};
conditions = {'hunting','control','control','control','hunting','hunting'};
element_name = {'ref t00001','ref t00001','ref t00001','ref t00001', 'ref t00001', 'ref t00001'};

S = [];

for i=1:numel(diane_dirnames),
	S{i} = ndi.session.dir([prefix diane_dirnames{i}]);
	bigtable_tf{i} = ndi.viz.bigtable.tuning_curve_tf(S{i},element_name{i},1,conditions{i},'Temporal_Frequency (best DIR','roi');
	bigtable_sf{i} = ndi.viz.bigtable.tuning_curve_sf(S{i},element_name{i},1,conditions{i},'Spatial Frequency (best DIR','roi');
	{i} = ndi.viz.bigtable.tuning_curve_dir(S{i},element_name{i},1,conditions{i},'Direction','roi');

end;

bigtable_tf2 = cat(1,bigtable_tf{:});
bigtable_sf2 = cat(1,bigtable_sf{:});
bigtable_dir2 = cat(1,bigtable_dir{:});
