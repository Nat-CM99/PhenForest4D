# Installing 3DFin (Python package)

The MLS pipeline calls 3DFin from the command line (`3DFin cli`) through its Python package. The standalone program (3DFin.exe) is not needed.

1. Create a Python environment (3.9 to 3.11) for 3DFin, with conda or venv:
   ```
   conda create -n 3DFin python=3.10
   conda activate 3DFin
   ```
   or
   ```
   python -m venv C:\envs\3DFin
   C:\envs\3DFin\Scripts\activate
   ```
2. Install 3DFin (version 0.5.0, the closest to the one used in the article):
   ```
   pip install 3DFin==0.5.0
   ```
3. Test:
   ```
   3DFin cli --help
   ```
4. In `02_MLS_pipeline.Rmd`, set `fin_cmd` to the executable of the environment, e.g. `fin_cmd <- "C:/envs/3DFin/Scripts/3DFin.exe"` (conda: `C:/Users/<user>/miniconda3/envs/3DFin/Scripts/3DFin.exe`).

The parameters used are in `3DFin/3DFinconfig.ini`. Documentation: https://github.com/3DFin/3DFin
