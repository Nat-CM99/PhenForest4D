% Adds TreeQSM/src and its subfolders to the MATLAB path and saves the path.
% Only needed for manual use inside MATLAB; the R pipeline adds the path itself.
mainPath = fullfile(fileparts(mfilename('fullpath')), 'src');
if exist(fullfile(mainPath, 'treeqsm.m'), 'file') ~= 2
    error('treeqsm.m not found in: %s', mainPath);
end
addpath(genpath(mainPath));
savepath;
disp('TreeQSM/src and subfolders added to the MATLAB path.');
