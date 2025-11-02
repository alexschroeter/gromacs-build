sbatch << 'EOF'
#!/bin/bash -x
#SBATCH --job-name=GADM1
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=8
#SBATCH --cpus-per-task=8
#SBATCH --time=00:20:00
#SBATCH --partition=gpu

export OMPI_MCA_coll_hcoll_enable=0

module use --append /home/compeng/schroeter/software/automatic_gromacs_build/gromacs-2025.3-sycl/modulefiles/
module load gromacs/2025.3-gpu

wget https://www.mpinat.mpg.de/benchPEP-h -O benchPEP-h.zip
unzip benchPEP-h.zip

mpirun -n $SLURM_NTASKS gmx_mpi mdrun -npme 1 -ntomp $SLURM_CPUS_PER_TASK -nb gpu -pme gpu -bonded gpu -update gpu -deffnm benchPEP-h -v -maxh 0.25 -noappend -nsteps -1 -pin on
EOF

