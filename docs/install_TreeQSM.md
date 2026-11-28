# Installing TreeQSM

The `TreeQSM/` folder of this repository is a modified copy of TreeQSM 2.4.1 (original: https://github.com/InverseTampere/TreeQSM) that reads `.las` files and runs in batch (`run_treeqsm.m`).

1. Install MATLAB with the following toolboxes:
   - Statistics and Machine Learning Toolbox (`pdist2` in the TreeQSM core)
   - Lidar Toolbox (`lasFileReader`, `readPointCloud` in `run_treeqsm.m`)
   - Computer Vision Toolbox (`pointCloud` objects returned by `readPointCloud`)

   A free trial is available at https://www.mathworks.com/campaigns/products/trials.html
2. No path needs to be edited: `02_MLS_pipeline.Rmd` calls MATLAB and adds `TreeQSM/src` to the MATLAB path. If the MATLAB executable is not on the system PATH, set `matlab` in the Rmd (e.g. `"C:/Program Files/MATLAB/R2025b/bin/matlab.exe"`).
3. For manual use inside MATLAB, run `TreeQSM/Inicial.m` to add `src` to the path.
