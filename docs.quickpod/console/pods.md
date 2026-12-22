# Pods

Route: `/pods` (login required). Past pods: **Pod History** (`/pods-history`, with CSV download).

## What you see

* GPU and CPU pods, with state (starting, running, paused, stopped …) and readiness
* running spend per hour, and storage spend for stopped pods
* per pod: price, disk, bandwidth used this month and its charge, attached volume

## Actions

| Action | Use it when | Notes |
| --- | --- | --- |
| **Connect** | the pod is ready | web ports, Jupyter, web terminal, SSH/SFTP, see [Connect to your pod](../guides/setup-ssh-server-on-pod.md) |
| **Logs** | start-up fails or the app misbehaves | first place to look |
| **Rename** | organizing | cosmetic only |
| **Stop** | you'll continue later | compute charges stop, the **disk is still billed**, and **the machine can be taken by others while stopped** (unless reserved) |
| **Start** | resume a stopped pod | needs the same machine to be free; a pod with a network volume asks for the volume passphrase |
| **Restart** | the container needs a clean restart | doesn't change template, disk or offer |
| **Reset** | recreate the pod on the same machine, with a different template, disk size or name if you like | the pod's disk content is replaced; you can attach a network volume here |
| **Report** | the machine is faulty | tells QuickPod about a problem with the host machine |
| **Destroy** | you're done | removes the pod and its disk for good |

## Good to know

* **Stop isn't free.** A stopped pod keeps its disk on the host and is billed for it. Destroy pods you don't need, and keep lasting data on a [network volume](storage-and-cloud-sync.md).
* **Zero balance:** running pods are stopped. Stopped pods and paused interruptible pods are **destroyed, with their disks, as soon as your credit reaches $0**; there is no further notice. See [Billing](billing.md).
* **Interruptible pods** show as paused while an on-demand renter uses the hardware, or while the host of an Interruptible-mode Windows PC uses it, and resume by themselves. You aren't billed while paused.
* **Stop limit:** a pod created through the API or CLI can carry a stop limit (a run time or a spend cap). Its card shows **Stops by itself** with the time. The limit covers one run: stopping the pod clears it.
* **Pod quota:** starting or creating a pod is refused when your account would go over its quota of running pods or total price per hour. See [Trust Levels, Pod Quota & Rewards](rewards-and-trust-levels.md).
* **"Offer is busy" right after a stop:** wait a minute and start again.

## Environment inside the pod

See [Environment Variables](environment-variables.md) for `PUBLIC_IPADDR`, `QUICKPOD_PORT_<port>` and the others.
