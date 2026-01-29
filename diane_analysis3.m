

prefix = '/Users/vanhoosr/data/diane/';

diane_dirnames = { '2252-05-05', '2253-05-05', '2254-05-05', '2255-05-05', '2256-05-05', '2257-05-05' , '2258-05-05', '2260-05-05', '2261-05-05', '2262-05-05', '2263-05-05', '2264-05-05',...
   '2271-05-05', '2272-05-05', '2273-05-05', '2274-05-05', '2276-05-05','2278-05-05','2279-05-05','2280-05-05','2281-05-05'};

conditions = {'hunting_xpro','control_xpro','hunting_xpro','control_xpro','hunting_xpro','control_xpro', 'control_xpro', 'hunting_xpro', 'control_xpro', 'hunting_xpro', 'hunting_xpro', 'control_xpro',...
   'hunting_xpro','control_xpro','control_xpro','hunting_xpro', 'hunting_xpro','control_xpro','hunting_xpro','hunting_xpro','control_xpro'};

element_name = {'ref t00002','ref t00002','ref t00004','ref t00003', 'ref t00002', 'ref t00003', 'ref t00002', 'ref t00002', 'ref t00003', 'ref t00002' , 'ref t00003', 'ref t00005', ...
   'ref t00002', 'ref t00002', 'ref t00002', 'ref t00002', 'ref t00002', 'ref t00002', 'ref t00002', 'ref t00002', 'ref t00002' };


S = [];

for i=1:numel(diane_dirnames),
	i,
	S{i} = ndi.session.dir([prefix diane_dirnames{i}]);
	bigtable_tf{i} = ndi.viz.bigtable.tuning_curve_tf(S{i},element_name{i},1,conditions{i},'Temporal_Frequency (best DIR','roi');
    mksqlite('close');
end;

bigtable_tf2 = cat(1,bigtable_tf{:});


for i=1:numel(diane_dirnames),
	i,
	s = S{i}.database_search(ndi.query('','isa','subject'));
	subject_name{i} = s{1}.document_properties.subject.local_identifier
    if isempty(subject_name{i})
        keyboard
    end;
    mksqlite('close');
end;

subtable = cell2table(subject_name','VariableNames',{'Subject'});
condition_table = array2table(conditions','VariableNames',{'Condition'});
subcond = [subtable condition_table];

bt = outerjoin(subcond,bigtable_tf2,'leftKey','Subject','rightKey','subject_name');


