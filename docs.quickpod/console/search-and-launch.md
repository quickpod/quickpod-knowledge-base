# Search & Launch

* [GPU Search](https://console.quickpod.io/) and [CPU Search](https://console.quickpod.io/cpu-pod-search) (**Search Console** in the sidebar): live, rentable offers (no login needed to browse)
* [GPU Types](https://console.quickpod.io/gpu-types): GPU models and specs
* [Guided Wizard](https://console.quickpod.io/guided-wizard): a recommended machine from a few answers, see [below](#guided-wizard)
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

**The GPU list and the CPU list each keep their own filters.** A filter you change in one list never changes the other, and both sets are remembered in the browser, so each list comes back as you left it. **Reset Filters** resets the list on screen only (its filters, its advanced filters and its sort).

### Advanced filters

**Show advanced filters** opens a panel on the left of the list. A number next to the button says how many advanced filters are set, and **Clear** in the panel removes them. Each list has advanced filters of its own.

| Section | Filters |
| --- | --- |
| Host and machine | Host ID, Machine ID (several, separated by commas or spaces), Tested machines only, Verified hosts only, QuickOS Appliance only |
| Location and system | Countries, Operating system (Any, Linux, Windows) |
| Rental | Pod type offered (Any, On demand, Interruptible), Reservation discount offered |
| Reliability | Min reliability (%), Min launch success (%) |
| Hardware | Min vCPUs; GPU list only: GPU architecture, Min system RAM (GB), Min TFLOPS, Min CUDA version |
| Disk and network | Min disk available (GB), Max storage price ($ per TB/hr), Min download (Mbps), Min upload (Mbps), Min open ports |

## Sorting

Both lists open sorted by **Best Value**.

* GPU list: Best Value, TFLOPS/$, VRAM, AIMLPerf, TFLOPS, Cost, Network, Reliability, Launch Success, Most Proven
* CPU list: Best Value, Threads/$, RAM, Cores, Cost, Network, Reliability, Launch Success, Most Proven

### Best Value

Best Value is a score per dollar: what the machine offers, divided by the hourly price the list shows.

* **GPU offers:** GPU speed and memory, GPU generation, processor and machine generation, system memory, disk speed, network and reliability.
* **CPU offers:** processor generation and clock speed per thread, memory amount and generation, disk speed, network and reliability.

For a GPU offer the GPU's speed counts most; the other figures move the score up or down a little, so a modern, reliable machine with a fast disk ranks above an old or unreliable one at the same TFLOPS per dollar. The disk size is not part of the score (use the disk filter). Each offer shows its score; point at it to see what went into it.

## The offer list

Offers are shown as compact **bands**, one line per offer:

* the country flag and the offer's name, with the GPU generation (GPU list, e.g. the NVIDIA architecture) or the processor generation (CPU list)
* GPU list: VRAM, TFLOPS, threads and memory. CPU list: threads, memory and disk. Memory shows its type (DDR4, DDR5) where it is known
* location, reliability, and the **Best Value** score. When the list is sorted by a figure the band does not show otherwise (Network, Launch Success, Most Proven, AIMLPerf, TFLOPS/$, Threads/$), that figure takes the place of the score
* the state: **Free**, **Occupied**, **Does not fit** (below the selected template's minimums) or **Paused** (the host is using the machine)
* the price per hour, and the **Create** button

**Click a band to open the full tile** with all details in its place; click again to close it. Several can be open at the same time. **Expand all** shows every offer as a full tile and **Collapse all** goes back to bands; your choice is remembered.

The list loads 30 offers at a time and loads more as you scroll.

**CPU list:** identical offers of one machine (same threads, memory, disk and price) are shown as one band with a count, e.g. **×5 available**; Create uses one of them. Different machines come first, so the top of the list isn't filled by one machine.

Each offer shows its reliability and a launch-success badge. New machines are marked **New** or **Limited history**.

Other labels on offers:

* **On-demand occupied** / **Interruptible occupied:** the hardware is in use. An offer that runs an interruptible pod can still be rented on demand (the interruptible pod is then paused), so it is listed twice.
* **Interruptible only:** the machine takes interruptible pods only.
* **Host is using this machine:** paused by its host; Create is disabled until it is free.
* **Secure Host:** the machine runs QuickOS Appliance and proves it every hour.
* **Tested:** QuickPod checked the machine for reliability and performance. (Called "Verified" before December 2026.)
* **Verified host:** the host confirmed a mobile phone number with QuickPod by text message. It is about the host, not the machine's speed or security, and the number is never shown.
* **Volumes:** a network volume can be attached.

**Hide for 30 days** on an open offer tile hides that machine from your search results. Only your own view changes, and a note shows how many machines you have hidden.

## Template matching

The template you selected is shown in a bar above the offers: **GPU template:** on the GPU list, **CPU template:** on the CPU list. The two lists have a selected template each; choosing one never changes the other.

* When the template states minimum requirements (GPU memory per GPU, number of GPUs, RAM, vCPUs, disk, and a minimum CUDA version when the template sets one), offers below them are **dimmed** and marked **Does not fit**, with the reason. You can still create on them.
* **Only offers that fit** hides them instead.
* **Change** opens the Templates page; the **×** clears the selected template, and all offers are shown without matching.
* A template without minimums matches every offer. A figure an offer doesn't state is never counted against it.
* The template's author can also name GPU models. Such offers show **Recommended for this template**, or a notice that the author marks the GPU as not suitable. This is advice only: the offer is not dimmed or hidden.

## Get told when a GPU is available

Press **Tell me when a GPU is available** on GPU Search, also for models nobody offers right now. Choose the model, the least number of GPUs and, if you like, a highest price per hour (for the whole offer, without disk).

On an occupied GPU offer, **Tell me when free** opens the same alert with the offer's model and GPU count filled in. The alert is for the model, not for that one machine.

You get **one** e-mail and one notification when a matching offer can be rented. The GPU isn't held for you. The alert ends after that e-mail or after 30 days. You can have 10 open alerts, and need a verified e-mail address.

## Guided Wizard

The [Guided Wizard](https://console.quickpod.io/guided-wizard) recommends one machine from a few answers. It has four steps:

1. **Workload:** "What do you want to run?" Choose a category: Text generation, Image generation, Video generation, Audio generation, Transcription, Computer vision, AI/ML frameworks, GPU programming, Fine tuning, VMs and desktops, Data processing, 3D rendering, Multimodal, Agents, App studios, or Database, service or app.
2. **Details:** answer what you know (for example the model and its precision, LoRA or full fine-tuning, or the largest image model you plan to use), pick a template of that category, and say **what matters most**:

   | Priority | Meaning |
   | --- | --- |
   | **Lowest price** | the cheapest machine that fits |
   | **Best value** | the most machine for each dollar: the same Best Value score as the search |
   | **Most compute** | the fastest machine that fits |

   Tick **It has to keep running** to leave out machines that take interruptible pods only.
3. **Your machine:** one **Recommended** offer and, where there are any, a **Lower price** and a **More compute** alternative. **How this was sized** shows the arithmetic. **Change answers** goes back, and **Choose from the list myself** shows all offers.
4. **Review & Create:** check the setup and create the pod.

The sizes are estimates for a first choice. Anything you leave open falls back to the template's own minimums.

## Creating a pod

Pick a template first ([Templates](templates.md)), then press **Create** on an offer. The dialog contains:

| Field | Notes |
| --- | --- |
| Pod name, template | |
| Disk space | from 5 GB up to the offer's maximum and the machine's free disk (at most 2000 GB) |
| Billing | **Pay as you go** (an hourly price, billed for the exact time), or **Reserve 7 / 30 days** at the host's discount, see [Interruptible Pods & Reservations](interruptible-and-reservations.md) |
| On demand / Interruptible | shown when the host offers spot pricing |
| Network volume (optional) | passphrase and mount path (default `/workspace/volume`), see [Storage](storage-and-cloud-sync.md) |
| Variables | when the template leaves a key or token empty, the dialog asks for it under **This template asks for**; see [Templates](templates.md#variables-and-keys) |
| Secret bindings (optional) | see [Secrets](secrets.md) |

The price tooltip shows hardware, storage and bandwidth costs, with estimates per day and per 30 days. The button reads **Create Pod**, or **Pay $X and create** for a reservation.

* **Not enough credit?** The dialog offers the trial credit first if you haven't had it, and lets you top up with Stripe or PayPal. It remembers the pod you were creating.
* **Offer just taken?** You'll see up to 5 free offers with the same hardware, and can create on one with one click.
* **Below the template's minimums?** The dialog warns and names what is short. You can go ahead anyway.
* **Over your pod quota?** The dialog says so. See [Trust Levels, Pod Quota & Rewards](rewards-and-trust-levels.md).

After creating, open **Pods** to watch it start and to connect ([Pods](pods.md)).
