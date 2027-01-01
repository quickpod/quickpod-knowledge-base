# Machine Settings & Pricing

Open **Hosting → your machine**. Everything here is per machine.

## Machine cards

The Hosting page shows one slim card per machine: name, GPU or CPU model, state, reliability, CUDA version and earnings. Each card also shows the **Machine IP Address**, the machine's own address. Only you, the host, see it.

## Listing

The listing is an **On/Off** switch (with a confirmation). To list a machine, prices must be above zero, **Min GPUs** at least 1 and **Max Duration** at least 1 day.

## Basic pricing

| Field | Meaning |
| --- | --- |
| GPU **Cost per hour** | price per GPU per hour |
| **CPU Cost** | price per hour (CPU machines) |
| **Storage Cost** | price per TB per hour for pod disk |
| **Min GPUs** | smallest number of GPUs a renter must take (1 up to the GPU count; multi-GPU Windows machines are always rented with all GPUs) |
| **Max Duration** | longest rental, in days |

Under every price you set, the console shows your deal, e.g. "Renters pay $0.40/h. You receive $0.30/h (platform fee 25%)".

**Price floors:** every GPU model, and CPU and storage, has a minimum price. A price below the floor is raised to it and the console tells you so.

## Advanced Custom Settings

All options here are **opt-in** and found in the collapsed **Advanced Custom Settings** section.

### Available for rent: Always / On a schedule

Set weekly time windows (with your timezone) when the machine is for rent, e.g. if you use the GPU yourself during the day.

* Outside the windows, the machine's offers are hidden: no new pods, and stopped pods can't be started.
* Pods already running are **never stopped** when a window closes.
* Reserved pods are not affected.

### Lower the price while unrented

An idle machine's price steps down automatically and goes back to your listed price as soon as it is rented. The renter keeps the price they rented at.

| Setting | Default | Range |
| --- | --- | --- |
| Lower by | 5% | 1–25% |
| Every | 12 hours | 1–168 hours |
| Not below | 70% of listed price | 30–100% |

The price never goes below the model's floor. This works for GPU and CPU.

### Offer interruptible (spot) pods

Renters can use your idle GPUs as **interruptible pods** at a share of your on-demand price: default **50%**, range 10–90%, never below half the model's floor.

* On-demand rentals always come first: they pause the interruptible pod automatically. The renter isn't billed while paused, and the pod resumes when the GPU is free.
* Your own jobs on your own machine stay free.

### Accept reservations

Let renters reserve the machine for **7 or 30 days** at your discount: defaults **10%** and **20%**, range 0–50%.

* The renter pays up front. You are paid as the time is delivered (in each billing run).
* Time the machine is offline isn't paid and goes back to the renter.
* If the machine is offline for 24 hours (or unlisted and offline), the reservation ends: you keep what was delivered, and the rest is refunded to the renter.
* Reserved time continues while the renter's pod is stopped.

### Dual machine (GPU + CPU)

GPU machines with plenty of spare CPU threads and memory can also rent the spare part as **CPU pods**, at a **CPU cost** per vCPU per hour (never below the CPU floor).

