# PhenForest4D
Open-source pipeline that integrates LiDAR (UAS-LiDAR and MLS) and spectral (RGB and multispectral) sensors for the automated extraction of individual-tree phenotypes in tree breeding trials.

## Contents
| File | Description |
|---|---|
| `01_UAS-LiDAR_pipeline.Rmd` | UAS-LiDAR: preprocessing, instance segmentation (LMF + silva2016), crown metrics |
| `02_MLS_pipeline.Rmd` | MLS and MLS+UAS-LiDAR: preprocessing, instance segmentation (3DFin + post-segmentation filters), semantic segmentation (FSCT + TreeLS + filters), QSM (TreeQSM + ITSMe, AdTree + lidUrb), crown, stem and branch metrics |
| `03_Spectral_pipeline.Rmd` | 29 vegetation indices (13 RGB, 16 multispectral) extracted per tree with a 1 m circular buffer on the experimental grid |
| `R/` | Functions used by the pipelines (sourced in the setup chunk); each function documents its arguments |
| `TreeQSM/` | Modified TreeQSM 2.4.1 (batch run on `.xyz` files via `run_treeqsm.m`; changes listed in `TreeQSM/README.md`) |
| `3DFin/3DFinconfig.ini` | 3DFin parameters |
| `docs/install_*.md` | Installation of 3DFin, AdTree and TreeQSM |
| `docs/output_metrics.md` | Description and units of every output column |

## Test dataset
Download: https://drive.google.com/drive/folders/1Vufd0jYseJBuL0fNt3iprlHt1-q8WreN?usp=sharing
MLS and UAS-LiDAR point clouds of a 10 m × 10 m subset of the trial, in local coordinates (no CRS)

## Requirements
- R (tested with 4.6.1). Packages are installed and loaded with `pacman` in the setup chunk of each pipeline. rLiDAR depends on the archived package `rgeos` (see "Packages and functions" in the LiDAR pipelines).
- 3DFin Python package (`docs/install_3DFin.md`).
- FSCT via ForestClassR, which creates its own Python environment on first use (`ForestClassR::setup_env("ForestClassR")`).
- MATLAB with the Statistics and Machine Learning Toolbox (`docs/install_TreeQSM.md`).
- AdTree executable in `AdTree/bin/` (`docs/install_AdTree.md`).

## Usage
1. Clone the repository and extract the test dataset into `data/`.
2. Set the repository folder as the working directory and run `01_UAS-LiDAR_pipeline.Rmd`, then `02_MLS_pipeline.Rmd`. Paths and parameters are set in the "Paths and parameters" chunk of each pipeline; outputs go to `01_preprocessing/`, `02_processing/` and `03_databases/`. Chunks marked `eval=FALSE` are optional (parameter tests, raster summaries, intersection with experimental plots).
3. Spectral data (not included in the test dataset): set the orthomosaics and the grid polygons in `03_Spectral_pipeline.Rmd`. Multispectral bands are expected as digital numbers (scale 65535); the blue band for SIPI is taken from the RGB orthomosaic, resampled to the multispectral grid.

## License
GPL-3.0 (see `LICENSE`). The modified copy of TreeQSM in `TreeQSM/` is © Pasi Raumonen, GPL-3.0 (see `TreeQSM/LICENSE.md`).

## Initial processing pipeline
<img width="5438" height="1966" alt="Initial processing pipeline" src="https://github.com/user-attachments/assets/559cc82a-9e95-43eb-9d67-a766e88749c6" />

## UAS-LiDAR processing pipeline
<img width="4022" height="1120" alt="UAS-LiDAR processing pipeline" src="https://github.com/user-attachments/assets/5e693028-f9bf-4e8f-92e3-9e0ae5335c1c" />

## MLS/MLS+UAS-LiDAR processing pipeline
<img width="5478" height="1750" alt="MLS and MLS+UAS-LiDAR processing pipeline" src="https://github.com/user-attachments/assets/c69ce6a6-e063-4a24-9ae5-a7c58683ebb5" />

## Instance segmentation breakdown
<img width="5002" height="2774" alt="Instance segmentation breakdown" src="https://github.com/user-attachments/assets/e9e81a24-cc4f-4495-b705-cb513dc7210a" />

## Semantic segmentation breakdown
<img width="5236" height="2255" alt="Semantic segmentation breakdown" src="https://github.com/user-attachments/assets/9e37aba7-da91-4cec-b776-f361ae5e3218" />

## Impact of semantic segmentation on QSM modeling
<img width="3762" height="2272" alt="Impact of semantic segmentation on QSM modeling" src="https://github.com/user-attachments/assets/2befff40-9a41-47be-bf9e-a9438943b9e8" />

