# Templates

Route: [console.quickpod.io/templates](https://console.quickpod.io/templates) (browse without login).

A template is a reusable recipe for a pod: image, launch mode, Docker options (published ports, environment), start command, recommended disk size and a readme shown in the console.

## Sources

* **Public templates** maintained by QuickPod (e.g. JupyterLab CUDA)
* **Community templates** shared by users
* **My templates**, your own (after login)

GPU templates are used from GPU Search, CPU templates from CPU Search.

**Sorting:** Most used (30 days, the default), Trending (7 days), Most users (30 days), Newest, Name A–Z, Smallest disk, QuickPod first. Each card shows how often the template was launched in the last 30 days.

## Actions

| Action | Use it when |
| --- | --- |
| **Select** | you want to launch from this template |
| **Clone** | a public or community template is close to what you need: copy it and change ports, command or variables |
| **Create** (`/templates/create`) | you have your own image or workload |
| **Edit** | you own the template and want future launches to change |
| **Share with community** | the template is general and needs no private setup |
| **Delete** | the template is obsolete (pods made from it are not affected) |

## Ports

Publish container ports in the Docker options, e.g. `-p 8888:8888`. In the pod they become:

* **web ports** that you open with a signed HTTPS link, or make public per port,
* **raw TCP ports** reachable only from addresses you allow.

The external port number is in `$QUICKPOD_PORT_<port>` ([Environment Variables](environment-variables.md)). To add a port to a running workload, clone the template, add the port and create a new pod (or **Reset** the pod with the new template).

## Private images

For images that aren't public, use the template's **private registry** fields. Never put registry passwords in the command or readme.

## Credentials

Don't put API keys, tokens or passwords into a template's text, Docker options or start command. Use [Secrets](secrets.md) and attach them at launch.
