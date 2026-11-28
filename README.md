# PhenForest4D
Open-source pipeline that integrates LiDAR (UAS-LiDAR and MLS) and spectral (RGB and multispectral) sensors for the automated extraction of individual-tree phenotypes in tree breeding trials. It accompanies the manuscript "Multiplatform LiDAR and Multispectral Pipeline for Individual-Tree Phenotyping in *Eucalyptus* Clonal Trials" (submitted to IEEE JSTARS).

**Test dataset** (MLS and UAS-LiDAR point clouds): https://drive.google.com/drive/folders/1Vufd0jYseJBuL0fNt3iprlHt1-q8WreN?usp=sharing

## Contents
| File | Description |
|---|---|
| `01_UAS-LiDAR_pipeline.Rmd` | UAS-LiDAR: preprocessing, instance segmentation (LMF + silva2016), crown metrics |
| `02_MLS_pipeline.Rmd` | MLS and MLS+UAS-LiDAR: preprocessing, instance segmentation (3DFin + post-segmentation filters), semantic segmentation (FSCT + TreeLS + filters), QSM (TreeQSM + ITSMe, AdTree + lidUrb), crown, stem and branch metrics |
| `03_Spectral_pipeline.Rmd` | 29 vegetation indices (13 RGB, 16 multispectral) extracted per tree with a 1 m circular buffer on the experimental grid |
| `R/` | Functions used by the pipelines (sourced in the setup chunk) |
| `TreeQSM/` | Modified TreeQSM 2.4.1 (batch run via `run_treeqsm.m`) |
| `3DFin/3DFinconfig.ini` | 3DFin parameters |
| `docs/install_*.md` | Installation of 3DFin, AdTree and TreeQSM |
| `docs/output_metrics.md` | Description of every output metric (Supplementary Material S2) |

Metric names in the outputs `docs/output_metrics.md`.

## Requirements
- R (tested with 4.6.1). Packages are installed and loaded with `pacman` in the setup chunk of each pipeline.
- 3DFin Python package (`docs/install_3DFin.md`).
- FSCT via ForestClassR, which creates its own Python environment (`setup_env("ForestClassR")`).
- MATLAB with Statistics and Machine Learning, Lidar and Computer Vision toolboxes (TreeQSM).
- AdTree executable in `AdTree/bin/`.

## Usage
1. Clone the repository and extract the test dataset into `data/` (`data/MLS/`, `data/UAV/`, `data/geo/`).
2. Open the repository folder as the working directory and run `01_UAS-LiDAR_pipeline.Rmd`, then `02_MLS_pipeline.Rmd`. Paths and parameters are set in the "Paths and parameters" chunk of each pipeline; outputs go to `01_preprocessing/`, `02_processing/` and `03_databases/`.
3. Spectral data: set the orthomosaics and the grid polygons in `03_Spectral_pipeline.Rmd`. Multispectral bands are expected as digital numbers (scale 65535); the blue band for SIPI is taken from the RGB orthomosaic, resampled to the multispectral grid.

## License
GPL-3.0 (see `LICENSE`). The modified copy of TreeQSM in `TreeQSM/` is © Pasi Raumonen, GPL-3.0.

## Initial processing pipeline
<img width="5438" height="1966" alt="proc_inicial_EN" src="https://github.com/user-attachments/assets/559cc82a-9e95-43eb-9d67-a766e88749c6" />

## UAS-LiDAR processing pipeline
<img width="4022" height="1120" alt="processamento_uav_EN" src="https://github.com/user-attachments/assets/5e693028-f9bf-4e8f-92e3-9e0ae5335c1c" />

## MLS/MLS+UAS-LiDAR processing pipeline
<img width="5478" height="1750" alt="processamento_mls_combinacao_EN" src="https://github.com/user-attachments/assets/c69ce6a6-e063-4a24-9ae5-a7c58683ebb5" />

