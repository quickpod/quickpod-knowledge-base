# How do I open or expose a port on my pod?

Ports are set in the template before the pod is created: add a publish flag to the Docker options, for example `-p 8000:8000`. To add a port to a pod that already runs, clone the template, add the port, then create a new pod or Reset the pod with the new template. A Reset replaces the pod's disk content.

Published ports are listed under Pods → your pod → Connect → Exposed ports. They are private: "Open" gives a link only you can use. Tick "Public" to let anyone with the link in.
