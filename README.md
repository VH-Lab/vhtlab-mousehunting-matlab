# vhtlab-mousehunting-matlab
Analysis code for Diane's mouse hunting project (Turrigiano Lab/VH Lab collaboration)

## Major step 1: bring data from suite2p into the vhlab-TwoPhoton system

1. Locate your suite2p directory and make a directory where you will store the vhlab data.  Example:
```[matlab]
suite2p_exper_dir = '/Volumes/van-hooser-lab/Users/Diane/For_Steve/SCN1-722/'

new_exper_dir = '/Users/vanhoosr/Desktop/2722-05-05'

directory_mapping{1}{1} = 't00001-2-3'; % from suite2p
directory_mapping{1}{2} = {'t00001-001', 't00002-001', 't00003-001' }; % to vhlab

directory_mapping{2}{1} = 't00004-6-7';
directory_mapping{2}{2} = {'t00004-001', 't00006-001', 't00007-001' };

channel_mapping = [ 0 2]; % map from suite2p channel 0 to vhlab channel 2

do_it = 1; % first test with do_it = 0

```

2. Call our method to import the data
```
b = suite2ptifs2prairieview(suite2p_exper_dir,new_exper_dir,directory_mapping,channel_mapping,do_it)
```

3. Copy the relevant `t0000X` files from the original stimulus computer records into your new directory. The `t0000x` directories should sit in the same directory as `t0000x-001` that has the 2-photon information.

4. Set up a stack in order to import the cells with ``twophotonbulkload``. Use "choose dir" and Navigate to the vhlab 2-photon directory to find your directory. Then, choose "New stack". You can call it something like "site1". Then, use "Add Slice" to add all of the directories to the stack and use the "Save" button.

5. Now it is time to import the cell definitions:
```[matlab]
tpstack_file = '/Users/vanhoosr/Desktop/2722-05-05/analysis/scratch/site1.stack';

suite2p_Fall_file = '/Volumes/van-hooser-lab/Users/Diane/For_Steve/SCN1-722/t00001-2-3/suite2p/plane0/Fall.mat';
lead_t_dir = 't00001';

suite2p_importcells2stack(suite2p_Fall_file, lead_t_dir, tpstack_file)

suite2p_Fall_file = '/Volumes/van-hooser-lab/Users/Diane/For_Steve/SCN1-722/t00004-6-7/suite2p/plane0/Fall.mat';
lead_t_dir = 't00004';

suite2p_importcells2stack(suite2p_Fall_file, lead_t_dir, tpstack_file)
```

