You can find examples of the use of the **ParMmg** library with a centralized input mesh (i.e. with an input mesh set only by one process) in the [**libexamples/adaptation_example0/sequential_IO**](https://github.com/MmgTools/ParMmg/tree/master/libexamples/adaptation_example0/sequential_IO) subfolder.

A short summary of the test cases:
* **libexamples/adaptation_example0/sequential_IO/manual_IO** shows how to use the library to adapt a mesh whose entities are set through the API functions.
* **libexamples/adaptation_example0/sequential_IO/automatic_IO** shows how to use the library to adapt a mesh loaded from a sequential input file.

### Short C program setup guide

After building the project, variables and functions definitions for C projects using by ParMmg library can be found in the file __build/include/parmmg/libparmmg.h__.

The pointer to the parmmg data structure is declared as

```c
PMMG_pParMesh parmesh;
```

After having initialized MPI, `parmesh` is initialized with
```c
PMMG_Init_parMesh(PMMG_ARG_start,
                  PMMG_ARG_ppParMesh, &parmesh,
                  PMMG_ARG_pMesh, PMMG_ARG_pMet,
                  PMMG_ARG_dim, 3,
                  PMMG_ARG_MPIComm, MPI_COMM_WORLD,
                  PMMG_ARG_end);
```

The function accepts variadic arguments. Here we initialized `parmesh`in order to be able to set a mesh and a metrics in three dimensions, using the standard `MPI_COMM_WORLD`communicator.

Then, mesh structures can be filled either by setting every entity manually, or by loading a mesh file (see the test cases listed above for more details).

The centralized library is run as

```c
PMMG_parmmglib_centralized(parmesh);
```

Finally, the adapted mesh can be recovered either by setting every entity manually, or by loading a mesh file (see  again the test cases listed above), and the `parmesh`structure is freed with

```c
PMMG_Free_all(PMMG_ARG_start,
              PMMG_ARG_ppParMesh, &parmesh,
              PMMG_ARG_end);
```