## Software
| Software | Repository |
|---|---|
| 3DFin | https://github.com/3DFin/3DFin |
| AdTree | https://github.com/tudelft3d/AdTree |
| ForestClassR | https://github.com/lucasbielak/ForestClassR |
| FSCT | https://github.com/SKrisanski/FSCT |
| ITSMe | https://github.com/lmterryn/ITSMe |
| lidR | https://github.com/r-lidar/lidR |
| lidUrb | https://github.com/Blecigne/lidUrb |
| rLiDAR | https://github.com/carlos-alberto-silva/rLiDAR |
| terra | https://github.com/rspatial/terra |
| TreeLS | https://github.com/tiagodc/TreeLS |
| TreeQSM | https://github.com/InverseTampere/TreeQSM |

## References
de Conto, T. (2020). *TreeLS: Terrestrial point cloud processing of forest data* (R package version 2.0.2) [Computer software]. https://cran.r-project.org/src/contrib/Archive/TreeLS/

Du, S., Lindenbergh, R., Ledoux, H., Stoter, J., & Nan, L. (2019). AdTree: Accurate, detailed, and automatic modelling of laser-scanned trees. *Remote Sensing, 11*(18), 2074. https://doi.org/10.3390/rs11182074

Hijmans, R. J. (2024). *terra: Spatial data analysis* (R package version 1.7-83) [Computer software]. https://CRAN.R-project.org/package=terra

Krisanski, S., Taskhiri, M. S., Gonzalez Aracil, S., Herries, D., Muneri, A., Gurung, M. B., Montgomery, J., & Turner, P. (2021). Forest Structural Complexity Tool: An open source, fully-automated tool for measuring forest point clouds. *Remote Sensing, 13*(22), 4677. https://doi.org/10.3390/rs13224677

Laino, D., Cabo, C., Prendes, C., Janvier, R., Ordóñez, C., Nikonovas, T., Doerr, S., & Santín, C. (2024). 3DFin: A software for automated 3D forest inventories from terrestrial point clouds. *Forestry, 97*(4), 479–496. https://doi.org/10.1093/forestry/cpae020

Lecigne, B. (n.d.). *lidUrb: Urban trees analyses from terrestrial laser scanning* [Computer software]. GitHub. Retrieved May 19, 2025, from https://github.com/Blecigne/lidUrb

Raumonen, P., & Åkerblom, M. (2022). *InverseTampere/TreeQSM: Version 2.4.1* [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.6539638

Raumonen, P., Kaasalainen, M., Åkerblom, M., Kaasalainen, S., Kaartinen, H., Vastaranta, M., Holopainen, M., Disney, M., & Lewis, P. (2013). Fast automatic precision tree models from terrestrial laser scanner data. *Remote Sensing, 5*(2), 491–520. https://doi.org/10.3390/rs5020491

Rezende, L. B. (n.d.). *ForestClassR* [Computer software]. GitHub. Retrieved May 19, 2025, from https://github.com/lucasbielak/ForestClassR

Roussel, J.-R., Auty, D., Coops, N. C., Tompalski, P., Goodbody, T. R. H., Sánchez Meador, A., Bourdon, J.-F., de Boissieu, F., & Achim, A. (2020). lidR: An R package for analysis of Airborne Laser Scanning (ALS) data. *Remote Sensing of Environment, 251*, 112061. https://doi.org/10.1016/j.rse.2020.112061

Silva, C. A. (n.d.). *rLiDAR: LiDAR data processing and visualization* [Computer software]. GitHub. Retrieved May 19, 2025, from https://github.com/carlos-alberto-silva/rLiDAR

Silva, C. A., Hudak, A. T., Vierling, L. A., Loudermilk, E. L., O'Brien, J. J., Hiers, J. K., Jack, S. B., Gonzalez-Benecke, C., Lee, H., Falkowski, M. J., & Khosravipour, A. (2016). Imputation of individual longleaf pine (*Pinus palustris* Mill.) tree attributes from field and LiDAR data. *Canadian Journal of Remote Sensing, 42*(5), 554–573. https://doi.org/10.1080/07038992.2016.1196582

Terryn, L. (2022). *lmterryn/ITSMe: Submission release* (Version 1.0.0) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.6769105

Zhang, W., Qi, J., Wan, P., Wang, H., Xie, D., Wang, X., & Yan, G. (2016). An easy-to-use airborne LiDAR data filtering method based on cloth simulation. *Remote Sensing, 8*(6), 501. https://doi.org/10.3390/rs8060501
