# Output metrics

Description of the tree-level metrics written by the pipelines (Supplementary Material S2 of the article). Column names are those of the output files. Suffixes `_1`, `_3` and `_4` identify the source package (lidUrb, rLiDAR and lidR); ITSMe columns are prefixed with `cloud.` (point cloud) or `qsm.` (TreeQSM model).

## UAS-LiDAR (S2a)

UAS-LiDAR: `02_processing/UAS/metrics/crown_metrics_UAS.csv`.

| Metrics | Origin | Base | Description |
|---|---|---|---|
| `hc` | Own | Cloud | Crown height (m) |
| `Perimeter` | Own | Cloud | Canopy perimeter (m) |
| `dap_maior_c` | Own | Cloud | Largest crown diameter (m) |
| `dap_perp_c` | Own | Cloud | Diameter perpendicular to the largest (m) |
| `LAI_1` | lidUrb | Cloud | Leaf area index |
| `TLA_1` | lidUrb | Cloud | Total leaf area (m²) |
| `LAD_10_1` | lidUrb | Cloud | Leaf area density at 10% of canopy |
| `LAD_20_1` | lidUrb | Cloud | Leaf area density at 20% of canopy |
| `LAD_30_1` | lidUrb | Cloud | Leaf area density at 30% of canopy |
| `LAD_40_1` | lidUrb | Cloud | Leaf area density at 40% of canopy |
| `LAD_50_1` | lidUrb | Cloud | Leaf area density at 50% of canopy |
| `LAD_60_1` | lidUrb | Cloud | Leaf area density at 60% of canopy |
| `LAD_70_1` | lidUrb | Cloud | Leaf area density at 70% of canopy |
| `LAD_80_1` | lidUrb | Cloud | Leaf area density at 80% of canopy |
| `LAD_90_1` | lidUrb | Cloud | Leaf area density at 90% of canopy |
| `LAD_100_1` | lidUrb | Cloud | Leaf area density at 100% of canopy |
| `ETOP_3` | rLiDAR | Cloud | UTM coordinate East of tree top |
| `NTOP_3` | rLiDAR | Cloud | UTM coordinate North of tree top |
| `EMIN_3` | rLiDAR | Cloud | Minimum East UTM coordinate |
| `NMIN_3` | rLiDAR | Cloud | Minimum North UTM coordinate |
| `EMAX_3` | rLiDAR | Cloud | Maximum East UTM coordinate |
| `NMAX_3` | rLiDAR | Cloud | Maximum North UTM coordinate |
| `EWIDTH_3` | rLiDAR | Cloud | East width of tree canopy |
| `NWIDTH_3` | rLiDAR | Cloud | North width of tree canopy |
| `HMIN_3` | rLiDAR | Cloud | Minimum height (m) |
| `HMEDIAN_3` | rLiDAR | Cloud | Median height (m) |
| `HMODE_3` | rLiDAR | Cloud | Height mode (m) |
| `HVAR_3` | rLiDAR | Cloud | Height variance (m²) |
| `HCV_3` | rLiDAR | Cloud | Coefficient of variation of height (%) |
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
| `npoints_4` | lidR | Cloud | Total number of points |
| `convhull_area_4` | lidR | Cloud | Canopy area (m²) |
| `zmax_4` | lidR | Cloud | Maximum height (m) |
| `zmean_4` | lidR | Cloud | Average height (m) |
| `zsd_4` | lidR | Cloud | Standard deviation of height (m) |
| `zskew_4` | lidR | Cloud | Skewness of heights |
| `zkurt_4` | lidR | Cloud | Kurtosis of heights |
| `zentropy_4` | lidR | Cloud | Height entropy |
| `pzabovezmean_4` | lidR | Cloud | Percentage of returns above mean height |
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
| `zpcum1_4` | lidR | Cloud | Cumulative percentage of returns up to 10% of maximum height |
| `zpcum2_4` | lidR | Cloud | Cumulative percentage of returns up to 20% of maximum height |
| `zpcum3_4` | lidR | Cloud | Cumulative percentage of returns up to 30% of maximum height |
| `zpcum4_4` | lidR | Cloud | Cumulative percentage of returns up to 40% of maximum height |
| `zpcum5_4` | lidR | Cloud | Cumulative percentage of returns up to 50% of maximum height |
| `zpcum6_4` | lidR | Cloud | Cumulative percentage of returns up to 60% of maximum height |
| `zpcum7_4` | lidR | Cloud | Cumulative percentage of returns up to 70% of maximum height |
| `zpcum8_4` | lidR | Cloud | Cumulative percentage of returns up to 80% of maximum height |
| `zpcum9_4` | lidR | Cloud | Cumulative percentage of returns up to 90% of maximum height |
| `area_4` | lidR | Cloud | Canopy area (m²) |
| `l_1_4` | lidR | Cloud | L-moment λ1 (L-location) |
| `l_2_4` | lidR | Cloud | L-moment λ2 (L-scale) |
| `t_3_4` | lidR | Cloud | L-skewness τ3 |
| `t_4_4` | lidR | Cloud | L-kurtosis τ4 |
| `itot_4` | lidR | Cloud | Total intensity |
| `imax_4` | lidR | Cloud | Maximum intensity |
| `imean_4` | lidR | Cloud | Average intensity |
| `isd_4` | lidR | Cloud | Standard deviation of intensity |
| `skew_4` | lidR | Cloud | Skewness of intensity |
| `ikurt_4` | lidR | Cloud | Intensity kurtosis |
| `ipcumzq10_4` | lidR | Cloud | Percentage of intensities up to the 10th percentile of height |
| `ipcumzq30_4` | lidR | Cloud | Percentage of intensities up to the 30th percentile of height |
| `ipcumzq50_4` | lidR | Cloud | Percentage of intensities up to the 50th percentile of height |
| `ipcumzq70_4` | lidR | Cloud | Percentage of intensities up to the 70th percentile of height |
| `ipcumzq90_4` | lidR | Cloud | Percentage of intensities up to the 90th percentile of height |
| `p1th_4` | lidR | Cloud | Percentage of returns in the upper third of the height |
| `p2th_4` | lidR | Cloud | Percentage of returns in the middle third of the height |
| `p3th_4` | lidR | Cloud | Percentage of returns in the lower third of the height |

