# [Home](Home)
This page describes the main steps of the algorithm.

**1. Hypothesis :** there is one part of the mesh per processor.
We suppose that the Parmmg data structures are already filled.
So we have on each processor : 

*  one PMMG_pParMesh containing :
      * ngrp = 1 (only one group)
      * 
*  one group containing :
      * the mesh (pMesh)
      * the solutions and the metric


<img src=/uploads/d0789588cfcc151cc0bc6f2a9ef1bc65/init.png width="200" height="200" />

In this picture, each color corresponds to the mesh on one processor ( 4 colors <-> 4 processors ).


**2. Groups creation**
Now on each processor, we have to split the group into several groups.
The size of the new groups are fixed (for example 10 000 nodes, the aim is to have small meshes to be remeshed by mmg)

<img src=/uploads/d520bdfd678e3ce0654d98615376bce3/initgrp.png width="200" height="200" />

In this picture :
* proc red has 3 groups delimited by blank edges
* proc grey has 2 groups (blue edges)
* proc orange has 3 groups (yellow edges)
* proc yellow has 3 groups (red edges)

*This part is sequential (each processor makes the work for its parts)*

**3. Mmg calls**
Mmg is called on the mesh of each group with the constraint to keep unchanged the element at the interface of several groups.

<img src=/uploads/e8d154aaf5b92ea0f8436e690050ab2a/initgrpremesh.png width="200" height="200" />

In this picture, all the interfaces remain unchanged.

*This part is sequential (each processor makes the work for its parts)*


**4. Load balancing**
In order to be able to remesh the constrained entities, we have to update the groups. That means we want that all the group interfaces become internal entities of the new group.


**5. Mesh evaluation/Stop criterion**
If the mesh is not "perfect" goto 2. else goto 6.

**6. End of the algorithm**
# [Home](Home)