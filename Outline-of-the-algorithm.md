## [Home](https://github.com/MmgTools/ParMmg/wiki)
This page describes the main steps of the ParMmg algorithm.

### 1. Mesh distribution
Centralized meshes are colored and distributed among available processors.

### 2. Mesh subdivision
On each processor, the mesh is subdivided into sub-meshes of size optimal for the sequential remesher.

<img src="https://drive.google.com/uc?export=download&id=1DiEsPYlONjqVY_M42IZpzSyo1czUPVZ3" alt="Initial mesh subdivision into submeshes" width="300"/>

### 3. Remeshing
The sequential remesher is called on each sub-mesh whose interfaces have been freezed.

<img src="https://drive.google.com/uc?export=download&id=1jst5VGULtgql5wULFFaHUCAB3CwZ7avM" alt="Sequential remeshing of each group with freezed interfaces" width="300"/>

### 4. Interface migration
In order to be able to remesh the constrained interfaces, we create new sub-meshes using a front migration algorithm: now, the old freezed interfaces must be inside the sub-meshes.

<img src="https://drive.google.com/uc?export=download&id=1_MmQd3BnZDgQ4_C1iz2o8XpTOaCYAGDO" alt="Interfaces migration"  width="300"/>

### 5. Mesh evaluation/Stop criterion
  If the mesh is not "perfect" goto 3. else goto 6.

### 6. End of the algorithm
## [Home](https://github.com/MmgTools/ParMmg/wiki)