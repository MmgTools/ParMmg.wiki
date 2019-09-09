# With intel (VTune / ampxe)

## Compilation on plafrim

```shell
module load mpi/openmpi/gcc/3.1.2-psm
module load compiler/gcc/9.1.0
module load compiler/intel/64/2019_update4
```
Build parMmg with `-g` flag but possibly in release mode.

## Source the needed environment variables
### If not done
```Shell
cp /cm/shared/apps/intel/composer_xe/2019_update4/vtune_amplifier/amplxe-vars.sh $HOME
cp /cm/shared/apps/intel/composer_xe/2019_update4/compilers_and_libraries_2019/linux/bin/compilervars.sh $HOME
```

### Load variables
```
source amplxe-vars.sh
source compilervars.sh
```

Run vtune :
```
mpirun amplxe-cl -collect hpc-performance -trace-mpi -r ./vtune_results -- ./bin/parmmg_O3 ...
```

## Results vizualization
```
amplxe-gui vtune_results.miriel019/vtune_results.miriel019.amplxe
```