## MLS and MLS+UAS-LiDAR (S2b)

MLS and MLS+UAS-LiDAR: `03_databases/MLS/metrics_MLS.csv`, which joins `TreeQSM.csv`, `ITSMe+TreeQSM.csv`, `AdTree.csv`, `crown_metrics.csv` and `stem_branch_metrics.csv`.

| Metrics | Origin | Base | Description |
|---|---|---|---|
| `dap` | AdTree + lidUrb | QSM | Diameter at breast height (m) |
| `total_volume` | AdTree + lidUrb | QSM | Total volume (trunk + branches) (m³) |
| `length` | AdTree + lidUrb | QSM | Length (m) |
| `h_1_d` | AdTree + lidUrb | QSM | Diameter at 1% of total height |
| `h_2_d` | AdTree + lidUrb | QSM | Diameter at 2% of total height |
| `h_3_d` | AdTree + lidUrb | QSM | Diameter at 3% of total height |
| `h_4_d` | AdTree + lidUrb | QSM | Diameter at 4% of total height |
| `h_5_d` | AdTree + lidUrb | QSM | Diameter at 5% of total height |
| `h_10_d` | AdTree + lidUrb | QSM | Diameter at 10% of total height |
| `h_15_d` | AdTree + lidUrb | QSM | Diameter at 15% of total height |
| `h_25_d` | AdTree + lidUrb | QSM | Diameter at 25% of total height |
| `h_35_d` | AdTree + lidUrb | QSM | Diameter at 35% of total height |
| `h_45_d` | AdTree + lidUrb | QSM | Diameter at 45% of total height |
| `h_50_d` | AdTree + lidUrb | QSM | Diameter at 50% of total height |
| `h_55_d` | AdTree + lidUrb | QSM | Diameter at 55% of total height |
| `h_65_d` | AdTree + lidUrb | QSM | Diameter at 65% of total height |
| `h_75_d` | AdTree + lidUrb | QSM | Diameter at 75% of total height |
| `h_85_d` | AdTree + lidUrb | QSM | Diameter at 85% of total height |
| `h_95_d` | AdTree + lidUrb | QSM | Diameter at 95% of total height |
| `Diameter_class_X-X_length` | AdTree + lidUrb | QSM | Diameter class X to X - Length (m) |
| `Diameter_class_X-X_volume` | AdTree + lidUrb | QSM | Diameter class X to X - Volume (m³) |
| `Branching_order_X_length` | AdTree + lidUrb | QSM | Branching order X - Length (m) |
| `Branching_order_X_volume` | AdTree + lidUrb | QSM | Branching order X - Volume (m³) |
| `Axes_X_length` | AdTree + lidUrb | QSM | X-axis length (m) |
| `Axes_X_volume` | AdTree + lidUrb | QSM | X-axis volume (m³) |
| `cloud.dbh` | ITSMe | Cloud | Diameter at breast height (circular) (m) |
| `cloud.fdbh` | ITSMe | Cloud | Diameter at breast height (polygon fit) (m) |
| `cloud.ht` | ITSMe | Cloud | Total height (m) |
| `cloud.crown_area` | ITSMe | Cloud | Projected crown area (m²) |
| `cloud.crown_volume` | ITSMe | Cloud | Canopy volume (m³) |
| `qsm.stem_branch_angle` | ITSMe + TreeQSM | QSM | Angle of stem branch (degrees) |
| `qsm.stem_branch_cluster_size` | ITSMe + TreeQSM | QSM | Stem branch cluster size |
| `qsm.volume_below_55` | ITSMe + TreeQSM | QSM | Volume below 55% |
| `qsm.cylinder_length_volume_ratio` | ITSMe + TreeQSM | QSM | Ratio between volume and cylinder length (m²) |
| `qsm.shedding_ratio` | ITSMe + TreeQSM | QSM | Shedding ratio |
| `qsm.branch_angle_ratio` | ITSMe + TreeQSM | QSM | Branch angle ratio |
| `qsm.relative_volume_ratio` | ITSMe + TreeQSM | QSM | Relative volume index |
| `qsm.crown_evenness` | ITSMe + TreeQSM | QSM | Crown evenness |
| `qsm.stem_branch_radius` | ITSMe + TreeQSM | QSM + Cloud | Radius of the stem branch (m) |
| `qsm.stem_branch_length` | ITSMe + TreeQSM | QSM + Cloud | Stem branch length (m) |
| `qsm.stem_branch_distance` | ITSMe + TreeQSM | QSM + Cloud | Distance of stem branch (m) |
| `qsm.dbh_height_ratio` | ITSMe + TreeQSM | QSM + Cloud | DBH/height ratio |
| `qsm.dbh_volume_ratio` | ITSMe + TreeQSM | QSM + Cloud | Tree volume ratio (m²) |
| `qsm.crown_start_height` | ITSMe + TreeQSM | QSM + Cloud | Initial crown height (m) |
| `qsm.crown_height` | ITSMe + TreeQSM | QSM + Cloud | Crown height (m) |
| `qsm.crown_diameterheight_ratio` | ITSMe + TreeQSM | QSM + Cloud | Ratio between crown diameter and crown height |
| `qsm.dbh_minradius_ratio` | ITSMe + TreeQSM | QSM + Cloud | Ratio between DBH and minimum stem radius |
| `hc` | Own | Cloud | Crown height (m) |
| `Perimeter` | Own | Cloud | Canopy perimeter (m) |
| `dap_maior_c` | Own | Cloud | Largest crown diameter (m) |
| `dap_perp_c` | Own | Cloud | Diameter perpendicular to the largest (m) |
| `LAI_1` | lidUrb | Cloud | Leaf area index |
| `TLA_1` | lidUrb | Cloud | Total leaf area (m²) |
| `LAD_10_1` | lidUrb | Cloud | Leaf area density at 10% of canopy |
| `LAD_20_1` | lidUrb | Cloud | Leaf area density at 20% of the canopy |
| `LAD_30_1` | lidUrb | Cloud | Leaf area density at 30% of canopy |
| `LAD_40_1` | lidUrb | Cloud | Leaf area density at 40% of canopy |
| `LAD_50_1` | lidUrb | Cloud | Leaf area density at 50% of canopy |
| `LAD_60_1` | lidUrb | Cloud | Leaf area density at 60% of canopy |
| `LAD_70_1` | lidUrb | Cloud | Leaf area density at 70% of canopy |
| `LAD_80_1` | lidUrb | Cloud | Leaf area density at 80% of canopy |
| `LAD_90_1` | lidUrb | Cloud | Leaf area density at 90% of canopy |
| `LAD_100_1` | lidUrb | Cloud | Leaf area density at 100% of canopy |
| `ETOP_3` | rLiDAR | Cloud | UTM coordinate East of tree top (m) |
| `NTOP_3` | rLiDAR | Cloud | UTM coordinate North of tree top (m) |
| `EMIN_3` | rLiDAR | Cloud | Minimum East UTM coordinate (m) |
| `NMIN_3` | rLiDAR | Cloud | Minimum UTM North coordinate (m) |
| `EMAX_3` | rLiDAR | Cloud | Maximum UTM East coordinate (m) |
| `NMAX_3` | rLiDAR | Cloud | Maximum North UTM coordinate (m) |
| `EWIDTH_3` | rLiDAR | Cloud | East width of tree canopy (m) |
| `NWIDTH_3` | rLiDAR | Cloud | North width of tree canopy (m) |
| `HMIN_3` | rLiDAR | Cloud | Minimum height (m) |
| `HMEDIAN_3` | rLiDAR | Cloud | Median height (m) |
| `HMODE_3` | rLiDAR | Cloud | Height mode (m) |
| `HVAR_3` | rLiDAR | Cloud | Height variance (m²) |
| `HCV_3` | rLiDAR | Cloud | Coefficient of variation of height (%) |
| `npoints_4` | lidR | Cloud | Total number of points |
| `convhull_area_4` | lidR | Cloud | Canopy area (m²) |
| `zmax_4` | lidR | Cloud | Maximum height (m) |
| `zmean_4` | lidR | Cloud | Average height (m) |
| `zsd_4` | lidR | Cloud | Standard deviation of height (m) |
| `zskew_4` | lidR | Cloud | Height skew |
| `zkurt_4` | lidR | Cloud | Kurtosis of heights |
| `zentropy_4` | lidR | Cloud | Height entropy |
| `pzabovezmean_4` | lidR | Cloud | Percentage of height below average |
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
| `zpcum1_4` | lidR | Cloud | Cumulative percentage of returns up to 10% of maximum height |
| `zpcum2_4` | lidR | Cloud | Cumulative percentage of returns up to 20% of maximum height |
| `zpcum3_4` | lidR | Cloud | Cumulative percentage of returns up to 30% of maximum height |
| `zpcum4_4` | lidR | Cloud | Cumulative percentage of returns up to 40% of maximum height |
| `zpcum5_4` | lidR | Cloud | Cumulative percentage of returns up to 50% of maximum height |
| `zpcum6_4` | lidR | Cloud | Cumulative percentage of returns up to 60% of maximum height |
| `zpcum7_4` | lidR | Cloud | Cumulative percentage of returns up to 70% of maximum height |
| `zpcum8_4` | lidR | Cloud | Cumulative percentage of returns up to 80% of maximum height |
| `zpcum9_4` | lidR | Cloud | Cumulative percentage of returns up to 90% of maximum height |
| `area_4` | lidR | Cloud | Canopy area (m²) |
| `l_1_4` | lidR | Cloud | L-moment λ1 (L-location) |
| `l_2_4` | lidR | Cloud | L-moment λ2 (L-scale) |
| `t_3_4` | lidR | Cloud | L-skewness τ3 |
| `t_4_4` | lidR | Cloud | L-kurtosis τ4 |
| `d_10` | Own | Cloud | Proportion of accumulated branches up to 10% of total height |
| `d_20` | Own | Cloud | Proportion of accumulated branches up to 20% of total height |
| `d_30` | Own | Cloud | Proportion of accumulated branches up to 30% of total height |
| `d_40` | Own | Cloud | Proportion of accumulated branches up to 40% of total height |
| `d_50` | Own | Cloud | Proportion of accumulated branches up to 50% of total height |
| `d_60` | Own | Cloud | Proportion of accumulated branches up to 60% of total height |
| `d_70` | Own | Cloud | Proportion of accumulated branches up to 70% of total height |
| `d_80` | Own | Cloud | Proportion of accumulated branches up to 80% of total height |
| `d_90` | Own | Cloud | Proportion of accumulated branches up to 90% of total height |
| `d_100` | Own | Cloud | Proportion of accumulated branches up to total height |
| `average_angle` | Own | Cloud | Average stem angle in degrees |
| `sd_angles` | Own | Cloud | Standard deviation of stem angles (degrees) |
| `classification` | Own | Cloud | Shaft quality classification |
| `angle_1` | Own | Cloud | Angle between the centroids of sections 1 and 2 of the stem |
| `angle_2` | Own | Cloud | Angle between the centroids of sections 2 and 3 of the stem |
| `angle_3` | Own | Cloud | Angle between the centroids of sections 3 and 4 of the stem |
| `angle_4` | Own | Cloud | Angle between the centroids of sections 4 and 5 of the stem |
| `angle_5` | Own | Cloud | Angle between the centroids of sections 5 and 6 of the stem |
| `angle_6` | Own | Cloud | Angle between the centroids of sections 6 and 7 of the stem |
| `angle_7` | Own | Cloud | Angle between the centroids of sections 7 and 8 of the stem |
| `angle_8` | Own | Cloud | Angle between the centroids of sections 8 and 9 of the stem |
| `angle_9` | Own | Cloud | Angle between the centroids of sections 9 and 10 of the stem |
| `TotalVolume` | TreeQSM | QSM | Total volume (trunk + branches) (L) |
| `TrunkVolume` | TreeQSM | QSM | Trunk volume (L) |
| `BranchVolume` | TreeQSM | QSM | Branch volume (L) |
| `TreeHeight` | TreeQSM | QSM | Total height (m) |
| `TrunkLength` | TreeQSM | QSM | Trunk length (m) |
| `BranchLength` | TreeQSM | QSM | Branch length (m) |
| `TotalLength` | TreeQSM | QSM | Total length (m) |
| `NumberBranches` | TreeQSM | QSM | Number of branches |
| `MaxBranchOrder` | TreeQSM | QSM | Maximum branch order |
| `TrunkArea` | TreeQSM | QSM | Trunk area (m²) |
| `BranchArea` | TreeQSM | QSM | Branch area (m²) |
| `TotalArea` | TreeQSM | QSM | Total area (m²) |
| `DBHqsm` | TreeQSM | QSM | Diameter at breast height QSM (m) |
| `DBHcyl` | TreeQSM | QSM | Diameter at breast height from the fitted cylinder (m) |
| `CrownDiamAve` | TreeQSM | QSM | Average crown diameter (m) |
| `CrownDiamMax` | TreeQSM | QSM | Maximum crown diameter (m) |
| `CrownAreaConv` | TreeQSM | QSM | Crown area (m²) |
| `CrownAreaAlpha` | TreeQSM | QSM | Crown area (m²) |
| `CrownBaseHeight` | TreeQSM | QSM | Crown base height (m) |
| `CrownLength` | TreeQSM | QSM | Crown length (m) |
| `CrownRatio` | TreeQSM | QSM | Crown ratio |
| `CrownVolumeConv` | TreeQSM | QSM | Crown volume (m³) |
| `CrownVolumeAlpha` | TreeQSM | QSM | Crown volume (m³) |
