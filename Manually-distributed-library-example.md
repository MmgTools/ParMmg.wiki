## Description

In this example we want to setup and run the ParMmg library on a mesh of the unit cube shown below.

<p align="center">
  <img src="/Users/lcirrott/Programming/ParMMG_GitLab/ParMmg.wiki/cube.png" width="550">
</p>

The figure above shows the global mesh of the unit cube and the list of boundary triangles, with a label and the list of nodes for each triangle. This mesh is not stored on any of the parallel processes, but it is visualized here as a reference model.

For a easier graphical interpretation of the library setup, a partitioning of this mesh is manually defined for the case of two and four processes.

![Cube partitioned 2](/Users/lcirrott/Programming/ParMMG_GitLab/ParMmg.wiki/cube_part2.png)

The figure above shows the mesh partitioning on two processes. Local labels are visualized together with their corresponding global labels in the reference model (black, in brackets). Note that on each process two new boundary triangles appear, that were not present in the global mesh. These are parallel interface triangles between processes 0 and 1, and the global labels 21 and 22 are arbitrarily assigned to make them recognizable (the brackets color correspond to the process they are shared with).

![Cube partitioned 4](/Users/lcirrott/Programming/ParMMG_GitLab/ParMmg.wiki/cube_part4.png)

The figure above shows the mesh partitioning on four processes. Many more triangles arise from the parallel interfaces among pairs of processes, and we arbitrarily give them the global labels from 23 to 28 (note that the triangles that we previously labeled as 21 and 22 are no longer present neither as boundary nor as parallel triangles on any process).

## Code

The local mesh on each process is basically set up as an indipendent, self-contained Mmg mesh. ... is recovered through the notion of _communicator_ 

In order to easily visualize the mesh partitions, we consider the fictitious case where the complete lists of nodes and elements is available to each process, which then selects its part in order to set the local mesh through the API.


