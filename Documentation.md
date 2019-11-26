# Build ParMmg

To build ParMmg, see the project [Readme](https://gitlab.inria.fr/ParMmg/ParMmg/raw/master/README.md)

# Available options
For now, ParMmg allows to perform parallel mesh adaptation inside the volume mesh (no surface modifications) starting from a centralized mesh. 

## Get help
To see the available parameters of ParMmg, use the `parmmg_O3 -h` command.

## See the default parameters values
To print the default parameters, type `parmmg_O3 -val`.

## Verbosity level
Users can tune verbosity levels between -1 (totally mute library) and 5 (high verbosity level) using the `-v [n]` argument (*n* being the wanted level of verbosity).

## Memory
Users can tune the amount of memory used by each process (in MB) using the `-m [n]` argument. By default, 50% of the available memory is used.

## Number of iterations of mesh adaptation
For now, as ParMmg is very slow (optimization is in progress), the default number of iterations is set to 3. User can tune this number using the `-niter [n]` argument.

## Number of elements per mesh **[advanced use]**
ParMmg may remesh sequentially multiple meshes per processor. The size of the mesh (thus, the number of meshes per proc) can be tune using the `-mesh-size [n]` option.

## Number of layers for interface displacement during mesh repartitioning **[advanced use]**
After remeshing, the mesh is repartitioned in parallel by moving the old parallel node interfaces. The distance traveled on mesh edges can be tuned using the `-nlayers [n]` option.

## Allowed imbalance between current and desired group size **[advanced use]**
If the new groups become too big after interface displacement, Metis can be called to split them. The `-groups-ratio [val]` option sets the allowed ratio between the current and desired group size.

## Ratio between the number of meshes on 1 proc and the number of metis super-nodes **[advanced use]**)
During the loadbalancing step, each mesh is subdivied into 100 sub-meshes. This sub-meshes are used as super-nodes for metis (1 sub-mesh = 1 metis node). The ratio between the number of meshes and the number of super-nodes can be tuned using the `-metis-ratio [n]` option.

For now it is strongly advised to not modified the default behaviour.

## Others
The other available options are related to the mesh adaptation and inspired from the Mmg option. Documentation is available [here](https://www.mmgtools.org/mmg-remesher-try-mmg/mmg-remesher-options)(be careful, only a part of the Mmg option is usable).

# Non available options
 * surface modifications;
 * distributed input mesh;
 * solution interpolation;
 * ParMetis group redistribution;
 * metis int64 compilation;
 * contiguous metis partitions;
 * Scotch renumbering;

Beside, ParMmg is still very slow. Profiling and improvement will begin and is the priority of the next months.

## Work in progress
 * [ ]  Profiling and performance improvement [very high proprity];
 * [ ]  API for distributed input in library mode [very high priority];
 * [ ]  Contiguous metis partitions [very high priority];
 * [ ]  Map of processors interaction to enhance the loadbalancing [medium priority];
 * [ ]  Scotch renumbering [medium priority];
 * [ ]  metis int64 compilation [slow priority]
 * [ ]  Parallel output/input for the application [very slow priority];

## Postponed
The list give the order of priority of the postponed developments (first listed, first developped):
 * [ ]  Solution interpolation;
 * [ ]  Surface modifications;
 * [ ]  Level-set discretization;
 * [ ]  ParMetis group redistribution;