## Instance segmentation breakdown
<img width="5002" height="2774" alt="instance_segmentation" src="https://github.com/user-attachments/assets/e9e81a24-cc4f-4495-b705-cb513dc7210a" />

## Semantic segmentation breakdown
<img width="5236" height="2255" alt="semantic_segmentation" src="https://github.com/user-attachments/assets/9e37aba7-da91-4cec-b776-f361ae5e3218" />

## Impact of semantic segmentation on QSM modeling
<img width="3762" height="2272" alt="impact_of_semantic_seg" src="https://github.com/user-attachments/assets/2befff40-9a41-47be-bf9e-a9438943b9e8" />

## References
**3DFin**: https://github.com/3DFin

**AdTree**: https://github.com/tudelft3d/AdTree

**ITSMe**: https://github.com/lmterryn/ITSMe

**lidUrb**: https://github.com/Blecigne/lidUrb

**ForestClassR**: https://github.com/lucasbielak/ForestClassR

**FSCT**: https://github.com/SKrisanski/FSCT

**rLiDAR**: https://github.com/carlos-alberto-silva/rLiDAR

**TreeQSM**: https://github.com/InverseTampere/TreeQSM

**lidR**: https://github.com/r-lidar/lidR

**TreeLS**: https://github.com/tiagodc/TreeLS

**terra**: https://github.com/rspatial/terra


LAINO, D. et al. 3DFin: a software for automated 3D forest inventories from terrestrial point clouds. Forestry: An International Journal of Forest Research, Oxford, 2024. Epub ahead of print. DOI: 10.1093/forestry/cpae020.

DU, S. et al. AdTree: Accurate, Detailed, and Automatic Modelling of Laser-Scanned Trees. Remote Sensing, v. 11, n. 18, p. 2074, 2019. DOI: 10.3390/rs11182074.

LOUISE, T. lmterryn/ITSMe: submission release (Version v1.0.0). [S.l.]: Zenodo, 2022. Software. DOI: 10.5281/zenodo.6769105.

LECIGNE, B. lidUrb: Urban trees analyses from terrestrial laser scanning. [S.l.]: GitHub. Disponível em: https://github.com/Blecigne/lidUrb. Acesso em: 19 maio 2025.

REZENDE, L. B. ForestClassR. [S.l.]: GitHub. Disponível em: https://github.com/lucasbielak/ForestClassR. Acesso em: 19 maio 2025.

KRISANSKI, S. et al. Forest Structural Complexity Tool—An Open Source, Fully-Automated Tool for Measuring Forest Point Clouds. Remote Sensing, v. 13, n. 22, p. 4677, 2021. DOI: 10.3390/rs13224677.

SILVA, C. A. rLiDAR: LiDAR Data Processing and Visualization. [S.l.]: GitHub. Disponível em: https://github.com/carlos-alberto-silva/rLiDAR. Acesso em: 19 maio 2025.

ROUSSEL, J.-R. et al. lidR: An R package for analysis of Airborne Laser Scanning (ALS) data. Remote Sensing of Environment, v. 251, p. 112061, 2020. DOI: 10.1016/j.rse.2020.112061.

DE CONTO, T. TreeLS: Terrestrial point cloud processing of forest data. R package version 2.0.2. 2020. Disponível em: https://cran.r-project.org/src/contrib/Archive/TreeLS/.

SILVA, C. A. et al. Imputation of individual longleaf pine (Pinus palustris Mill.) tree attributes from field and LiDAR data. Canadian Journal of Remote Sensing, v. 42, n. 5, p. 554-573, 2016. DOI: 10.1080/07038992.2016.1196582.

HIJMANS, R. J. et al. terra: Spatial Data Analysis. R package version 1.7-83. 2024. Disponível em: https://CRAN.R-project.org/package=terra.

RAUMONEN, P.; ÅKERBLOM, M. InverseTampere/TreeQSM: Version 2.4.1. [S.l.]: Zenodo, 11 maio 2022. Software. DOI: 10.5281/zenodo.6539638.
