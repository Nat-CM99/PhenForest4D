function run_treeqsm(resultsPath, xyzPath, savePlots, fileNames)
    % RUN_TREEQSM  Reconstructs one QSM per tree from .xyz point clouds.
    %   resultsPath  Output folder of the QSMs (.mat and tree attribute .txt files).
    %   xyzPath      Folder with one .xyz file (columns X Y Z, space separated) per tree.
    %   savePlots    (optional, default true) Saves the QSM over the point cloud in resultsPath/plots.
    %   fileNames    (optional) Cell array with the names of the .xyz files to process (default: all files in xyzPath).
    if nargin < 3, savePlots = true; end
    plotsPath = fullfile(resultsPath, 'plots');
    if savePlots && ~exist(plotsPath, 'dir'), mkdir(plotsPath); end
    files = dir(fullfile(xyzPath, '*.xyz'));
    if nargin > 3, files = files(ismember({files.name}, fileNames)); end
    for k = 1:numel(files)
        try
            P = readmatrix(fullfile(files(k).folder, files(k).name), 'FileType', 'text');
            P = P(:, 1:3);
            [~, name, ~] = fileparts(files(k).name);
            inputs = define_input(P, 1, 1, 1);
            inputs.OnlyTree = 1;
            inputs.plot = 0;
            inputs.name = name;
            disp(['Tree: ', name]);
            QSM = treeqsm(P, inputs, resultsPath);
            if savePlots, plot_qsm_cloud(QSM(1), P, fullfile(plotsPath, [name, '.png'])); end
        catch ME
            disp(['Error processing file: ', files(k).name]);
            disp(['Error message: ', ME.message]);
        end
    end
end

function plot_qsm_cloud(QSM, P, file)
    fig = figure('Visible', 'off', 'Position', [100 100 700 1000], 'Color', 'w');
    plot_cylinder_model(QSM.cylinder, 'order', fig.Number, 20, 1);
    hold on
    plot3(P(:, 1), P(:, 2), P(:, 3), '.', 'Color', [0.6 0.6 0.6], 'MarkerSize', 1);
    view(0, 0); axis equal off
    fig.Visible = 'off';
    exportgraphics(fig, file, 'Resolution', 200);
    close(fig);
end
