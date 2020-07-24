In this example we want to setup and run the library on a distributed mesh of the unit cube.
![GitHub Logo](/Users/lcirrott/Programming/ParMMG_GitLab/ParMmg.wiki/cube.png)
![GitHub Logo](/Users/lcirrott/Programming/ParMMG_GitLab/ParMmg.wiki/cube_part2.png)
![GitHub Logo](/Users/lcirrott/Programming/ParMMG_GitLab/ParMmg.wiki/cube_part4.png)

The local mesh on each process is basically set up as an indipendent, self-contained Mmg mesh. ... is recovered through the notion of _communicator_ 

In order to easily visualize the mesh partitions, we consider the fictitious case where the complete lists of nodes and elements is available to each process, which then selects its part in order to set the local mesh through the API.


