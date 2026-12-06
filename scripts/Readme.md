# Scripts to run MD simulations on DAO

## Overview

This folder includes all the scripts for the simulation of trehalose free and trehalose containing water+DAO boxes. 


* `set_scratchdir.sh.example`: when you work in different computers, you need to control the name of the scratch directory where results of MD calculations are stored (`$SCRATCHDIR`), the location of the input files (`$INPUTDIR`) and the folder where the results are collected for analysis (`$BACKUPFOLDER`)

## Running AMBER

### Running AMBER in the queue

Once you have build the topology of a given system, let us say `../inputs/TRE5.rst7` and `../inputs/TRE5.parm7`, submitting a minimization + heating + md using the corresponding inputs in `../inputs/{min.in,heat.in,md.in}` reduces to run

```
bash submit.sh TRE5
```

### Running AMBER in local

Simply extract the fragment of the script you are interested in from the file `submit.sh` and run individual calculations in local.

## Calculations in this project

1. DAO with TPQ, without NAG: rectangular box with OPC water model (`dao_noNAG`)
2. The same system with 5, 25, 100, 250 and 500 trehalose molecules (`dao_noNAG_TRE5`, ..., `dao_noNAG_TRE500`)

The script `all.sh` runs `analyze.sh` for all these calculations.

Other scripts:

* `analyze.sh`: generates and submits `../analysis/analysis<calculation>.sh`, which runs `../analysis/RMS.py` in the conda environment `$CONDA_ENV` (default `dao-md`, see `../environment.yml`); set `$CONDA_BASE` if conda is not installed in `~/miniconda3`
* `generate_PDB.sh`: generates a PDB file from a restart file in `$SCRATCHDIR`

