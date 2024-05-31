

prefix = '/Volumes/DataDrive1/diane/';

diane_dirnames = { '2136-05-05','2138-05-05','2722-05-05','2723-05-05','2727-05-05','2146-05-05','2148-05-05','2150-05-05','2153-05-05','2145-05-05','2154-05-05','2156-05-05','2144-05-05','2169-05-05','2171-05-05','2173-05-05'};
conditions = {'hunting','control','control','control','hunting','control','control','control','control','hunting','hunting','hunting','hunting','hunting','crap','control'};
element_name = {'ref t00001','ref t00001','ref t00001','ref t00001', 'ref t00001', 'ref t00003','ref t00002','ref t00001','ref t00002','ref t00003','ref t00003','ref t00002','ref t00003','ref t00004','ref t00002','ref t00002'};

S = [];

for i=1:numel(diane_dirnames),
	i,
	S{i} = ndi.session.dir([prefix diane_dirnames{i}]);
end;

for i=1:numel(diane_dirnames),
	i,
	ODTable_ind{i} = diane_od(S{i});
    if isempty(ODTable_ind{i}),
        ODTable_ind{i} = [];
    end;
end;

for i=1:numel(diane_dirnames),
	i,
	ContrastTable_ind{i} = diane_contrast(S{i});
end;

for i=1:numel(diane_dirnames),
	i,
	s = S{i}.database_search(ndi.query('','isa','subject'));
	subject_name{i} = s{1}.document_properties.subject.local_identifier;
end;

subtable = cell2table(subject_name','VariableNames',{'Subject'});
condition_table = array2table(conditions','VariableNames',{'Condition'});
subcond = [subtable condition_table];

ODTable = cat(1,ODTable_ind{:});

ODTable = outerjoin(subcond,ODTable,'leftkey','Subject','rightkey','subject_name');

ContrastTable = cat(1,ContrastTable_ind{:});

ContrastTable = outerjoin(subcond,ContrastTable,'leftkey','Subject','rightkey','subject_name');

ContrastTable = renamevars(ContrastTable,'Condition','condition_name');
ODTable = renamevars(ODTable,'Condition','condition_name');


bt = outerjoin(bt,ContrastTable,'key',leftkey,'mergekeys',true);

bt = outerjoin(bt,ODTable,'key',leftkey,'mergekeys',true);

LBv = rectify(bt.LEBempirical_max_response_value);
RBv = rectify(bt.REBempirical_max_response_value);
ODi = (RBv-LBv)./(LBv+RBv);
ODi(find(isinf(ODi))) = NaN;
bt = [bt table(LBv,RBv,ODi)];

