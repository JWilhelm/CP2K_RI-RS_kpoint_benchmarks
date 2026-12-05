#!/bin/bash
#SBATCH --ntasks-per-node=16
#SBATCH --cpus-per-task=8
#SBATCH --exclusive
# RI-RS GW/RPA benchmarks, 16 MPI ranks x 8 OpenMP threads per node; nodes, partition, account set at sbatch time
# D: folder with the CP2K source (src_master) and installation (src_master_install); adapt to your machine
module --force purge; module load DefaultModules toolchain/foss/2025b
GMP=/opt/software/pc2/EB-SW/software/GMP/6.3.0-GCCcore-14.3.0/lib; export LD_LIBRARY_PATH=$GMP:$LD_LIBRARY_PATH
D=/path/to/cp2k_build
source $D/src_master_install/cp2k_env >/dev/null 2>&1
export CP2K_DATA_DIR=$D/src_master/data
export OMP_NUM_THREADS=8 OMP_PROC_BIND=close OMP_PLACES=cores OMP_STACKSIZE=256M OPENBLAS_NUM_THREADS=1
srun --ntasks=$SLURM_NTASKS --cpus-per-task=8 --cpu-bind=cores --distribution=block:block $D/src_master_install/bin/cp2k.psmp -i input.inp -o output.out
