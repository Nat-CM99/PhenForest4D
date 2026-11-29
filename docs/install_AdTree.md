# Installing AdTree

1. Download the AdTree release for your operating system: https://github.com/tudelft3d/adtree/releases (v1.1.2 has Windows and macOS builds; Linux builds are in v1.1.0).
2. Extract it and move the contents of the extracted folder (e.g. `AdTree-v1.1.2_for_Windows/`) into `AdTree/bin/` at the repository root, so that the executable is `AdTree/bin/AdTree.exe` (macOS/Linux: `AdTree/bin/AdTree`). Alternatively, set `adtree` in `02_MLS_pipeline.Rmd` to the path of the executable.
3. Windows: if AdTree does not start, install `vc_redist.x64.exe`, included in the release.
