# Pods

Route: `/pods` (login required). Past pods: **Pod History** (`/pods-history`, with CSV download).

## What you see

* At the top: **Total** (number of pods), **Running** (what your running pods cost per hour right now) and **Storage** (what the disks of your stopped pods cost per hour). Paused interruptible pods, pods on an offline machine and pods inside a prepaid reservation are not counted.
* GPU and CPU pods (switch with **GPU** / **CPU**), with state (starting, running, paused, stopped …) and readiness
* per pod: price, disk, bandwidth used this month and its charge, attached volume

## Actions

All actions of a pod are on one line on its card. When the card is narrow, labels shrink to icons and the rest moves into the **More actions** menu.

| Action | Use it when | Notes |
| --- | --- | --- |
| **Connect** | the pod is ready | apps, Jupyter, web terminal, exposed ports, SSH/SFTP, see [Connect to your pod](../guides/setup-ssh-server-on-pod.md) |
| **Logs** | start-up fails or the app misbehaves | first place to look |
| **Telemetry** | you want to see the load | CPU, memory, disk and GPU load, live |
| **Rename** | organizing | cosmetic only |
| **Stop** | you'll continue later | compute charges stop, the **disk is still billed**, and **the machine can be taken by others while stopped** (unless reserved); see [Stop and Start questions](#stop-and-start-questions) |
| **Start** | resume a stopped pod | needs the same machine to be free; the button shows the price (**Start for $X/hr**); a pod with a network volume asks for the volume passphrase |
| **Restart** | the container needs a clean restart | doesn't change template, disk or offer |
| **Reset** | recreate the pod on the same machine, with a different template, disk size or name if you like | the pod's disk content is replaced; you can attach a network volume here |
| **Copy files** | you want to move data in or out | a running pod only. Choose **From cloud storage to this pod**, **From this pod to cloud storage**, **From this pod to another pod** or **From another pod to this pod**; it opens [File Transfers](file-transfers.md) with the pod filled in |
| **Save as template** | the pod runs the way you want | opens the template form filled in from this pod; nothing is saved until you save the form. See [Templates](templates.md#save-as-template) |
| **Report Machine** | the machine is faulty | tells QuickPod about a problem with the host machine |
| **Destroy** | you're done | removes the pod and its disk for good |

## Stop and Start questions

Before a pod is stopped, started or destroyed, the console says what happens:

**Stop** tells you:

| | |
| --- | --- |
| What is kept | the files on the pod's disk |
| What is lost | everything in memory and every running program |
| Billing | the hourly price stops; the disk keeps its storage price (shown per hour and per day) until you destroy the pod |
| Starting again | the GPU (or the machine's share) is released. While the pod is stopped it can be rented by someone else, and a start fails for as long as it is busy. Copy anything you cannot lose to your own computer or storage first. A stopped pod is deleted if your credit runs out |

* **Stop, reserved pod:** the time is already paid, the hardware stays yours while the reservation runs, and you can start again at any time until then.
* **Start:** the pod starts again with the files on its disk. Programs start fresh; nothing that was in memory comes back. The dialog shows the price while it runs (the disk's storage price is part of it).
* **Destroy:** the pod and everything on its disk are erased and cannot be recovered. Billing stops for good.
* Stopping a pod that is still starting **cancels the start**; what it has already put on its disk is kept.

## Good to know

* **Stop isn't free.** A stopped pod keeps its disk on the host and is billed for it. Destroy pods you don't need, and keep lasting data on a [network volume](storage-and-cloud-sync.md).
* **Stale-pod reminder:** when a pod has been stopped for 14 days, you get a reminder e-mail that names your long-stopped pods and what their disks cost per day, at most one e-mail a week. It is a reminder only: nothing is stopped or deleted because of it. It isn't sent while **Pods** notifications are muted ([Notifications](notifications.md)), or to an unverified e-mail address.
* **Machine offline:** when the machine of a running pod goes offline, you get a notification, and another one when it is back. See [Notifications](notifications.md).
* **Machine offline for more than 7 days:** your **stopped** pods on that machine are deleted, and their disks with them. Such a machine rarely comes back, and the pods could not be started anyway. You get a notification (category Pods) for each pod. Stopped pods on an offline machine cost nothing while it is offline. Pods inside a prepaid reservation, and pods on a machine whose host announced maintenance, are left alone. Keep lasting data on a [network volume](storage-and-cloud-sync.md) or copy it to your own storage.
* **Maintenance or takedown:** when a host announces that a machine goes offline for maintenance or leaves QuickPod, a banner on this page names the pods on it and the time. You are also told in your notifications and by e-mail, and reminded 6 hours and 1 hour before. Back up your data and move the pods before then: at the time, running pods are stopped (maintenance) or every pod on the machine is destroyed (permanent takedown).
* **Zero balance:** running pods are stopped. Stopped pods and paused interruptible pods are **destroyed, with their disks, when your credit reaches $0**. You get a last e-mail about an hour before; add credit within that hour to keep them. See [Billing](billing.md).
* **Interruptible pods** show as paused while an on-demand renter uses the hardware, or while the host of an Interruptible-mode Windows PC uses it, and resume by themselves. You aren't billed while paused.
* **Stop limit:** a pod created through the API or CLI can carry a stop limit (a run time or a spend cap). Its card shows **Stops by itself** with the time. The limit covers one run: stopping the pod clears it.
* **Pod quota:** starting or creating a pod is refused when your account would go over its quota of running pods or total price per hour. See [Trust Levels, Pod Quota & Rewards](rewards-and-trust-levels.md).
* **"Offer is busy" right after a stop:** wait a minute and start again.

## Environment inside the pod

See [Environment Variables](environment-variables.md) for `PUBLIC_IPADDR`, `QUICKPOD_PORT_<port>` and the others.
