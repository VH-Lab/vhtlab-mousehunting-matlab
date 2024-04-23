

prefix = '/Volumes/DataDrive1/diane/';

diane_dirnames = { '2136-05-05','2138-05-05','2722-05-05','2723-05-05','2727-05-05','2146-05-05','2148-05-05','2150-05-05','2153-05-05','2145-05-05','2154-05-05','2156-05-05','2144-05-05','2169-05-05','2171-05-05','2173-05-05'};
conditions = {'hunting','control','control','control','hunting','control','control','control','control','hunting','hunting','hunting','hunting','hunting','crap','control'};
element_name = {'ref t00001','ref t00001','ref t00001','ref t00001', 'ref t00001', 'ref t00003','ref t00002','ref t00001','ref t00002','ref t00003','ref t00003','ref t00002','ref t00003','ref t00004','ref t00002','ref t00002'};

S = [];

for i=1:numel(diane_dirnames),
	i,
	%S{i} = ndi.session.dir([prefix diane_dirnames{i}]);
    if ~strcmp('2156-05-05',diane_dirnames{i}),
    	bigtable_dir{i} = ndi.viz.bigtable.tuning_curve_dir(S{i},element_name{i},1,conditions{i},'Direction','roi');
    	bigtable_sf{i} = ndi.viz.bigtable.tuning_curve_sf(S{i},element_name{i},1,conditions{i},'Spatial Frequency (best DIR','roi');
    end;
	bigtable_tf{i} = ndi.viz.bigtable.tuning_curve_tf(S{i},element_name{i},1,conditions{i},'Temporal_Frequency (best DIR','roi');
end;

bigtable_tf2 = cat(1,bigtable_tf{:});
bigtable_sf2 = cat(1,bigtable_sf{:});
bigtable_dir2 = cat(1,bigtable_dir{:});

I = setdiff(1:size(bigtable_tf2,1),find(strcmp(bigtable_tf2.subject_name,'SCN1-729@turrigianolab.org')));
bigtable_tf2 = bigtable_tf2(I,:);

I = setdiff(1:size(bigtable_sf2,1),find(strcmp(bigtable_sf2.subject_name,'SCN1-729@turrigianolab.org')));
bigtable_sf2 = bigtable_sf2(I,:);

I = setdiff(1:size(bigtable_dir2,1),find(strcmp(bigtable_dir2.subject_name,'SCN1-729@turrigianolab.org')));
bigtable_dir2 = bigtable_dir2(I,:);

diane_plot_dir_ind(bigtable_dir2);
set(gcf,'tag','OriDir_Individual');
diane_plot_sf_ind(bigtable_sf2);
set(gcf,'tag','SF_Individual');
diane_plot_tf_ind(bigtable_tf2);
set(gcf,'tag','TF_Individual');

diane_plot_dir(bigtable_dir2);
set(gcf,'tag','OriDir_AllCells');
diane_plot_sf(bigtable_sf2);
set(gcf,'tag','SF_AllCells');
diane_plot_tf(bigtable_tf2);
set(gcf,'tag','TF_AllCells');
