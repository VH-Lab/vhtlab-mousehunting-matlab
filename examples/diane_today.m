


suite2p_exper_dir = '/Volumes/van-hooser-lab/Users/Diane/For_Steve/SCN1-722/'

new_exper_dir = '/Users/vanhoosr/Desktop/2722-05-05'

directory_mapping{1}{1} = 't00001-2-3';
directory_mapping{1}{2} = {'t00001-001', 't00002-001', 't00003-001' };

directory_mapping{2}{1} = 't00004-6-7';
directory_mapping{2}{2} = {'t00004-001', 't00006-001', 't00007-001' };

channel_mapping = [ 0 2];

do_it = 0;

b = suite2ptifs2prairieview(suite2p_exper_dir,new_exper_dir,directory_mapping,channel_mapping,do_it)

tpstack_file = '/Users/vanhoosr/Desktop/2722-05-05/analysis/scratch/site1.stack';

suite2p_Fall_file = '/Volumes/van-hooser-lab/Users/Diane/For_Steve/SCN1-722/t00001-2-3/suite2p/plane0/Fall.mat';
lead_t_dir = 't00001';

suite2p_importcells2stack(suite2p_Fall_file, lead_t_dir, tpstack_file)

suite2p_Fall_file = '/Volumes/van-hooser-lab/Users/Diane/For_Steve/SCN1-722/t00004-6-7/suite2p/plane0/Fall.mat';
lead_t_dir = 't00004';


suite2p_importcells2stack(suite2p_Fall_file, lead_t_dir, tpstack_file)





