# [Home](Home)
Start from some groups on several processors.


1.  Split each groups into smaller groups and create a parmetis graph with nodes = these groups
2. Repartionning with parmetis
3. On each processor, merge the groups, create the metis graph with nodes = tetra
4. Split groups with metis

After that we can remesh.... 