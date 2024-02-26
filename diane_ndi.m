function S = diane_ndi(exper)


tpstack_file = ['/Users/vhlab/Desktop/Diane/Finals/' exper '-05-05/analysis/scratch/FOV1.stack'];

S = ndi.setup.vhlab('exper',['/Users/vhlab/Desktop/Diane/Finals/' exper '-05-05']);
S = ndi.session.dir(['/Users/vhlab/Desktop/Diane/Finals/' exper '-05-05']);
b = stack2ndi(tpstack_file,S);
