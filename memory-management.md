[Home](Home)

# Allocating and Deallocating Memory in ParMMG

ParMMG instances monitor their memory usage and enforce an upper limit. This limit is either set by the user or is automatically set to 50% of the detected available physical memory. Specifically, each **MMG5_Mesh** struct monitors its own memory usage (which is stored in the **mesh.memCur** field) while all other memory allocations (eg communicator buffers) are accounted for in the **parmesh.memCur** field. 

To ensure all allocated memory is accounted for, the memCur fields should not be updated manually. Instead, all memory allocation and deallocation should be done using the **PMMG_{M,C,RE,REC}ALLOC/PMMG_FREE** macros. These macros correctly update the memory allocation/usage status and handle errors without leaving the memory status variables in a bad state. 

The arguments for these macros are:

 * a **PMMG_ParMesh** or a **MMG5_Mesh** pointer ie a ptr to the struct that accounts for that memory usage
 * pointer to allocate memory to. eg **parmesh->ext_face_comm**
 * size of member elements to allocate. eg **1**
 * type of elements to allocate. eg **PMMG_ext_comm**
 * a message that can be used to make error message more informative. eg **int node comm idx1**
 * the command(s) to execute if a failure occurs. eg **ier= PMMG_FAILURE;goto failure_handling**, please note that there is NO **;** in the last command statement.

The PMMG_?ALLOC routines can fail if the requested allocation exceeds the allowed memory usage or if the actual allocation (malloc/calloc/etc) actually fail. In either case, the macro's last parameter is executed (the "on_failure").

The **PMMG_FREE** macro does not expect any **on_failure** commands as **free** is expected to always succeed. However **PMMG_FREE** does check whether we have deallocated too much, which can happen for example if we try to deallocate memory that was not allocated via the PMMG_?ALLOC macros or if there is a mismatch in the allocate/deallocate sizes. If the check fails, ie when one tries to deallocate more memory than memCur has recorded, then a message is printed and the memCur field is not updated.

## Setting the Maximum Memory Limit
Two functions are used to set the maximum memory a pmmg process is allowed to use: 

- **PMMG_PMesh_SetMemGloMax()**
- **PMMG_PMesh_SetMemMax()**

The first one sets the maximum memory a pmmg process is allowed to use and the second one sets the distribution of this memory between pmmg data and mesh data.  The following examples should clarify these:

```C
PMMG_PMesh_SetMemGloMax(parmesh, 0);
PMMG_PMesh_SetMemGloMax(parmesh, 3000);
```
The first example automatically sets the maximum memory a pmmg process is allowed to use to half the detected available memory. The second example requests 3000 Mb to be the upper limit, which will be used as the limit if it is less than the detected available memory, otherwise it is set to the maximum available detected.


```C
PMMG_PMesh_SetMemMax(parmesh, 20);
```
The first example sets 20% of the maximum allowed memory (which must have already been set using **PMMG_PMesh_SetMemGloMax()** ) to be used by parmmg data structures and the rest by mmg (mesh) structures. If the available memory in this example was 10Gb and the parmmg structure contains 2 meshes, then 2Gb will be reserved for use by parmmg structures and 4Gb for use by each mmg3d structure.


# Allocating and Deallocating Memory in MMG
The main structure in MMG is the **MMG5_Mesh** structure. MMG also has a similar mechanism for monitoring memory and limiting its memory usage.

Allocation happens in two stages: 
  * first one checks whether there is enough memory available and increment the memory counter 
  * then the actual allocation call

For example to allocate **_siz_** bytes of memory to a pointer, one would often do sth like:

```c
 Increase_memory_count(5*sizeof(double));
 ptr = (double *) malloc (5*sizeof(double));
 if ( !ptr ) {
    fprintf(stdout,"  ## Error: unable to allocate ""table of double"".");  
    exit(EXIT_FAILURE);
 }
```

which in MMG is done like this:

```c 
_MMG5_ADD_MEM(mesh,5*sizeof(double),"table of double",exit(EXIT_FAILURE));
_MMG5_SAFE_MALLOC(ptr,5,double); 
```

Deallocations in MMG are also done using a macro which decrements the memory counter, frees the memory and nullifies the pointer (assigns it to ``NULL``). For example, to deallocate the memory allocated in the previous example, instead of the following code:
```c
Decrease_memory_count(5*sizeof(double));
free(ptr);
ptr = NULL;
```
one will simply write:
```c
MMG5_DEL_MEM(mesh,ptr,5*sizeof(double));
```

# Error Handling 
Every function should check for any possible error and all errors should be properly handled. Errors may occur either on failed memory allocations or other functions that return an error. On either case a function should preserve the state of the data given and should not "surprise" the calling function, ie:

  * memory allocated in this function should be properly freed.
  * data passed via function arguments should either be returned as expected if the function executed successfully or should be preserved in case of an error.

The returned values that can be used are either **PMMG_SUCCESS** / **PMMG_FAILURE** or **PMMG_SUCCESS** / **PMMG_LOWFAILURE** / **PMMG_STRONGFAILURE**. Strong or low failure should be used to indicate whether the resulting mesh is conformant and can be used or not. The generic success/failure values should be used in functions that do not affect the mesh conformance or are not able to determining the impact of the failure on mesh conformance.

## Examples of Coding Idiom Used
Handling errors in a function may be as simple as returning an error value or it may require some work before returning, eg: freeing locally allocated memory. This is demonstrated in the following example where errors are handled where they occur:

```C
    int func(pmesh* mesh)
    {
       int * a = malloc();
       if ( a == NULL )
         return ERROR;
    
       if ( ERROR == foo(a) ) {
         free(a);
         return ERROR;
       }
   
       int *b = malloc();
       if ( b == NULL ) {
         free(a);
         return ERROR;
       }

       if ( ERROR == bar(,a,b) ) {
          free(b);
          free(a);
          return ERROR;
       }
     
       free(b);
       free(a);
       return SUPER;
    }
```
The downside of this approach is that the error handling code duplication results in the necessity to reviewe the error handling everywhere in the function when any change is made in this function. The following two idioms can be used instead:

* Handle errors using gotos that create two separate return paths, one on success and one on error:
```C
    int func(pmesh* mesh)
    {
       int * a = malloc();
       if ( a == NULL )
         goto fail;
    
       if ( ERROR == foo(a) )
         goto fail_a;
   
       int *b = malloc();
       if ( b == NULL ) 
         goto fail_a;

       if ( ERROR == bar(,a,b) ) 
          goto fail_b;
     
       free(b);
       free(a);
       return SUPER;

       fail_b:
         free(b);
       fail_a:
         free(a);
       fail:
         return ERROR;
    }
```

* In the precious style there is again duplicated code for freeing allocated memory: once in the successful execution path and one in the error handling path. This duplication can be avoided using this variation where success and error execution paths share common code:
```C
    int func(pmesh* mesh)
    {
       int ret_val = SUPER; // by default we intend to be successful.
       int * a = malloc();
       if ( a == NULL ) {
         ret_val = ERROR; // An error happened, set the returned value accordingly and go to the error handling code
         goto fail;
       }
    
       if ( ERROR == foo(a) ) {
         ret_val = ERROR; // An error happened, set the returned value accordingly and go to the error handling code
         goto fail_a;
       }
   
       int *b = malloc();
       if ( b == NULL ) {
         ret_val = ERROR; // An error happened, set the returned value accordingly and go to the error handling code
         goto fail_a;
       }


       if ( ERROR == bar(,a,b) ) {
         ret_val = ERROR; // An error happened, set the returned value accordingly and go to the error handling code
         goto fail_b;
       }
     
       // We no longer free and return on success. If the code has successfully reached this point, it will also execute following:
       fail_b:
         free(b);
       fail_a:
         free(a);
       fail:
         return ret_val; // by default this will be success, unless an error has occured.
    }
```
[Home](Home)