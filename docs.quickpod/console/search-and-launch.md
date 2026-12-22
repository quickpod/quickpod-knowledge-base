# Search & Launch

* [GPU Search](https://console.quickpod.io/) and [CPU Search](https://console.quickpod.io/cpu-pod-search): live, rentable offers (no login needed to browse)
* [GPU Catalog](https://console.quickpod.io/gpu-types): GPU models and specs
* [Guided Wizard](https://console.quickpod.io/guided-wizard): step-by-step launch (compute type → runtime → hardware → configure → review)
* [Host Stores](https://console.quickpod.io/host-stores): offers grouped by host

## Filters

* GPU or CPU mode
* count: any, 1×, 2×, 4×, 6×, 8×+
* GPU or CPU type
* regions: Africa, Americas, Asia, Europe, Oceania
* max cost per hour
* max duration
* min VRAM (GPU) or min RAM (CPU)
* occupied offers: hide or show
* **Network Volumes Only**: only machines that can attach a network volume
* **Secure Host Only**: only machines running the attested QuickOS Appliance (see [Secure Host](../hosting/secure-host.md))

Your filters are remembered in the browser. Use **Reset Filters** to start over.

## Sorting

* GPU mode: TFLOPS/$, VRAM, AIMLPerf, TFLOPS, Cost, Network, Reliability, Launch Success, Most Proven
* CPU mode: RAM, Cores, Cost, Network, Reliability, Launch Success, Most Proven

Each offer shows its reliability and a launch-success badge. New machines are marked **New** or **Limited history**.

Other labels on offers:

* **On-demand occupied** / **Interruptible occupied:** the hardware is in use. An offer that runs an interruptible pod can still be rented on demand (the interruptible pod is then paused), so it is listed twice.
* **Interruptible only:** the machine takes interruptible pods only.
* **Host is using this machine:** paused by its host; Create is disabled until it is free.

**Hide for 30 days** on an offer card hides that machine from your search results. Only your own view changes, and a note shows how many machines you have hidden.

## Get told when a GPU is available

Press **Tell me when a GPU is available** on GPU Search, also for models nobody offers right now. Choose the model, the least number of GPUs and, if you like, a highest price per hour (for the whole offer, without disk).

You get **one** e-mail and one notification when a matching offer can be rented. The GPU isn't held for you. The alert ends after that e-mail or after 30 days. You can have 10 open alerts, and need a verified e-mail address.

## Creating a pod

Pick a template first ([Templates](templates.md)), then press **Create** on an offer. The dialog contains:

| Field | Notes |
| --- | --- |
| Pod name, template | |
| Disk space | from 5 GB up to the offer's maximum and the machine's free disk (at most 2000 GB) |
| Billing | **Pay as you go** (an hourly price, billed for the exact time), or **Reserve 7 / 30 days** at the host's discount, see [Interruptible Pods & Reservations](interruptible-and-reservations.md) |
| On demand / Interruptible | shown when the host offers spot pricing |
| Network volume (optional) | passphrase and mount path (default `/workspace/volume`), see [Storage](storage-and-cloud-sync.md) |
| Secret bindings (optional) | see [Secrets](secrets.md) |

The price tooltip shows hardware, storage and bandwidth costs, with estimates per day and per 30 days. The button reads **Create Pod**, or **Pay $X and create** for a reservation.

* **Not enough credit?** The dialog offers the trial credit first if you haven't had it, and lets you top up with Stripe or PayPal. It and remembers the pod you were creating.
* **Offer just taken?** You'll see up to 5 free offers with the same hardware, and can create on one with one click.

* **Over your pod quota?** The dialog says so. See [Trust Levels, Pod Quota & Rewards](rewards-and-trust-levels.md).

After creating, open **Pods** to watch it start and to connect ([Pods](pods.md)).
