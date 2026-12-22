# Machine Settings & Pricing

Open **Hosting → your machine**. Everything here is per machine.

## Listing

The listing is an **On/Off** switch (with a confirmation). To list a machine, prices must be above zero, **Min GPUs** at least 1 and **Max Duration** at least 1 day.

## Basic pricing

| Field | Meaning |
| --- | --- |
| GPU **Cost per hour** | price per GPU per hour |
| **CPU Cost** | price per hour (CPU machines) |
| **Storage Cost** | price per TB per hour for pod disk |
| **Min GPUs** | smallest number of GPUs a renter must take (1 up to the GPU count) |
| **Max Duration** | longest rental, in days |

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
* You can switch only while **no pod (running or stopped)** is on the machine.
* Linux hosts.

## Bandwidth

Renters get 50 GB of traffic free per pod per month. Traffic beyond that is billed to them at $10 per TB and goes to **your earnings** (the platform fee applies at payout). The rate is set by QuickPod.

## Reliability and ranking

* Reliability rises while your machine reports in and falls while it's offline. Going offline costs an extra penalty and sends you an e-mail.
* Search shows each machine's reliability and a launch-success badge (new machines show **New** or **Limited history**), and renters can sort by reliability.
* Machines that stay offline or unlisted for more than a day lose their free offers until they're back.
* If the pod guard is missing on a machine, the machine is unlisted automatically and listed again when the guard is back.

## Maintenance

Unlist before maintenance. Unlisting stops new rentals, but running pods and reservations still count: avoid taking a machine offline while renters use it.
