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

3. Set up a stack in order to import the cells.
```
twophotonbulkload
```

