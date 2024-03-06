

prefix = '/Volumes/van-hooser-lab/Users/Diane/Analyzed/'

diane_dirnames = { '2136-05-05','2138-05-05','2722-05-05','2723-05-05','2727-05-05','2729-05-05','2146-05-05','2148-05-05','2150-05-05','2153-05-05','2145-05-05','2154-05-05','2156-05-05','2144-05-05'};
conditions = {'hunting','control','control','control','hunting','hunting','control','control','control','control','hunting','hunting','hunting','hunting'};
element_name = {'ref t00001','ref t00001','ref t00001','ref t00001', 'ref t00001', 'ref t00001','ref t00003','ref t00002','ref t00001','ref t00002','ref t00003','ref t00003','ref t00002','ref t00003'};

S = [];

for i=1:numel(diane_dirnames),
	i,
	S{i} = ndi.session.dir([prefix diane_dirnames{i}]);
    if i~=13,
    	bigtable_dir{i} = ndi.viz.bigtable.tuning_curve_dir(S{i},element_name{i},1,conditions{i},'Direction','roi');
    	bigtable_sf{i} = ndi.viz.bigtable.tuning_curve_sf(S{i},element_name{i},1,conditions{i},'Spatial Frequency (best DIR','roi');
    end;
    if i==7, element_name{i} = 'ref t00004'; end;
	bigtable_tf{i} = ndi.viz.bigtable.tuning_curve_tf(S{i},element_name{i},1,conditions{i},'Temporal_Frequency (best DIR','roi');
end;

bigtable_tf2 = cat(1,bigtable_tf{:});
bigtable_sf2 = cat(1,bigtable_sf{:});
bigtable_dir2 = cat(1,bigtable_dir{:});
