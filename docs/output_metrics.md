# Output metrics

Description of the tree-level metrics written by the pipelines. Column names are those of the output files. Suffixes `_1`, `_3` and `_4` identify the source package (lidUrb, rLiDAR and lidR); ITSMe columns are prefixed with `cloud.` (point cloud) or `qsm.` (TreeQSM model). Coordinates (easting, northing) are in the coordinate system of the input point cloud. Crown metrics use only the crown points: the upper `crown_rel` fraction of the tree height (UAS-LiDAR) or the `semantic` class 3 (MLS).

## UAS-LiDAR

`02_processing/UAS/metrics/crown_metrics_UAS.csv` (and `.gpkg`, with the concave hull of each crown).

| Column | Source | Base | Description |
|---|---|---|---|
| `id` |  |  | Tree ID (`treeID` of the segmentation) |
| `hc` | Own | Cloud | Crown length: vertical extent of the crown points (m) |
| `Perimeter` | Own | Cloud | Perimeter of the convex hull of the crown (m) |
| `dap_maior_c` | Own | Cloud | Largest crown diameter (m) |
| `dap_perp_c` | Own | Cloud | Crown diameter perpendicular to the largest diameter (m) |
| `LAI_1` | lidUrb | Cloud | Leaf area index |
| `TLA_1` | lidUrb | Cloud | Total leaf area (m²) |
| `c_area_1` | lidUrb | Cloud | Surface area of the crown alpha-shape mesh (m²) |
| `c_volume_1` | lidUrb | Cloud | Volume of the crown alpha-shape mesh (m³) |
| `c_area_2` | ITSMe | Cloud | Projected crown area, concave hull (m²) |
| `c_volume_2` | ITSMe | Cloud | Crown volume, 3D alpha shape (m³) |
| `LAD_10_1` | lidUrb | Cloud | Mean leaf area density in the 0–10% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_20_1` | lidUrb | Cloud | Mean leaf area density in the 10–20% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_30_1` | lidUrb | Cloud | Mean leaf area density in the 20–30% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_40_1` | lidUrb | Cloud | Mean leaf area density in the 30–40% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_50_1` | lidUrb | Cloud | Mean leaf area density in the 40–50% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_60_1` | lidUrb | Cloud | Mean leaf area density in the 50–60% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_70_1` | lidUrb | Cloud | Mean leaf area density in the 60–70% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_80_1` | lidUrb | Cloud | Mean leaf area density in the 70–80% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_90_1` | lidUrb | Cloud | Mean leaf area density in the 80–90% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_100_1` | lidUrb | Cloud | Mean leaf area density in the 90–100% layer of the crown length, from the crown base (m² m⁻³) |
| `ETOP_3` | rLiDAR | Cloud | Easting of the tree top (m) |
| `NTOP_3` | rLiDAR | Cloud | Northing of the tree top (m) |
| `EMIN_3` | rLiDAR | Cloud | Minimum easting (m) |
| `NMIN_3` | rLiDAR | Cloud | Minimum northing (m) |
| `EMAX_3` | rLiDAR | Cloud | Maximum easting (m) |
| `NMAX_3` | rLiDAR | Cloud | Maximum northing (m) |
| `EWIDTH_3` | rLiDAR | Cloud | Crown width in the east-west direction (m) |
| `NWIDTH_3` | rLiDAR | Cloud | Crown width in the north-south direction (m) |
| `HMIN_3` | rLiDAR | Cloud | Minimum height (m) |
| `HMEDIAN_3` | rLiDAR | Cloud | Median height (m) |
| `HMODE_3` | rLiDAR | Cloud | Mode of height (m) |
| `HVAR_3` | rLiDAR | Cloud | Variance of height (m²) |
| `HCV_3` | rLiDAR | Cloud | Coefficient of variation of height (%) |
| `H99TH_3` | rLiDAR | Cloud | 99th percentile of height (m) |
| `ICV_3` | rLiDAR | Cloud | Coefficient of variation of intensity (%) |
| `ISKE_3` | rLiDAR | Cloud | Skewness of intensity |
| `I05TH_3` | rLiDAR | Cloud | 5th percentile of intensity |
| `I10TH_3` | rLiDAR | Cloud | 10th percentile of intensity |
| `I15TH_3` | rLiDAR | Cloud | 15th percentile of intensity |
| `I20TH_3` | rLiDAR | Cloud | 20th percentile of intensity |
| `I25TH_3` | rLiDAR | Cloud | 25th percentile of intensity |
| `I30TH_3` | rLiDAR | Cloud | 30th percentile of intensity |
| `I35TH_3` | rLiDAR | Cloud | 35th percentile of intensity |
| `I40TH_3` | rLiDAR | Cloud | 40th percentile of intensity |
| `I45TH_3` | rLiDAR | Cloud | 45th percentile of intensity |
| `I50TH_3` | rLiDAR | Cloud | 50th percentile of intensity |
| `I55TH_3` | rLiDAR | Cloud | 55th percentile of intensity |
| `I60TH_3` | rLiDAR | Cloud | 60th percentile of intensity |
| `I65TH_3` | rLiDAR | Cloud | 65th percentile of intensity |
| `I70TH_3` | rLiDAR | Cloud | 70th percentile of intensity |
| `I75TH_3` | rLiDAR | Cloud | 75th percentile of intensity |
| `I80TH_3` | rLiDAR | Cloud | 80th percentile of intensity |
| `I90TH_3` | rLiDAR | Cloud | 90th percentile of intensity |
| `I95TH_3` | rLiDAR | Cloud | 95th percentile of intensity |
| `I99TH_3` | rLiDAR | Cloud | 99th percentile of intensity |
| `npoints_4` | lidR | Cloud | Number of points |
| `convhull_area_4` | lidR | Cloud | Area of the convex hull of the tree (m², `.stdtreemetrics`) |
| `zmax_4` | lidR | Cloud | Maximum height (m) |
| `zmean_4` | lidR | Cloud | Mean height (m) |
| `zsd_4` | lidR | Cloud | Standard deviation of height (m) |
| `zskew_4` | lidR | Cloud | Skewness of height |
| `zkurt_4` | lidR | Cloud | Kurtosis of height |
| `zentropy_4` | lidR | Cloud | Entropy of the height distribution |
| `pzabovezmean_4` | lidR | Cloud | Percentage of returns above the mean height |
| `pzabove2_4` | lidR | Cloud | Percentage of returns above 2 m |
| `zq5_4` | lidR | Cloud | 5th percentile of height (m) |
| `zq10_4` | lidR | Cloud | 10th percentile of height (m) |
| `zq15_4` | lidR | Cloud | 15th percentile of height (m) |
| `zq20_4` | lidR | Cloud | 20th percentile of height (m) |
| `zq25_4` | lidR | Cloud | 25th percentile of height (m) |
| `zq30_4` | lidR | Cloud | 30th percentile of height (m) |
| `zq35_4` | lidR | Cloud | 35th percentile of height (m) |
| `zq40_4` | lidR | Cloud | 40th percentile of height (m) |
| `zq45_4` | lidR | Cloud | 45th percentile of height (m) |
| `zq50_4` | lidR | Cloud | 50th percentile of height (m) |
| `zq55_4` | lidR | Cloud | 55th percentile of height (m) |
| `zq60_4` | lidR | Cloud | 60th percentile of height (m) |
| `zq65_4` | lidR | Cloud | 65th percentile of height (m) |
| `zq70_4` | lidR | Cloud | 70th percentile of height (m) |
| `zq75_4` | lidR | Cloud | 75th percentile of height (m) |
| `zq80_4` | lidR | Cloud | 80th percentile of height (m) |
| `zq85_4` | lidR | Cloud | 85th percentile of height (m) |
| `zq90_4` | lidR | Cloud | 90th percentile of height (m) |
| `zq95_4` | lidR | Cloud | 95th percentile of height (m) |
| `zpcum1_4` | lidR | Cloud | Cumulative percentage of returns below 10% of the maximum height |
| `zpcum2_4` | lidR | Cloud | Cumulative percentage of returns below 20% of the maximum height |
| `zpcum3_4` | lidR | Cloud | Cumulative percentage of returns below 30% of the maximum height |
| `zpcum4_4` | lidR | Cloud | Cumulative percentage of returns below 40% of the maximum height |
| `zpcum5_4` | lidR | Cloud | Cumulative percentage of returns below 50% of the maximum height |
| `zpcum6_4` | lidR | Cloud | Cumulative percentage of returns below 60% of the maximum height |
| `zpcum7_4` | lidR | Cloud | Cumulative percentage of returns below 70% of the maximum height |
| `zpcum8_4` | lidR | Cloud | Cumulative percentage of returns below 80% of the maximum height |
| `zpcum9_4` | lidR | Cloud | Cumulative percentage of returns below 90% of the maximum height |
| `itot_4` | lidR | Cloud | Sum of intensities |
| `imax_4` | lidR | Cloud | Maximum intensity |
| `imean_4` | lidR | Cloud | Mean intensity |
| `isd_4` | lidR | Cloud | Standard deviation of intensity |
| `iskew_4` | lidR | Cloud | Skewness of intensity |
| `ikurt_4` | lidR | Cloud | Kurtosis of intensity |
| `ipground_4` | lidR | Cloud | Percentage of the total intensity returned by ground points |
| `ipcumzq10_4` | lidR | Cloud | Percentage of the total intensity returned below the 10th height percentile |
| `ipcumzq30_4` | lidR | Cloud | Percentage of the total intensity returned below the 30th height percentile |
| `ipcumzq50_4` | lidR | Cloud | Percentage of the total intensity returned below the 50th height percentile |
| `ipcumzq70_4` | lidR | Cloud | Percentage of the total intensity returned below the 70th height percentile |
| `ipcumzq90_4` | lidR | Cloud | Percentage of the total intensity returned below the 90th height percentile |
| `p1th_4` | lidR | Cloud | Percentage of returns that are first returns |
| `p2th_4` | lidR | Cloud | Percentage of returns that are second returns |
| `p3th_4` | lidR | Cloud | Percentage of returns that are third returns |
| `p4th_4` | lidR | Cloud | Percentage of returns that are fourth returns |
| `p5th_4` | lidR | Cloud | Percentage of returns that are fifth returns |
| `pground_4` | lidR | Cloud | Percentage of returns classified as ground |
| `area_4` | lidR | Cloud | Area of the convex hull of the points (m², `.stdmetrics`) |
| `l_1_4` | lidR | Cloud | L-moment λ1 of height (L-location, m) |
| `l_2_4` | lidR | Cloud | L-moment λ2 of height (L-scale, m) |
| `t_3_4` | lidR | Cloud | L-skewness τ3 of height |
| `t_4_4` | lidR | Cloud | L-kurtosis τ4 of height |

## MLS and MLS+UAS-LiDAR

`03_databases/MLS/metrics_MLS.csv` (and `metrics_MLS_points.gpkg`), which joins `tree_location.csv`, `TreeQSM.csv`, `ITSMe+TreeQSM.csv`, `AdTree.csv`, `crown_metrics.csv` and `stem_branch_metrics.csv` by tree ID. The columns of `crown_metrics.csv` are those of the UAS-LiDAR table except `c_area_2` and `c_volume_2`, which would duplicate `cloud.crown_area` and `cloud.crown_volume`.

| Column | Source | Base | Description |
|---|---|---|---|
| `id` |  |  | Tree ID |
| `row` |  |  | Planting row |
| `geometry` |  |  | Tree position, mean X and Y of the tree points (GeoPackage only) |
| `TotalVolume` | TreeQSM | QSM | Total wood volume, stem + branches (L) |
| `TrunkVolume` | TreeQSM | QSM | Stem volume (L) |
| `BranchVolume` | TreeQSM | QSM | Branch volume (L) |
| `TreeHeight` | TreeQSM | QSM | Tree height (m) |
| `TrunkLength` | TreeQSM | QSM | Stem length (m) |
| `BranchLength` | TreeQSM | QSM | Total branch length (m) |
| `TotalLength` | TreeQSM | QSM | Total length, stem + branches (m) |
| `NumberBranches` | TreeQSM | QSM | Number of branches |
| `MaxBranchOrder` | TreeQSM | QSM | Maximum branch order |
| `TrunkArea` | TreeQSM | QSM | Stem surface area (m²) |
| `BranchArea` | TreeQSM | QSM | Branch surface area (m²) |
| `TotalArea` | TreeQSM | QSM | Total wood surface area (m²) |
| `DBHqsm` | TreeQSM | QSM | DBH from the QSM cylinder at 1.3 m (m) |
| `DBHcyl` | TreeQSM | QSM | DBH from a cylinder fitted to the points at breast height (m) |
| `CrownDiamAve` | TreeQSM | QSM | Mean crown diameter (m) |
| `CrownDiamMax` | TreeQSM | QSM | Maximum crown diameter (m) |
| `CrownAreaConv` | TreeQSM | QSM | Projected crown area, convex hull (m²) |
| `CrownAreaAlpha` | TreeQSM | QSM | Projected crown area, alpha shape (m²) |
| `CrownBaseHeight` | TreeQSM | QSM | Crown base height (m) |
| `CrownLength` | TreeQSM | QSM | Crown length (m) |
| `CrownRatio` | TreeQSM | QSM | Crown length divided by tree height |
| `CrownVolumeConv` | TreeQSM | QSM | Crown volume, convex hull (m³) |
| `CrownVolumeAlpha` | TreeQSM | QSM | Crown volume, alpha shape (m³) |
| `cloud.dbh` | ITSMe | Cloud | DBH, least-squares circle fit at breast height (m) |
| `cloud.fdbh` | ITSMe | Cloud | Functional DBH from the concave hull area of the breast-height slice (m); dropped when not available for any tree |
| `cloud.X` | ITSMe | Cloud | Easting of the tree position (m) |
| `cloud.Y` | ITSMe | Cloud | Northing of the tree position (m) |
| `cloud.ht` | ITSMe | Cloud | Tree height (m) |
| `cloud.crown_area` | ITSMe | Cloud | Projected crown area, concave hull of the crown points (m²) |
| `cloud.crown_volume` | ITSMe | Cloud | Crown volume, 3D alpha shape of the crown points (m³) |
| `qsm.stem_branch_angle` | ITSMe + TreeQSM | QSM | Median branching angle of the 1st-order branches (degrees; 0 upward, 180 downward) |
| `qsm.stem_branch_cluster_size` | ITSMe + TreeQSM | QSM | Mean number of 1st-order branches per 40 cm height interval |
| `qsm.volume_below_55` | ITSMe + TreeQSM | QSM | Relative branch volume below 55% of tree height |
| `qsm.cylinder_length_volume_ratio` | ITSMe + TreeQSM | QSM | Total length divided by volume of the branch cylinders (m⁻²) |
| `qsm.shedding_ratio` | ITSMe + TreeQSM | QSM | Stem branches without children divided by all branches in the bottom third of the stem |
| `qsm.branch_angle_ratio` | ITSMe + TreeQSM | QSM | Ratio of the median branching angles of 1st- and 2nd-order branches |
| `qsm.relative_volume_ratio` | ITSMe + TreeQSM | QSM | Percentage of volume at 80–90% of tree height divided by that at 0–10% |
| `qsm.crown_evenness` | ITSMe + TreeQSM | QSM | Ratio between the minimum heights of the highest and lowest of 8 angular crown bins |
| `qsm.stem_branch_radius` | ITSMe + TreeQSM | QSM + Cloud | Mean basal radius of the 10 largest 1st-order branches divided by tree height |
| `qsm.stem_branch_length` | ITSMe + TreeQSM | QSM + Cloud | Mean length of the 1st-order branches divided by tree height |
| `qsm.stem_branch_distance` | ITSMe + TreeQSM | QSM + Cloud | Mean distance between 1st-order branches, 1 m moving window (m) |
| `qsm.dbh_height_ratio` | ITSMe + TreeQSM | QSM + Cloud | DBH divided by tree height |
| `qsm.dbh_volume_ratio` | ITSMe + TreeQSM | QSM + Cloud | DBH divided by tree volume (m⁻²) |
| `qsm.crown_start_height` | ITSMe + TreeQSM | QSM + Cloud | Height of the first stem branch in the crown divided by tree height |
| `qsm.crown_height` | ITSMe + TreeQSM | QSM + Cloud | Vertical distance between the highest and lowest crown cylinders divided by tree height |
| `qsm.crown_diameterheight_ratio` | ITSMe + TreeQSM | QSM + Cloud | Crown diameter divided by crown height |
| `qsm.dbh_minradius_ratio` | ITSMe + TreeQSM | QSM + Cloud | DBH divided by the minimum of the vertical bin radius estimates |
| `dap` | AdTree + lidUrb | QSM | DBH (cm) |
| `total_volume` | AdTree + lidUrb | QSM | Total wood volume, stem + branches (m³) |
| `length` | AdTree + lidUrb | QSM | Total length of the cylinders (m) |
| `h_1_d` | AdTree + lidUrb | QSM | Stem diameter at 1% of the model height (cm) |
| `h_2_d` | AdTree + lidUrb | QSM | Stem diameter at 2% of the model height (cm) |
| `h_3_d` | AdTree + lidUrb | QSM | Stem diameter at 3% of the model height (cm) |
| `h_4_d` | AdTree + lidUrb | QSM | Stem diameter at 4% of the model height (cm) |
| `h_5_d` | AdTree + lidUrb | QSM | Stem diameter at 5% of the model height (cm) |
| `h_10_d` | AdTree + lidUrb | QSM | Stem diameter at 10% of the model height (cm) |
| `h_15_d` | AdTree + lidUrb | QSM | Stem diameter at 15% of the model height (cm) |
| `h_25_d` | AdTree + lidUrb | QSM | Stem diameter at 25% of the model height (cm) |
| `h_35_d` | AdTree + lidUrb | QSM | Stem diameter at 35% of the model height (cm) |
| `h_45_d` | AdTree + lidUrb | QSM | Stem diameter at 45% of the model height (cm) |
| `h_50_d` | AdTree + lidUrb | QSM | Stem diameter at 50% of the model height (cm) |
| `h_55_d` | AdTree + lidUrb | QSM | Stem diameter at 55% of the model height (cm) |
| `h_65_d` | AdTree + lidUrb | QSM | Stem diameter at 65% of the model height (cm) |
| `h_75_d` | AdTree + lidUrb | QSM | Stem diameter at 75% of the model height (cm) |
| `h_85_d` | AdTree + lidUrb | QSM | Stem diameter at 85% of the model height (cm) |
| `h_95_d` | AdTree + lidUrb | QSM | Stem diameter at 95% of the model height (cm) |
| `Branching_order_<k>_length` | AdTree + lidUrb | QSM | Total length of the branches of order k (m) |
| `Branching_order_<k>_volume` | AdTree + lidUrb | QSM | Total volume of the branches of order k (m³) |
| `Diameter_class_<a>-<b>_length` | AdTree + lidUrb | QSM | Total length of the cylinders with diameter from a to b m (m) |
| `Diameter_class_<a>-<b>_volume` | AdTree + lidUrb | QSM | Total volume of the cylinders with diameter from a to b m (m³) |
| `Axes_<k>_length` | AdTree + lidUrb | QSM | Length of axis k, for the first 10 axes (m) |
| `Axes_<k>_volume` | AdTree + lidUrb | QSM | Volume of axis k, for the first 10 axes (m³) |
| `hc` | Own | Cloud | Crown length: vertical extent of the crown points (m) |
| `Perimeter` | Own | Cloud | Perimeter of the convex hull of the crown (m) |
| `dap_maior_c` | Own | Cloud | Largest crown diameter (m) |
| `dap_perp_c` | Own | Cloud | Crown diameter perpendicular to the largest diameter (m) |
| `LAI_1` | lidUrb | Cloud | Leaf area index |
| `TLA_1` | lidUrb | Cloud | Total leaf area (m²) |
| `c_area_1` | lidUrb | Cloud | Surface area of the crown alpha-shape mesh (m²) |
| `c_volume_1` | lidUrb | Cloud | Volume of the crown alpha-shape mesh (m³) |
| `LAD_10_1` | lidUrb | Cloud | Mean leaf area density in the 0–10% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_20_1` | lidUrb | Cloud | Mean leaf area density in the 10–20% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_30_1` | lidUrb | Cloud | Mean leaf area density in the 20–30% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_40_1` | lidUrb | Cloud | Mean leaf area density in the 30–40% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_50_1` | lidUrb | Cloud | Mean leaf area density in the 40–50% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_60_1` | lidUrb | Cloud | Mean leaf area density in the 50–60% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_70_1` | lidUrb | Cloud | Mean leaf area density in the 60–70% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_80_1` | lidUrb | Cloud | Mean leaf area density in the 70–80% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_90_1` | lidUrb | Cloud | Mean leaf area density in the 80–90% layer of the crown length, from the crown base (m² m⁻³) |
| `LAD_100_1` | lidUrb | Cloud | Mean leaf area density in the 90–100% layer of the crown length, from the crown base (m² m⁻³) |
| `ETOP_3` | rLiDAR | Cloud | Easting of the tree top (m) |
| `NTOP_3` | rLiDAR | Cloud | Northing of the tree top (m) |
| `EMIN_3` | rLiDAR | Cloud | Minimum easting (m) |
| `NMIN_3` | rLiDAR | Cloud | Minimum northing (m) |
| `EMAX_3` | rLiDAR | Cloud | Maximum easting (m) |
| `NMAX_3` | rLiDAR | Cloud | Maximum northing (m) |
| `EWIDTH_3` | rLiDAR | Cloud | Crown width in the east-west direction (m) |
| `NWIDTH_3` | rLiDAR | Cloud | Crown width in the north-south direction (m) |
| `HMIN_3` | rLiDAR | Cloud | Minimum height (m) |
| `HMEDIAN_3` | rLiDAR | Cloud | Median height (m) |
| `HMODE_3` | rLiDAR | Cloud | Mode of height (m) |
| `HVAR_3` | rLiDAR | Cloud | Variance of height (m²) |
| `HCV_3` | rLiDAR | Cloud | Coefficient of variation of height (%) |
| `H99TH_3` | rLiDAR | Cloud | 99th percentile of height (m) |
| `ICV_3` | rLiDAR | Cloud | Coefficient of variation of intensity (%) |
| `ISKE_3` | rLiDAR | Cloud | Skewness of intensity |
| `I05TH_3` | rLiDAR | Cloud | 5th percentile of intensity |
| `I10TH_3` | rLiDAR | Cloud | 10th percentile of intensity |
| `I15TH_3` | rLiDAR | Cloud | 15th percentile of intensity |
| `I20TH_3` | rLiDAR | Cloud | 20th percentile of intensity |
| `I25TH_3` | rLiDAR | Cloud | 25th percentile of intensity |
| `I30TH_3` | rLiDAR | Cloud | 30th percentile of intensity |
| `I35TH_3` | rLiDAR | Cloud | 35th percentile of intensity |
| `I40TH_3` | rLiDAR | Cloud | 40th percentile of intensity |
| `I45TH_3` | rLiDAR | Cloud | 45th percentile of intensity |
| `I50TH_3` | rLiDAR | Cloud | 50th percentile of intensity |
| `I55TH_3` | rLiDAR | Cloud | 55th percentile of intensity |
| `I60TH_3` | rLiDAR | Cloud | 60th percentile of intensity |
| `I65TH_3` | rLiDAR | Cloud | 65th percentile of intensity |
| `I70TH_3` | rLiDAR | Cloud | 70th percentile of intensity |
| `I75TH_3` | rLiDAR | Cloud | 75th percentile of intensity |
| `I80TH_3` | rLiDAR | Cloud | 80th percentile of intensity |
| `I90TH_3` | rLiDAR | Cloud | 90th percentile of intensity |
| `I95TH_3` | rLiDAR | Cloud | 95th percentile of intensity |
| `I99TH_3` | rLiDAR | Cloud | 99th percentile of intensity |
| `npoints_4` | lidR | Cloud | Number of points |
| `convhull_area_4` | lidR | Cloud | Area of the convex hull of the tree (m², `.stdtreemetrics`) |
| `zmax_4` | lidR | Cloud | Maximum height (m) |
| `zmean_4` | lidR | Cloud | Mean height (m) |
| `zsd_4` | lidR | Cloud | Standard deviation of height (m) |
| `zskew_4` | lidR | Cloud | Skewness of height |
| `zkurt_4` | lidR | Cloud | Kurtosis of height |
| `zentropy_4` | lidR | Cloud | Entropy of the height distribution |
| `pzabovezmean_4` | lidR | Cloud | Percentage of returns above the mean height |
| `pzabove2_4` | lidR | Cloud | Percentage of returns above 2 m |
| `zq5_4` | lidR | Cloud | 5th percentile of height (m) |
| `zq10_4` | lidR | Cloud | 10th percentile of height (m) |
| `zq15_4` | lidR | Cloud | 15th percentile of height (m) |
| `zq20_4` | lidR | Cloud | 20th percentile of height (m) |
| `zq25_4` | lidR | Cloud | 25th percentile of height (m) |
| `zq30_4` | lidR | Cloud | 30th percentile of height (m) |
| `zq35_4` | lidR | Cloud | 35th percentile of height (m) |
| `zq40_4` | lidR | Cloud | 40th percentile of height (m) |
| `zq45_4` | lidR | Cloud | 45th percentile of height (m) |
| `zq50_4` | lidR | Cloud | 50th percentile of height (m) |
| `zq55_4` | lidR | Cloud | 55th percentile of height (m) |
| `zq60_4` | lidR | Cloud | 60th percentile of height (m) |
| `zq65_4` | lidR | Cloud | 65th percentile of height (m) |
| `zq70_4` | lidR | Cloud | 70th percentile of height (m) |
| `zq75_4` | lidR | Cloud | 75th percentile of height (m) |
| `zq80_4` | lidR | Cloud | 80th percentile of height (m) |
| `zq85_4` | lidR | Cloud | 85th percentile of height (m) |
| `zq90_4` | lidR | Cloud | 90th percentile of height (m) |
| `zq95_4` | lidR | Cloud | 95th percentile of height (m) |
| `zpcum1_4` | lidR | Cloud | Cumulative percentage of returns below 10% of the maximum height |
| `zpcum2_4` | lidR | Cloud | Cumulative percentage of returns below 20% of the maximum height |
| `zpcum3_4` | lidR | Cloud | Cumulative percentage of returns below 30% of the maximum height |
| `zpcum4_4` | lidR | Cloud | Cumulative percentage of returns below 40% of the maximum height |
| `zpcum5_4` | lidR | Cloud | Cumulative percentage of returns below 50% of the maximum height |
| `zpcum6_4` | lidR | Cloud | Cumulative percentage of returns below 60% of the maximum height |
| `zpcum7_4` | lidR | Cloud | Cumulative percentage of returns below 70% of the maximum height |
| `zpcum8_4` | lidR | Cloud | Cumulative percentage of returns below 80% of the maximum height |
| `zpcum9_4` | lidR | Cloud | Cumulative percentage of returns below 90% of the maximum height |
| `itot_4` | lidR | Cloud | Sum of intensities |
| `imax_4` | lidR | Cloud | Maximum intensity |
| `imean_4` | lidR | Cloud | Mean intensity |
| `isd_4` | lidR | Cloud | Standard deviation of intensity |
| `iskew_4` | lidR | Cloud | Skewness of intensity |
| `ikurt_4` | lidR | Cloud | Kurtosis of intensity |
| `ipground_4` | lidR | Cloud | Percentage of the total intensity returned by ground points |
| `ipcumzq10_4` | lidR | Cloud | Percentage of the total intensity returned below the 10th height percentile |
| `ipcumzq30_4` | lidR | Cloud | Percentage of the total intensity returned below the 30th height percentile |
| `ipcumzq50_4` | lidR | Cloud | Percentage of the total intensity returned below the 50th height percentile |
| `ipcumzq70_4` | lidR | Cloud | Percentage of the total intensity returned below the 70th height percentile |
| `ipcumzq90_4` | lidR | Cloud | Percentage of the total intensity returned below the 90th height percentile |
| `p1th_4` | lidR | Cloud | Percentage of returns that are first returns |
| `p2th_4` | lidR | Cloud | Percentage of returns that are second returns |
| `p3th_4` | lidR | Cloud | Percentage of returns that are third returns |
| `p4th_4` | lidR | Cloud | Percentage of returns that are fourth returns |
| `p5th_4` | lidR | Cloud | Percentage of returns that are fifth returns |
| `pground_4` | lidR | Cloud | Percentage of returns classified as ground |
| `area_4` | lidR | Cloud | Area of the convex hull of the points (m², `.stdmetrics`) |
| `l_1_4` | lidR | Cloud | L-moment λ1 of height (L-location, m) |
| `l_2_4` | lidR | Cloud | L-moment λ2 of height (L-scale, m) |
| `t_3_4` | lidR | Cloud | L-skewness τ3 of height |
| `t_4_4` | lidR | Cloud | L-kurtosis τ4 of height |
| `d_10` | Own | Cloud | Branch points below 10% of tree height divided by all tree points |
| `d_20` | Own | Cloud | Branch points below 20% of tree height divided by all tree points |
| `d_30` | Own | Cloud | Branch points below 30% of tree height divided by all tree points |
| `d_40` | Own | Cloud | Branch points below 40% of tree height divided by all tree points |
| `d_50` | Own | Cloud | Branch points below 50% of tree height divided by all tree points |
| `d_60` | Own | Cloud | Branch points below 60% of tree height divided by all tree points |
| `d_70` | Own | Cloud | Branch points below 70% of tree height divided by all tree points |
| `d_80` | Own | Cloud | Branch points below 80% of tree height divided by all tree points |
| `d_90` | Own | Cloud | Branch points below 90% of tree height divided by all tree points |
| `d_100` | Own | Cloud | Branch points below 100% of tree height divided by all tree points |
| `average_angle` | Own | Cloud | 40% trimmed mean of the stem deflection angles (degrees) |
| `sd_angles` | Own | Cloud | Standard deviation of the stem deflection angles (degrees) |
| `classification` | Own | Cloud | Stem straightness class (`straight`, `nearly straight`, `slightly crooked`, `crooked`, `irregularly crooked`, `very crooked`, `very irregularly crooked`, `leaning`, `sinuous`, `highly irregular`, `undefined`) |
| `angle_1` | Own | Cloud | Deflection angle of the stem axis at the centroid of slice 2, between the segments joining the centroids of slices 1–2 and 2–3 (degrees) |
| `angle_2` | Own | Cloud | Deflection angle of the stem axis at the centroid of slice 3, between the segments joining the centroids of slices 2–3 and 3–4 (degrees) |
| `angle_3` | Own | Cloud | Deflection angle of the stem axis at the centroid of slice 4, between the segments joining the centroids of slices 3–4 and 4–5 (degrees) |
| `angle_4` | Own | Cloud | Deflection angle of the stem axis at the centroid of slice 5, between the segments joining the centroids of slices 4–5 and 5–6 (degrees) |
| `angle_5` | Own | Cloud | Deflection angle of the stem axis at the centroid of slice 6, between the segments joining the centroids of slices 5–6 and 6–7 (degrees) |
| `angle_6` | Own | Cloud | Deflection angle of the stem axis at the centroid of slice 7, between the segments joining the centroids of slices 6–7 and 7–8 (degrees) |
| `angle_7` | Own | Cloud | Deflection angle of the stem axis at the centroid of slice 8, between the segments joining the centroids of slices 7–8 and 8–9 (degrees) |
| `angle_8` | Own | Cloud | Deflection angle of the stem axis at the centroid of slice 9, between the segments joining the centroids of slices 8–9 and 9–10 (degrees) |
| `angle_9` | Own | Cloud | Deflection angle of the stem axis at the centroid of slice 10, between the segments joining the centroids of slices 9–10 and 10–11 (degrees) |

Definitions of the `qsm.` metrics follow Åkerblom et al. (2017) and Terryn et al. (2020).

## References

Åkerblom, M., Raumonen, P., Mäkipää, R., & Kaasalainen, M. (2017). Automatic tree species recognition with quantitative structure models. *Remote Sensing of Environment, 191*, 1–12. https://doi.org/10.1016/j.rse.2016.12.002

Terryn, L., Calders, K., Disney, M., Origo, N., Malhi, Y., Newnham, G., Raumonen, P., Åkerblom, M., & Verbeeck, H. (2020). Tree species classification using structural features derived from terrestrial laser scanning. *ISPRS Journal of Photogrammetry and Remote Sensing, 168*, 170–181. https://doi.org/10.1016/j.isprsjprs.2020.08.009
