# Quick Start

Everything happens in the console at [console.quickpod.io](https://console.quickpod.io/). Not sure which hardware to pick? The [Guided Wizard](https://console.quickpod.io/guided-wizard) walks you through it in five steps (compute type, runtime, hardware, configuration, review).

## 1. Create an account

[Sign up](https://console.quickpod.io/sign-up) with e-mail, Google, GitHub or Microsoft (personal accounts), and verify your e-mail address. Turn on two-factor authentication under **Settings → Security**.

## 2. Add credit

QuickPod is prepaid. Go to **Settings → Billing**:

* **Card** via Stripe, **crypto** via Stripe (a 1.5% fee is added at checkout), or **PayPal** (PayPal's fee is deducted from the credit).
* **Top-up bonus:** one top-up of $50 or more gets 2% to 7% extra credit. See [Trust Levels, Pod Quota & Rewards](console/rewards-and-trust-levels.md).
* **Trial:** new accounts can link a card (nothing is charged) and get **$1 of free credit**, once per card. Prepaid cards don't qualify, and the trial isn't offered in every country.
* **New accounts** can run up to 3 pods at a total of $1 per hour. The quota rises with your trust level from the first payment on.
* **Auto Recharge** is a separate On/Off switch. Linking a card never turns it on.

You can also top up from inside the Create Pod dialog without losing your settings. Creating a pod requires enough credit for at least its first 30 minutes.

## 3. Choose a template

Open [Templates](https://console.quickpod.io/templates) and **Select** one, e.g. the official JupyterLab CUDA template. The template decides the image, the published ports and the start-up behavior. See [Templates](console/templates.md).

## 4. Find an offer

Use [GPU Search](https://console.quickpod.io/) or [CPU Search](https://console.quickpod.io/cpu-pod-search). Filter by count, GPU/CPU type, region, cost, max duration, VRAM/RAM and **Secure Host Only**, and sort by price, performance per dollar or reliability. See [Search & Launch](console/search-and-launch.md).

## 5. Create the pod

In the Create Pod dialog, set:

* a name and the **disk space** (from 5 GB),
* **billing:** pay as you go, or **reserve for 7 or 30 days** at a discount (where the host offers it),
* **on demand or interruptible** (where the host offers spot pricing),
* optionally a **network volume** and **secret bindings**.

If someone takes the offer a moment before you, you'll get up to 5 matching offers to create on with one click.

## 6. Connect

On **Pods**, wait until the pod is ready and press **Connect**:

* **Open** a web port (a signed HTTPS link only you can use), Jupyter or the web terminal,
* or press **Allow my address** and use SSH/SFTP with the pod's private key.

See [Connect to your pod](guides/setup-ssh-server-on-pod.md).

## 7. Stop or destroy when finished

* **Stop** ends compute charges, but the pod's disk is still billed, and while stopped **the machine can be taken by someone else**.
* **Destroy** removes the pod and its disk. Copy data you want to keep to a [network volume](console/storage-and-cloud-sync.md) first.

You pay for the exact time a pod runs, not for full hours.

We e-mail you before your credit runs out. At zero, running pods are stopped. Stopped pods and paused interruptible pods are **destroyed, with their disks, as soon as your credit reaches $0**; there is no further notice. See [Billing](console/billing.md).
