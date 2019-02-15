# Build ParMmg

To build ParMmg, see the project [Readme](https://gitlab.inria.fr/ParMmg/ParMmg/raw/master/README.md)

# Available options
For now, ParMmg allows to perform parallel mesh adaptation inside the volume mesh (no surface modifications) starting from a centralized mesh. 

## Get help
To see the available parameters of ParMmg, use the `parmmg_O3 -h` command.

## See the default parameters values
To print the default parameters, type `parmmg_O3 -val`.

## Verbosity level
Users can tune verbosity levels between -1 (totally mute library) and 5 (high verbosity level) using the `-v [*n*]` argument (*n* being the wanted level of verbosity).

## Number of iterations of mesh adaptation
For now, as ParMmg is very slow (optimization is in progress), the default number of iterations is set to 3. User can tune this number using the `-niter [n]` argument.

## Number of elements per mesh [advanced use]
ParMmg may remesh sequentially multiple meshes per processor. The size of the mesh (thus, the number of meshes per proc) can be tune using the `-mesh-size [n]` option.

For now it is strongly advised to not modified the default behaviour

## Ratio between the number of meshes on 1 proc 

# Non available options
 * surface modifications;
 * distributed input mesh;
 * solution interpolation;

Beside, ParMmg is still very slow. Profiling and improvement will begin and is the priority of the next months.

## Work in progress
 * Profiling and performance improvement [very high proprity]
 * API for distributed input in library mode [very high priority]

## Postponed