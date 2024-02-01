# vhtlab-mousehunting-matlab
Analysis code for Diane's mouse hunting project (Turrigiano Lab/VH Lab collaboration)

## Major step 1: bring data from suite2p into the vhlab-TwoPhoton system

1. Locate your suite2p directory and make a directory where you will store the vhlab data and create variable for these paths.  Example:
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

3. Copy the relevant `t0000X` files from the original stimulus computer records _into your new directory_. The `t0000x` directories should sit in the same directory as `t0000x-001` that has the 2-photon information. If necessary, edit the `reference.txt` files in the `t0000x` directories to indicate which fields of view should or should not be combined. Records with the same reference number are assumed to be attempts to image the same cells.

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

6. Now go over to the vhlab 2-photon editor and press the "Load" button. You should see your cells drawn. Keep the window open.

## Major step 2: analyze the data and prepare it for import into NDI

1. In the vhlab 2-photon editor, go to the first directory (usually t00001) and press the Analyze Stim button below. It will chug for a few minutes before popping up the responses. Continue down the list, going to each directory in turn. When you are done, you can close the vhlab 2-photon windows.

2. Make a new file `subject.txt` in your vhlab directory. Name it with your subject, such as `Ai4-22@turrigianolab.org`

3. Now run the exporter to NDI:
```[matlab]
tpstack_file = '/Volumes/van-hooser-lab/Users/Diane/For_Diane/2722-05-05/analysis/scratch/stack1.stack';
S = ndi.setup.vhlab('2722','/Users/vanhoosr/Desktop/2722-05-05');
S = ndi.session.dir('/Volumes/van-hooser-lab/Users/Diane/For_Diane/2722-05-05');
b = stack2ndi(tpstack_file,S);
```
4. If all went well, great. If not, you may need to re-run the whole export again. To do this, first delete the directory `.ndi` from your vhlab directory. You can do this with `!rm -rf /Users/vhlab/Desktop/Diane/Finals/2xxxx-xx-xx/.ndi` . Be careful with that, though, because it deletes everything in the directory specified and all directories inside that directory.




