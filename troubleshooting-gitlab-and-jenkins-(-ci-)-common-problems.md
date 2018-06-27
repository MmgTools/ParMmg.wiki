[Home](Home)

If options appear to be missing on jenkins, please remember to make sure that you have logged on to the ci web site.

Configuring jenkins and connecting it to the repository on gitlab is documented in these wiki pages:

*  [Using Jenkins with Gitlab](https://wiki.inria.fr/ciportal/Using_Jenkins_with_Gitlab). Make sure to check every step described in this guide for any problems related to the communication between jenkins and gitlab (ie for jenkins to be able to retrieve the sources and for gitlab to be able to trigger builds when new commits/merge requests are made).
*  [Jenkins Tutorial](https://wiki.inria.fr/ciportal/Jenkins_Tutorial#git_configuration)
*  [CI FAQ](https://wiki.inria.fr/ciportal/FAQ#I_want_to_automatically_run_a_job_after_a_commit_.28using_Git_SCM.29)

In the past the following points have been the causes of problems, so if jenkins can not access the repository, please make sure to check:
 
*  [ Go to Jenkins-> configuration]( https://ci.inria.fr/parmmg/configure) in the Gitlab subsection a Gitlab API token credential should be available and chosen. The "test connection" button should succeed.
*  [ In Jenkins-> Configure Global Security](https://ci.inria.fr/parmmg/configureSecurity/) in the authorization Matrix-based security, "anonymous" should have "overall read" and "job read" access.
*  The ssh public key of the jenkins VMs (virtual machines) is correct and enabled on the [repository's settings->deploy keys](https://gitlab.inria.fr/ParMmg/ParMmg/settings/repository). The .ssh/id_rsa.pub files of all the VMs should be available here,
*  On Jenkins, under the [project's configure section](https://ci.inria.fr/parmmg/job/Parmmg%20Test%20builds%20and%20runs/configure), go to source code management and make sure the repository URL is correct and matches the path as found on gitlab. No credentials are required.
*  In the past, it has happened that an executor is offline even though it was not explicitly turned off. Manually starting it usually solves the problem. If this does not work, perhaps the VM has to be restarted using [this web page](https://ci.inria.fr/project/parmmg/slaves) or the [cloudstack interface](https://sesi-cloud-ctl1.inria.fr/client/).


[Home](Home)