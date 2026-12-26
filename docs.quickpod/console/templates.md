# Templates

Route: [console.quickpod.io/templates](https://console.quickpod.io/templates) (browse without login).

A template is a reusable recipe for a pod: image, launch mode, Docker options (published ports, environment variables), start command, recommended disk size, optional minimum requirements and a readme shown in the console.

## Sources

* **Public templates** maintained by QuickPod (e.g. JupyterLab CUDA)
* **Community templates** shared by users
* **My templates**, your own (after login)

GPU templates are used from GPU Search, CPU templates from CPU Search. You have one selected template for GPU pods and one for CPU pods: the page shows **Current GPU template** and **Current CPU template**, and choosing one never changes the other. The selected template also shows in a bar above the offers, see [Template matching](search-and-launch.md#template-matching).

**Sorting:** Most used (30 days, the default), Trending (7 days), Most users (30 days), Newest, Name A–Z, Smallest disk, QuickPod first.

## Template tiles

Every tile has the same layout, so the tiles of a row line up:

* logo and name
* one line of labels: QuickPod's own image or **Community**, what the template opens, **Trending**, and its category
* a short description
* the image name (click to copy), the **minimum requirements** where the template states them, and its usage in the last 30 days
* at the bottom: **Select**, then **Clone** (or **Edit** and **Delete** on your own templates), **Read me** where the template has a readme, and **Copy CLI command**

**Copy CLI command** copies a command for the [CLI](../api-and-cli/cli.md) that starts a pod from the template. It rents the cheapest offer that matches the command and stops the pod after 1 hour unless you change `--ttl`. Add `--dry-run` to see the offer first without renting.

## Actions

| Action | Use it when |
| --- | --- |
| **Select** | you want to launch from this template |
| **Clone** | a public or community template is close to what you need: copy it and change ports, command or variables |
| **Create** (`/templates/create`) | you have your own image or workload |
| **Edit** | you own the template and want future launches to change |
| **Share with Community** (switch on your own templates) | the template is general and needs no private setup; see [Earn from community templates](#earn-from-community-templates) |
| **Save as template** (on a pod, [Pods](pods.md)) | a pod runs the way you want and you want to launch it again |
| **Delete** | the template is obsolete (pods made from it are not affected) |

## Ports

Publish container ports in the Docker options, e.g. `-p 8888:8888`. In the pod they become:

* **web ports** that you open with a signed HTTPS link, or make public per port,
* **raw TCP ports** reachable only from addresses you allow.

The external port number is in `$QUICKPOD_PORT_<port>` ([Environment Variables](environment-variables.md)). To add a port to a running workload, clone the template, add the port and create a new pod (or **Reset** the pod with the new template).

## Minimum requirements and GPU advice

Both are optional and set in the template form.

* **Minimum requirements:** GPU memory per GPU, number of GPUs, **CUDA version** (the lowest version the image needs, e.g. `12.4`), RAM, vCPUs and disk. 0 (CUDA: empty) means no minimum. Offers below them are dimmed in the search and the Create Pod dialog warns before launching on one; nobody is stopped from launching.
* **GPU advice:** **Recommended GPUs** and **Not suitable GPUs**, up to 20 models in each list. Offers with these GPUs show "Recommended for this template" or a notice that the author marks the GPU as not suitable. No offer is hidden.

## Variables and keys

The template form shows the template's environment variables as rows. Each row is one `-e NAME=value` in the Docker options, and editing either changes the other.

* **Paste environment variables** adds many at once: one `NAME=value` on each line, as in a `.env` file. A name that is already there gets the new value.
* A default value can't hold a quote (`"`), `$`, a backtick, a backslash or a tab.
* **Leave keys, tokens and passwords empty.** Defaults are visible to everyone who can use the template.

When someone creates a pod from a template that leaves a key or token empty, the Create Pod dialog asks for it under **This template asks for**. What is typed there is sent with that pod only; it is not saved in the template or in the browser. Leaving it empty is allowed: some templates then make their own key. The other variables can be changed for the one pod in the same dialog.

## Readme

The **Readme** field is optional plain text: what the template runs, how to open it, which variables it reads. It is shown on the tile under **Read me**.

## Save as template

**Save as template** on a pod's card ([Pods](pods.md)) opens the template form filled in from that pod's settings. Nothing is saved until you save the form. Values of variables that look like credentials are not copied into the form; a note above the form names the variables that were left out.

## Earn from community templates

Switch **Share with Community** on for a template of yours and you earn **1% of what other accounts spend** on pods launched from it, for as long as it stays a community template.

* It is paid as credit, once a day.
* It costs the renter and the host nothing.
* Your own pods do not count.

[Refer & Earn](https://console.quickpod.io/refer) shows what you earned so far, per template.

## Private images

For images that aren't public, use the template's **private registry** fields. Never put registry passwords in the command or readme.

## Credentials

Don't put API keys, tokens or passwords into a template's text, Docker options or start command. Leave the variable empty so that it is asked for at launch (see [Variables and keys](#variables-and-keys)), or use [Secrets](secrets.md) and attach them at launch.
