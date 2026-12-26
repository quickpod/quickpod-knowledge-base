# Environment Variables

QuickPod sets these variables in every Docker pod. Use them in a template's start command or inside the pod.

| Variable | Value |
| --- | --- |
| `PUBLIC_IPADDR` | public address used to reach the pod's direct ports |
| `QUICKPOD_PORT_<port>` | external port mapped to an internal port, e.g. with `-p 3000:3000` you might get `QUICKPOD_PORT_3000=41000` |
| `CONTAINER_LABEL` | the pod's name (its identifier) |
| `GPU_COUNT` | number of GPUs in the pod |
| `SSH_PUBLIC_KEY` | the SSH public key(s) saved in your account (Settings → SSH keys) |
| `JUPYTER_PASSWORD` | Jupyter token, for QuickPod images. Jupyter always asks for it; the Connect dialog passes it for you |
| `NVIDIA_DRIVER_CAPABILITIES` | `compute,utility,video` on GPU pods |
| `<Env Var File>` | for secrets attached with an Env Var File name, the path of the secret file (see [Secrets](secrets.md)) |

**Same internal and external port:** ports of 70000 and above in the Docker options (e.g. `-p 70000:70000`) are mapped to one allocated port that is the same inside and outside. `QUICKPOD_PORT_70000` tells you which.

**Access:** direct ports are private by default. Web ports open through signed links, raw ports only from addresses you allow. See [Connect to your pod](../guides/setup-ssh-server-on-pod.md).
