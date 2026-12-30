# Can I run Docker inside a pod?

Not in a standard pod: pods are containers without privileged access, so a Docker daemon does not run in them. Put your own image in a template instead, or use one of the "VM Ubuntu" templates, which start a full virtual machine on machines that support it.
