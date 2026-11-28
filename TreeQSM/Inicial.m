mainPath = fullfile(fileparts(mfilename('fullpath')), 'src');
if exist(fullfile(mainPath, 'treeqsm.m'), 'file') ~= 2
    error('treeqsm.m not found in: %s', mainPath);
end
addpath(genpath(mainPath));
savepath;
disp('TreeQSM/src and subfolders added to the MATLAB path.');
