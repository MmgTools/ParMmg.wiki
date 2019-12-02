You can find examples of the use of the **ParMmg** library with a distributed input mesh (i.e. with an input mesh already partitioned on multiple process) in the [**libexamples/adaptation_example0/parallel_IO**](https://github.com/MmgTools/ParMmg/tree/master/libexamples/adaptation_example0/parallel_IO) subfolder.

A short summary of the test cases:
* **libexamples/adaptation_example0/parallel_IO/manual_IO** shows how to use the library to adapt a mesh whose entities are set through the API functions.
* **libexamples/adaptation_example0/parallel_IO/external_IO** shows how to use the library to adapt a mesh loaded from distributed input files.
* _advanced usage_ --- **libexamples/adaptation_example0/parallel_IO/automatic_IO** shows how to use the library to load a centralized mesh, distribute it, set the distributed entities through the API functions and adapt it in parallel.
