[Home](Home)

If options appear to be missing on jenkins, please remember to make sure that you have logged on to the ci web site.

Configuring jenkins and connecting it to the repository on gitlab is documented in these wiki pages:

*  [Using Jenkins with Gitlab](https://wiki.inria.fr/ciportal/Using_Jenkins_with_Gitlab)
*  [Jenkins Tutorial](https://wiki.inria.fr/ciportal/Jenkins_Tutorial#git_configuration)
*  [CI FAQ](https://wiki.inria.fr/ciportal/FAQ#I_want_to_automatically_run_a_job_after_a_commit_.28using_Git_SCM.29)

If jenkins can not access the repository, please make sure to check:

*  the ssh public key of the jenkins VMs (virtual machines) are correct and enabled on the repository's settings.
*  On Jenkins, under the project's configure section, go to source code management and make sure the repository URL is correct and matches the path as found on gitlab. No credentials are required.
*  In the past, it has happened that an executor is offline even though it was not explicitly turned off. Manually starting it usually solves the problem. If this does not work, perhaps the VM has to be restarted using [this web page](https://ci.inria.fr/project/parmmg/slaves) or the [cloudstack interface](https://sesi-cloud-ctl1.inria.fr/client/).


[Home](Home)