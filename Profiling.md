# With intel

Add -g flag

module load mpi/openmpi/gcc/3.1.2-psm
module load compiler/gcc/9.1.0
module load compiler/intel/64/2019_update4

Build parMmg 

Run vtune : mpirun amplxe-cl -collect hpc-performance -trace-mpi -r ./vtune_results -- ./bin/parmmg_O3 ...