* **Eligibility** (the console shows the panel only when the machine qualifies): the system keeps 2 threads and 4 GB, each GPU keeps 4 threads and the larger of 16 GB or 1.5× its VRAM, and at least **8 spare CPU units** (1 thread with 2–8 GB each) must remain.
* You can switch it on only while **no pod is running** on the machine (stopped pods don't count), and off only while no pod is running and no renter has a stopped CPU pod on it. Moving the port block usually takes a few minutes; the CPU offers follow within the hour.
* Linux hosts.

## Per-GPU "Available for rent"

Each GPU has its own switch, so you can keep one GPU for yourself. A GPU in use by a pod can't be switched. A GPU that a container of another provider holds is taken off the market by itself and comes back when that container stops.

## Windows machine mode

A Windows host chooses a mode for the PC, and can change it later in the machine's settings or from the QuickPod tray icon (QuickPod for Windows 1.3.14 or newer):

* **Interruptible:** renters run interruptible pods while you're away. When you use the PC (mouse, keyboard or a game), the pod pauses at once and resumes after the PC has been idle for 10 minutes (1–120 minutes, your choice). Pays less. No reservations in this mode.
* **Dedicated (On demand):** renters can rent the machine on demand for as long as they choose, and you can't stop those pods. It also takes interruptible pods. Pays more.

Pause buttons: **Pause until idle**, **Pause 1 h**, **Pause 4 h**, **Pause until I resume**. Automatic pauses: when you use the keyboard or mouse, when you start a game or another heavy app, when another program uses the GPU, and on a weekly schedule in the PC's local time. Only interruptible pods are paused: **rentals are never paused**. A paused machine takes no new pods.

## Privileged access

Privileged pods are no longer offered on any machine, and the setting can't be switched on.

## Machine reports and offline machines

* Reports from renters appear in a **Machine Reports** banner on the machine. You can mark them as read or clear them. Reports the QuickPod team resolved are hidden.
* When a machine goes offline you get a notification and an e-mail. With a webhook you can also have `machine.offline` and `machine.online` sent to your own system ([Events & Webhooks](../console/events-and-webhooks.md)). Renters with a running pod on the machine get a notification too, and another when it is back.
* **Offline for more than 7 days:** renters' stopped pods on the machine are deleted and the renters are told. Pods inside a prepaid reservation are left alone, and so are all pods while a maintenance you announced is scheduled or in effect: for a longer planned absence, use **Schedule maintenance or takedown** (below).
* **Forget** on an offline machine hides it from the Hosting page at once instead of 24 hours after it was last seen. Nothing is deleted, and it appears again when it comes back online.

## Bandwidth

Renters get 50 GB of traffic free per pod per month. Traffic beyond that is billed to them at $10 per TB and goes to **your earnings** (the platform fee applies at payout). The rate is set by QuickPod.

## Reliability and ranking

* **Starts at 80%.** A new machine starts at 80% and reaches 99% after about one week of uptime. The last step, from 99% to 99.99%, takes about another month.
* **Getting back up:** a machine whose score has dropped climbs at the same pace, about 2.7 points per day online, up to 99%.
* **The first 2 days are free of penalties:** outages in the first 2 days after the machine is registered cost no points, so you can restart it and finish the setup. Time online in those days counts as usual.
* **Going offline later costs points:** a machine counts as offline after about 15 minutes without a report. That costs 2 to 6 points at once (the higher the score, the more), and the score keeps falling slowly until the machine is back. You get an e-mail each time, also in the first 2 days.
* Reliability does not change your platform fee or your payouts.
* Search shows each machine's reliability and a launch-success badge (new machines show **New** or **Limited history**), and renters can sort by reliability.
* Machines that stay offline or unlisted for more than a day lose their free offers until they're back.
* If the pod guard is missing on a machine, the machine is unlisted automatically and listed again when the guard is back. Until then, listing it by hand is refused. See [Host Health Checks](health-checks.md#pod-guard).

## Maintenance

Unlist before maintenance. Unlisting stops new rentals, but running pods and reservations still count: avoid taking a machine offline while renters use it.

### Schedule maintenance or takedown

When a machine has to go offline, or leaves QuickPod, announce it: **Schedule maintenance or takedown** in the machine's settings. You choose the kind and the time; QuickPod writes the message to the renters.

| Kind | At the time |
| --- | --- |
| **Temporary maintenance** | pods still running on the machine are stopped by QuickPod |
| **Permanent takedown** | all pods on the machine are destroyed and their data is lost; the machine cannot be listed afterwards |

* Renters with pods on the machine are told at once, by e-mail and in the console, to back up their data and move their pods, and are reminded before the time. You see how many renters and pods are on the machine, never who.
* While renters have pods on the machine there is a minimum notice: the dialog shows the earliest time you can choose. The time can be at most 30 days ahead. With no renter on the machine, the minimum notice does not apply.
* The machine is unlisted at once and cannot be listed while the notice is active.
* You can change the notice to a later time or the other kind (renters are told again), or cancel it.
* **Keep the machine online for at least one hour after the announced time**, so that the pods are stopped or removed before you switch it off.
* After maintenance, end the notice and list the machine again yourself: it is not listed automatically.
* A takedown while renters have pods on the machine lowers the machine's reliability score, as going offline does.
